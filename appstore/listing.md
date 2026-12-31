# Paycheck Log: Hours & Pay — App Store Connect listing pack (PREPARED, not submitted)

Copy mirrors the Google Play listing record for the same app (source:
`/home/hatch/workspace/google-play-apps/paycheck-log/release/listing/listing-text.md`),
with store wording adapted for the App Store and the feature lists matched
to the shipped v1.1.0 core. Pricing per Jim's 2026-12-27 ruling:
**$1.99 PAID-UPFRONT, NO IAP** — every feature is included in the purchase
price; there is no free tier and no paywall on iOS. The shipped binary is
the UNLOCKED build (1.1.0 (2)): all features open, no purchase or restore
flow anywhere in the app. (The Android listing's $0.99 pro_unlock model
does NOT carry to iOS.)

## Identity
- **Name:** `Paycheck Log: Hours & Pay` (25 — exact Play title parity)
- **Subtitle:** `Log hours, check the stub` (25)
- **Bundle ID:** com.mergifystudios.paychecklog
- **SKU:** paychecklog-ios
- **Categories:** Finance (primary), Productivity (secondary) — Play: Finance
- **Price:** **$1.99 paid-upfront.** No In-App Purchases, no subscriptions — every feature is included in the purchase price and nothing is locked.
- **Age rating:** expected 4+ (questionnaire at submission; no objectionable content). Play target audience was 18+ (employment/pay records; not directed at children) — declare consistently at submission.

## Promotional text (170 chars)
Your own record of every shift — overtime split your way, gross estimated to the cent, and the stub checked against your log. No account, no cloud, no ads.

## Description
Payroll mistakes are quiet. An hour dropped here, overtime split wrong there — and the only person who can prove it is you, if you wrote it down.

Paycheck Log is your own record of the hours you worked: every shift with its start, end, unpaid break, hourly rate, tips and differentials. You set the overtime rules once — when daily overtime starts, when weekly overtime starts — and every pay period totals itself: regular time, overtime time, and a gross estimate in exact cents and exact minutes. No rounded floats, no guessing.

Then the stub lands. Open Totals, type the gross the paycheck actually paid, and save the check. Your log on one side, their number on the other, and the difference in plain sight. If the stub is short, you have the number — and the PDF evidence sheet puts your whole log behind it.

ESTIMATES ONLY
Every gross figure is an estimate worked out from your own log. Taxes, garnishments and other deductions change what actually lands in your account. Paycheck Log is a records and estimating tool — it is not payroll, tax, or legal advice, and it cannot tell you what a paycheck should have been; it shows you what your own hours add up to.

HOW IT WORKS
• Set your pay settings once: hourly rate, daily and weekly overtime thresholds (overtime pays 1.5×, and a minute is never counted as both), your workweek start, and how your pay periods run — weekly, every two weeks, twice a month, or monthly.
• After each shift, log it: date, start and end (past-midnight shifts are handled, and belong to the day they started), unpaid break, tips, and any differential like night or weekend pay.
• Totals splits the period into regular and overtime time and shows the gross estimate.
• When the paycheck arrives, save a paycheck check: stub gross vs. your log's estimate, with the difference spelled out.
• Share a plain-text pay summary of any period in one tap — gross estimate, the pay breakdown, and your year-to-date totals.

PRIVATE BY CONSTRUCTION
Paycheck Log works fully offline. There is no account, no cloud, and no ads — your hours and pay cannot leave your phone through the app. The only way anything leaves is an export you tap yourself.

EVERYTHING IS INCLUDED — $1.99, ONE TIME (no subscription, ever)
• Unlimited shifts and every pay period
• Current pay-period totals with the overtime split
• Paycheck check for every period, with full history
• Plain-text pay summary to share
• PDF evidence sheet: period totals, every shift, every check, stub vs. log
• CSV export and backup & restore — your log, in a plain file you own

One payment. No subscription. Yours for good.

Built by Mergify Studios. One person, one price, no accounts.

## Keywords (100 chars)
paycheck tracker,hours tracker,pay stub check,overtime calculator,shift log,work hours,wage log

## URLs
- **Privacy Policy URL:** https://mergifystudios.com/paychecklog/privacy.html
- **Support URL:** https://mergifystudios.com/ (fleet site; app page where published)

## App Privacy label
Data Not Collected — verified against the filed v1.1.0 core: the Android
build carries NO INTERNET permission (BILLING only, for the Android Pro
unlock — no billing ships on iOS), the iOS core contains zero
http(s)/fetch/XHR references, and all state lives in localStorage
on-device. Exports (CSV, PDF evidence sheet, backup JSON, the plain-text
pay summary) leave only by the user's own share-sheet / clipboard action.
Declare "Data Not Collected" at submission.

## App Review Information
- **Sign-in required:** No.
- **Notes:** see the app's BUILD-RECORD-IOS.md for the bridge surface and
  the iOS cuts applied to the core (promo-code entry removed on iOS per
  the fleet ruling; the app is $1.99 paid-upfront with NO in-app
  purchases — every feature is included and nothing is paywalled).
  Honesty discipline: every gross figure is an ESTIMATE from the user's
  own log; the app is a records and estimating tool, not payroll, tax, or
  legal advice — the ESTIMATES ONLY block ships verbatim in the listing,
  the landing, and the PDF evidence sheet.
