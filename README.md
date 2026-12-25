# Hanna Agency (Flutter) — Hanna Solutions

Cola / bottle agency (distribution) ka software: Android + Windows. Hanna Software Series ki **alag app**:
Android `com.hannasolutions.agency`, Windows data `%APPDATA%\Hanna Solutions\Hanna Agency`, installer `HannaAgency-Setup.exe` (apna AppId).
Code wahi jo Hanna Business ka "Cola / Bottle Agency" hai; yahan `AppInfo.onlyBusiness = 'agency'` se sirf yahi karobar khulta hai.

## Sale, Collection, Daily Report, Ledger
- **Sale** (`bt_bill_screen.dart`): dukandar ka naam likhein; naya ho to sale ke saath hi dukan ban jati hai. Order sirf **Orders** tile se.
- **Salesman**: gaari load ya route ke form mein **+ Add Salesman** (naam, phone); X se list se hat jata hai (purana hisaab rehta hai). Malik / manager khud list mein nahi aate, un ki apni sale report mein "Office".
- **Payment**: Full paid / Some paid, some left / All udhaar. "Some" mein mili hui raqam likhein, baqi khate mein.
- **Salesman ki had** (`bt_limits_screen.dart`, sirf admin; `bt:limits:main` sync): udhaar fi dukan (Rs 20,000), discount (0%), rate kam karna (band), gaari ke maal se zyada (band). Jaanch `AgencyRepository.saveBill` / `saveOrder` mein, cashier login par; Counter / Quick Sale us ke liye band.
- **Collection** (`bt_collect_screen.dart`): Late / Aaj / Aane wali / Bina tareekh. Due date bill se; "naya din" = `due_followups` ka wada. Thori wasooli par baqi ki tareekh khud aage (`PaymentRepository._renewDueDates`).
- **Daily Report** (`bt_day_screen.dart`, sirf admin / manager; bachat sirf admin): `AgencyRepository.day()`, raqam cash book ki asal rows se.
- **Ledger** (`party_ledger_screen.dart`): Party Details se, har line ke baad ka baqaya, muddat aur PDF.

## Dashboard aur rang
- Settings › Appearance: 7 rang (`ThemeManager.schemes` + `ice`), Light / Dark, aur Dashboard **Classic** (`dashboard_home.dart`, phone par default) ya **New**. Sab sirf us device par.

## Agency modules
- `lib/models/agency.dart` (scheme ka hisaab, record), `lib/db/agency_repository.dart` (bill, gaari, wasooli, claim), `lib/screens/bt_*.dart`, `lib/widgets/bt_ui.dart`.
- Har record `app_settings` ki ek row `bt:<qism>:<id>` (JSON): cloud sync aur backup khud. Item ka `searchTag`: `bt|brand|flavour|size`.
- Tests: `test/agency_test.dart`, `test/agency_flow_test.dart`. Guide: `docs/BUSINESS_GUIDE.md` › Cola / Bottle Agency.

License (offline, device-bound, Ed25519 + 7 din trial): `docs/LICENSE_GUIDE.md`. Is app ki **apni** key hai (prefix `HBT1`);
private key `hanna_agency_license_private.key` repo mein kabhi na daalein.

## Design — "Midnight & Ice" (HD premium)
- Gehre neele surfaces + thanda neela accent (light `#0A6C8E`, dark `#6FD3F2`), dark mode default.
- Rang ek jagah: `lib/theme/theme_manager.dart` (`AppPalette` light/dark, `heroTop/heroBottom`, `gold` = gehre surfaces
  ka gold accent, `onAccent`). Component theme: `lib/theme/app_theme.dart`.
- Premium parts: `lib/widgets/food_premium.dart` (hero, pills, KPI tiles), `premium_header.dart`, logo `hanna_agency_logo.dart`.
- Dashboard: hero (aaj ki sale, aaj ke orders, order baqi, quick pills + search), Today's Bake Board, performance KPIs,
  dukaan ke button. PC par alag wide layout.
- App icon (HD, series ka andaaz: gehra neela + gold ring + gold H + bottle): `app_icon/` (SVG master + Android / iOS PNG) aur `windows_assets/app_icon.ico`.

## Folder structure
- `lib/` — app (screens, db, sync, backup, services, models, utils, widgets, theme, license, desktop)
- `test/` — Dart tests (`flutter test`)
- `firebase/` — Firestore rules / indexes (cloud sync) + `rules-tests/`
- `tools/` — `android_fix.sh` (CI: Android native hissa, signing), `license/` (license key generator), `import_zip.sh`,
  `check_root.sh`, `make_legacy_fixtures.py`, privacy / rules deploy scripts
- `docs/` — istemal ki guide, license, setup, cloud sync, device roles, backup, expiry, app rules
- `web_public/` — privacy policy page
- `.github/workflows/` — `build.yml` (analyze + test, Android APK/AAB, iOS, Windows exe), `import-zip.yml`, `firebase-rules-test.yml`

`android/`, `ios/`, `windows/` repo mein nahi; CI `flutter create` se banata hai.

## Build (GitHub Actions)
- **Build** workflow: Actions › Build › Run workflow (aur `main` par push). Pehle Analyze + Test, phir Android / iOS / Windows.
- Flutter version `build.yml` ke `FLUTTER_VERSION` mein (abhi 3.47.x).
- Android secrets: `KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_PASSWORD` (alias `ahkey`) — inhi se update hoti rehti hai.
- `pubspec.lock` repo mein hai; CI lock check karta hai.

## Windows (PC)
- Artifact: `HannaAgency-Setup-<version>.exe` (installer) aur `Hanna-Business-windows.zip` (portable).
- VC++ runtime bundle, Windows 10/11 64-bit, admin ki zaroorat nahi, ek waqt mein ek hi app (DB mehfooz).
- Data `%APPDATA%\Hanna Solutions\Hanna Agency` — uninstall / update par nahi mitta; naam **kabhi na badlein**.
- PC par: sidebar menu, text size (Ctrl + / −), shortcuts (F1). Bluetooth printer / notifications / background sync nahi.

## Code zip se update
Zip mein ek wrapper folder; repo root par `.zip` daalein to `import-zip.yml` unzip karke files add / overwrite karta hai
(`.github/` ko haath nahi lagata). Phir Build chalayein.

## Checks
`flutter analyze && flutter test`, aur `bash tools/check_root.sh`.
