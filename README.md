# Text Utility Toolkit

Offline-first Flutter Android and iOS text productivity app. Text transformations run locally; no account or backend is required.

## Current implementation

- 15 tools: word counter, character counter, case converter, whitespace cleaner, duplicate-line remover, text reverser, find/replace, line-break remover, slug converter, line sorter, text cleaner, Lorem Ipsum generator, text repeater, reading-time calculator and text comparison.
- Searchable tool catalog, favorites, theme/font preferences, recent tool activity, clipboard paste/copy, system share sheet, About, Privacy, Terms and Contact screens.
- 1254 x 1254 branding master icon at `assets/branding/app_icon_1024.png`.
- Privacy and Terms HTML files under `assets/legal/`.

## iOS release

The Runner targets iOS 15 and later with bundle ID `com.textutilitytoolkit.app`. The local checks used Flutter 3.47.7. Run `flutter pub get`, `flutter analyze` and `flutter test` before building.

1. Confirm the legal effective dates below before distribution. Publish the privacy policy and support page.
2. Register the explicit App ID `com.textutilitytoolkit.app` and create its App Store Connect record in the same Apple Developer team.
3. In Codemagic Team settings, configure the Apple Developer Portal integration with a team API key named exactly `Text Utility Toolkit`. Use App Manager permissions with access to Certificates, Identifiers & Profiles.
4. In Codemagic Environment variables, create group `toolkit_ios_signing` and make it available to this app. Add a secure multiline `CERTIFICATE_PRIVATE_KEY` containing the full PEM RSA private key for the Apple Distribution certificate. This differs from the API key (.p8). Reuse the matching key across builds. If creating a new certificate, generate a 2048-bit RSA private key securely outside the checkout and store it in the group. Keep all keys out of Git.
5. Start a new `ios-release` build from the latest `main`. Check the logged commit and use a build number higher than earlier uploads. The CLI fetches or creates an App Store profile and matching certificate, then signs the IPA. If Apple's certificate quota is full, use an existing matching key or contact the team administrator. Do not revoke shared certificates.
6. Verify the publishing log and the processed build in App Store Connect. Codemagic requests TestFlight beta review. Production App Review remains manual.
7. On macOS, open `ios/Runner.xcworkspace` and run the Runner tests. Check fresh launch, onboarding, text entry, paste, copy, email and sharing on iPhone and iPad. Verify the archive, privacy disclosures and screenshots before submission.

## Android

The Android project already exists. Use the Android SDK and Flutter to build it.

## Release builds

```bash
flutter build apk --release
flutter build appbundle --release
```

Configure an upload keystore and signing in the generated Android Gradle configuration before release. Keep keystore files and passwords outside source control. Never publish a debug-signed build.

## Branding and Play listing

- App name: Text Utility Toolkit
- Suggested category: Productivity / Tools
- Version: 1.0.0 (versionCode 1)
- Master icon: `assets/branding/app_icon_1024.png`
- Launcher generation: `dart run flutter_launcher_icons`

## Legal placeholders to complete before publishing

Publisher: JAMES E MCCREARY (rearymcc79@gmail.com). After publisher approval, replace `[Effective date]` with the actual adoption date in both in-app legal copy (`lib/main.dart`) and HTML files. Publish the HTML files at stable HTTPS URLs and add those URLs to the Play Console listing / Data safety declarations as appropriate.

## Advertising

AdMob is **not integrated** in this source build. The Settings switch is a preparation placeholder only and does not display ads. Before adding ads, install the current Google Mobile Ads Flutter SDK, add the Android app ID from your own AdMob account, use Google's test ad unit IDs during development, update the privacy policy and Play Data safety form, and test ad placement. Do not use placeholder or invented production IDs.

## Privacy notes

The app uses SharedPreferences for local preferences, favorites and recent tool activity. When history is enabled, text users copy or share is stored locally with the tool name and can be deleted individually or cleared. Clipboard access is user-initiated. The source currently includes no analytics or advertising SDK.

