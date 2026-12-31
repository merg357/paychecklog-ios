import UIKit
import Capacitor

/// Bridge view controller for Paycheck Log. Registers the app-local
/// PaycheckLogBridgePlugin plugin before the page loads.
class ViewController: CAPBridgeViewController {
    override func capacitorDidLoad() {
        bridge?.registerPluginInstance(PaycheckLogBridgePlugin())
    }
}
