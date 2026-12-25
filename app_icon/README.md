# Hanna Agency — app icon

Hanna Software Series ka Agency icon (HD, series ka andaaz): cola laal radial background (`#E0313A → #4A040B`),
patli gold ring, gold "H" ke sutoon (metallic gradient, halka saya), beech mein 1.5 litre ki cola bottle (label par H). Har series app: apna rang + gold ring + gold H + beech mein product ka nishaan.
Android adaptive foreground mein ring + H 74% par (gol launcher par na kate).

- `hanna_agency_icon.svg` — poora icon (master). `hanna_agency_foreground.svg` — bina background (Android adaptive).
- `android/` — CI (`build.yml` › Set Android app icon) `android/app/src/main/res/` mein copy karta hai; adaptive background `#A30F1C`.
- `ios/icon_<px>.png` — CI AppIcon.appiconset ki har PNG ko usi size se badalta hai (alpha nahi, background `#A30F1C`).
- Windows: `../windows_assets/app_icon.ico` (16–256 px).
- App ke andar (About / License / Settings) wahi logo `lib/widgets/hanna_agency_logo.dart` mein CustomPaint se.

Icon badalna ho to SVG badal kar ye PNG/ICO dobara banayein (rsvg-convert + ImageMagick).
