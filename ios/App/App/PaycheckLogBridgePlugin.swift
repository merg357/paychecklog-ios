import Foundation
import UIKit
import WebKit
import Capacitor
import StoreKit

/// PaycheckLogBridgePlugin — iOS counterpart of the Android shell's native
/// surface for Paycheck Log: Hours & Pay: `AndroidBridge` (setSubScreen
/// back-nav flag + copyText for the free pay-summary share) + `ReviewBridge`
/// (Play In-App Review). A document-start user script defines these objects
/// with the exact JS-facing names/signatures the shipped web core calls.
/// This app is $1.99 PAID-UPFRONT with NO in-app purchases (Jim's
/// 2026-12-27 ruling): the iOS core is the UNLOCKED build — entitlement
/// pinned true in the page, no paywall, and NO BillingBridge surface is
/// defined or called anywhere. StoreKit is imported ONLY for
/// SKStoreReviewController; there is no purchase code in this file.
/// Blob-anchor downloads (the core's download() helper — CSV export, the
/// PDF evidence sheet, the JSON backup) are intercepted exactly like the
/// Android shell's BLOB_SHIM and routed to the share sheet via saveBlob.
/// ReviewBridge.requestReview maps to SKStoreReviewController, with the
/// result pushed through `window.__onReviewResult` like the Android shell
/// (the core's fleet-standard gate — 3rd saved paycheck check, ≤1/30 days,
/// max 2 lifetime — stays in the page, untouched). Safe-area insets are
/// pushed through `window.__setInsets`, mirroring the Android shell's
/// CSS-var transport. The core's promo-code entry is cut from the iOS copy
/// (Jim's 2026-12-02 ruling: promo-code entry never ships on iOS), so the
/// promo grant path has no writer on this platform. The core's backup
/// restore uses a plain <input type="file"> element, which WKWebView
/// serves natively. The core uses no notifications, so no notification
/// surface is shipped.
@objc(PaycheckLogBridgePlugin)
public class PaycheckLogBridgePlugin: CAPPlugin, CAPBridgedPlugin {

    public let identifier = "PaycheckLogBridgePlugin"
    public let jsName = "PaycheckLogBridge"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "copyText", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "saveTextFile", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "saveBlob", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "reviewRequest", returnType: CAPPluginReturnPromise)
    ]

    private static let shimJS = #"""
(function(){
  if (window.AndroidBridge) return;
  function plugin(){ return window.Capacitor && window.Capacitor.Plugins && window.Capacitor.Plugins.PaycheckLogBridge; }
  function callNative(name, opts){ var p = plugin(); if (p && p[name]) { try { var r = p[name](opts || {}); if (r && r.catch) r.catch(function(){}); } catch(e){} } }
  window.AndroidBridge = {
    setSubScreen: function(sub){ window.__paycheckSubScreen = sub; },
    copyText: function(text){ callNative('copyText', {text: text || ''}); },
    saveTextFile: function(name, content){ callNative('saveTextFile', {name: name || 'export.txt', content: content || ''}); },
    saveBlob: function(b64, name){ callNative('saveBlob', {base64: b64 || '', name: name || 'export.txt'}); }
  };
  window.ReviewBridge = {
    requestReview: function(){ callNative('reviewRequest', {}); }
  };
  // Blob-download shim — mirrors the Android shell's BLOB_SHIM exactly:
  // intercept <a download> clicks on blob: URLs and hand the bytes to native.
  function blobToB64(blob, cb){ var r = new FileReader(); r.onload = function(){ cb((r.result || '').split(',')[1] || ''); }; r.readAsDataURL(blob); }
  document.addEventListener('click', function(e){
    var a = e.target && e.target.closest ? e.target.closest('a[download]') : null;
    if (!a) return;
    var href = a.getAttribute('href') || '';
    if (href.indexOf('blob:') === 0) {
      e.preventDefault();
      fetch(href).then(function(r){ return r.blob(); }).then(function(b){
        blobToB64(b, function(b64){ try { window.AndroidBridge.saveBlob(b64, a.getAttribute('download') || 'export.txt'); } catch(x){} });
      }).catch(function(){});
    }
  }, true);
  // Safe-area insets -> the page's __setInsets transport (Android parity).
  function probeInsets(){ try {
    var d = document.createElement('div');
    d.style.cssText = 'position:fixed;top:0;left:0;width:0;visibility:hidden;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)';
    (document.documentElement || document.body).appendChild(d);
    var cs = getComputedStyle(d);
    var t = parseFloat(cs.paddingTop) || 0, b = parseFloat(cs.paddingBottom) || 0;
    d.remove();
    if (window.__setInsets) window.__setInsets(Math.round(t), Math.round(b));
  } catch(e){} }
  document.addEventListener('DOMContentLoaded', function(){ probeInsets(); setTimeout(probeInsets, 600); });
  window.addEventListener('resize', probeInsets);
})();
"""#

    override public func load() {
        if let webView = bridge?.webView {
            webView.configuration.userContentController.addUserScript(
                WKUserScript(source: PaycheckLogBridgePlugin.shimJS, injectionTime: .atDocumentStart, forMainFrameOnly: true))
        }
        NotificationCenter.default.addObserver(self, selector: #selector(appDidBecomeActive),
                                               name: UIApplication.didBecomeActiveNotification, object: nil)
    }

    @objc private func appDidBecomeActive() {
        eval("window.__onNativeResume&&window.__onNativeResume()")
    }

    private func eval(_ js: String) {
        DispatchQueue.main.async { [weak self] in
            self?.bridge?.webView?.evaluateJavaScript(js, completionHandler: nil)
        }
    }

    // MARK: - AndroidBridge.copyText (pay-summary share)

    @objc func copyText(_ call: CAPPluginCall) {
        let text = call.getString("text") ?? ""
        DispatchQueue.main.async {
            UIPasteboard.general.string = text
        }
        call.resolve()
    }

    // MARK: - Share-sheet saves (export path)

    private func presentShare(items: [Any], _ call: CAPPluginCall) {
        DispatchQueue.main.async { [weak self] in
            guard let vc = self?.bridge?.viewController else { call.resolve(); return }
            let activity = UIActivityViewController(activityItems: items, applicationActivities: nil)
            if let pop = activity.popoverPresentationController {
                pop.sourceView = vc.view
                pop.sourceRect = CGRect(x: vc.view.bounds.midX, y: vc.view.bounds.midY, width: 0, height: 0)
            }
            vc.present(activity, animated: true, completion: nil)
            call.resolve()
        }
    }

    @objc func saveTextFile(_ call: CAPPluginCall) {
        let name = call.getString("name") ?? "export.txt"
        let content = call.getString("content") ?? ""
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(name)
        do {
            try content.write(to: url, atomically: true, encoding: .utf8)
            presentShare(items: [url], call)
        } catch {
            presentShare(items: [content], call)
        }
    }

    @objc func saveBlob(_ call: CAPPluginCall) {
        let name = call.getString("name") ?? "export.txt"
        let base64 = call.getString("base64") ?? ""
        guard let data = Data(base64Encoded: base64) else {
            presentShare(items: [base64], call)
            return
        }
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(name)
        do {
            try data.write(to: url, options: .atomic)
            presentShare(items: [url], call)
        } catch {
            call.resolve()
        }
    }

    // MARK: - ReviewBridge (gated in-app review prompt)

    @objc func reviewRequest(_ call: CAPPluginCall) {
        DispatchQueue.main.async { [weak self] in
            if let scene = self?.bridge?.viewController?.view.window?.windowScene {
                SKStoreReviewController.requestReview(in: scene)
            }
            self?.eval("window.__onReviewResult&&window.__onReviewResult(true)")
        }
        call.resolve()
    }
}
