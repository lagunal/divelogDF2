# iOS build workaround: SwiftPM disabled (Firebase needs Xcode 26.2+)

**Status:** temporary. Revert once Xcode >= 26.2 is installed.

## Symptom

`flutter run` on the iOS simulator fails with:

```
An error occurred when adding Swift Package Manager integration:
  Error: Xcode failed to resolve Swift Package Manager dependencies:
  xcodebuild: error: Could not resolve package dependencies:
    Invalid manifest (compiled with: [... "-package-description-version", "6.2.0" ... firebase-ios-sdk ...])
```

## Root cause

The error text hides the real message. It is in the manifest diagnostics file
`~/Library/Caches/org.swift.swiftpm/manifests/ManifestLoading/firebase-ios-sdk.dia`
(`strings` on it shows):

> Firebase requires Swift 6.2.3 or higher. Please upgrade to Xcode 26.2 or later.

`firebase_core 5.2.0` pins `firebase-ios-sdk` 13.2.0 for Swift Package Manager (SwiftPM).
The Mac had Xcode 26.1.1 (Swift 6.2.1), which is too old. It is not an app code bug.

## What was changed

1. `pubspec.yaml`: project-level opt-out of SwiftPM so Flutter uses CocoaPods.
   ```yaml
   flutter:
     config:
       enable-swift-package-manager: false
   ```
2. `ios/Podfile.lock` regenerated (`rm Podfile.lock && pod install --repo-update`).
   The old lock was stale (Firebase 12.8.0 from `firebase_core 4.4.0`); CocoaPods now
   uses Firebase iOS SDK 12.19.3 (`ios/firebase_sdk_version.rb` in `firebase_core`).

CocoaPods prints a deprecation warning for Firebase: new Firebase versions stop being
published to CocoaPods after October 2026, and Flutter will make SwiftPM mandatory in a
future release. So this workaround should not outlive the Xcode update.

## How to revert once Xcode is updated

1. Install Xcode 26.2 or later and make it active:
   ```bash
   sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
   xcodebuild -version        # must report 26.2 or higher
   ```
2. Remove the opt-out from `pubspec.yaml`: delete the `config:` block (or set
   `enable-swift-package-manager: true`).
3. Rebuild from clean so Flutter re-adds SwiftPM integration:
   ```bash
   flutter clean
   flutter pub get
   flutter build ios --simulator --debug
   ```
   Flutter will modify `ios/Runner.xcodeproj/project.pbxproj` and the `Runner` scheme
   to add the `FlutterGeneratedPluginSwiftPackage` reference.
4. Optional cleanup: plugins that support SwiftPM no longer need CocoaPods. Keep `Pods/`
   and `Podfile.lock` if any plugin still needs CocoaPods (check `flutter build ios`
   output); otherwise `cd ios && pod deintegrate` and remove `Pods/` and `Podfile.lock`.
5. Run the app on a simulator and a real device, then commit the `pubspec.yaml`,
   `project.pbxproj`, scheme and Podfile changes together.

If step 3 still fails, re-read the `.dia` file mentioned above for the real message.

## Unrelated changes you may see in `git status`

- `ios/Flutter/AppFrameworkInfo.plist` loses `MinimumOSVersion`: this is Flutter 3.50 tooling
  behavior, not part of this fix.
- Modified `ic_launcher.png` / `AppIcon.appiconset` files: regenerated launcher icons.
