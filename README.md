# OneHub 100

Offline Flutter toolkit containing 100 mini-app entries in 10 categories.

## Build
1. Install Flutter 3.24 or newer and Android SDK.
2. Run `flutter pub get`.
3. Run `flutter analyze --no-fatal-infos`.
4. Run `flutter build apk --release`.

Codemagic reads `codemagic.yaml` and publishes:
`build/app/outputs/flutter-apk/app-release.apk`

## Technical notes
- No third-party runtime packages or hardware plugins.
- No network calls, external images, fonts, or audio.
- Theme, favourites and app state are session-local (no persistence dependency).
- Some tools use reusable interactive calculators and game widgets rather than 100 unrelated codebases.
- Screen ruler and device inspector are estimates because Flutter SDK-only code cannot access calibrated physical DPI or Android hardware diagnostics.
- QR-like matrix preview is a visual local matrix, not a standards-compliant QR encoder.
