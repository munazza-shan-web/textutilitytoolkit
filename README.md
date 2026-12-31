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
2. Register the identifier and create its App Store Connect record. Configure the matching App Store profile and distribution certificate in Codemagic's signing settings. Keep all signing files and keys outside this project.
3. Run the `ios-release` workflow in `codemagic.yaml`. Use a build number higher than previous uploads. Before running, configure an App Store Connect integration named exactly `Text Utility Toolkit` in Codemagic Team settings with permission to upload builds. The workflow automatically uploads the signed IPA to App Store Connect and retains the artifact. It does not submit the build for beta review or App Review. Check the publishing log and confirm the build number appears in App Store Connect after Apple finishes processing.
4. On macOS, open `ios/Runner.xcworkspace` and run the Runner tests. Check fresh launch, onboarding, text entry, paste, copy, email and sharing on iPhone and iPad. Verify the archive, privacy disclosures and screenshots before submission.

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

