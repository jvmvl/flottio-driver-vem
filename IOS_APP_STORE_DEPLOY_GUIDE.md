# Flottio Driver — iOS & App Store Deployment Guide (iMac)

Complete checklist to prepare your iMac, verify Firebase & Apple Developer settings, build the release archive, and publish **Flottio Driver** (`com.flottio.driver`) to TestFlight and the Apple App Store.

---

## 0. Current Project Status (Prepared on Linux)

Already configured in this repo:
- **Bundle Identifier**: `com.flottio.driver` (`ios/Runner.xcodeproj/project.pbxproj`)
- **App Display & Bundle Name**: `Flottio Driver` (`ios/Runner/Info.plist`)
- **Custom OAuth URL Scheme**: `com.flottio.driver` (`ios/Runner/Info.plist`, `lib/main_screen.dart`)
- **iOS App Icons**: Generated from `assets/images/flottio_logo.png` on `#FFFFFF` with no alpha channel (`ios/Runner/Assets.xcassets/AppIcon.appiconset/`)
- **Location Permission**: Foreground only (`NSLocationWhenInUseUsageDescription`)
- **Default First-Launch Company**: `test` (`https://driver.test.flottio.com`) so App Store reviewers land directly on the login screen (drivers can tap the top-right 🌐 icon to switch companies)

> **Check before building:** Verify `ios/Runner/GoogleService-Info.plist` has `<string>com.flottio.driver</string>` under `BUNDLE_ID` and `flottio-driver-mobile` under `PROJECT_ID`. If it still says `org.traccar.TraccarManager`, run:
> ```bash
> export PATH="$PATH:$HOME/.pub-cache/bin"
> flutterfire configure \
>   --project=flottio-driver-mobile \
>   --android-package-name=com.flottio.driver \
>   --ios-bundle-id=com.flottio.driver
> ```

---

## 1. iMac Pre-Flight Checks

Open **Terminal** on the iMac and run this diagnostic command:

```bash
sw_vers && \
xcodebuild -version && \
xcode-select -p && \
flutter --version && \
pod --version && \
df -h /
```

### Verify Every Requirement

| Requirement | Target | Fix if Missing / Outdated |
| :--- | :--- | :--- |
| **Free Disk Space (`df -h /`)** | **25–30 GB+ free** | Free up space before updating Xcode or archiving |
| **macOS (`sw_vers`)** | Up-to-date enough for the latest Xcode | **System Settings -> General -> Software Update** |
| **Xcode (`xcodebuild -version`)** | Latest from Mac App Store (Xcode 16+ / iOS 18+ SDK) | Install/update via Mac App Store, then launch Xcode once |
| **Xcode CLI Tools & License** | `/Applications/Xcode.app/Contents/Developer` | Run:<br>`sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`<br>`sudo xcodebuild -runFirstLaunch`<br>`sudo xcodebuild -license accept` |
| **iOS Platform SDK** | Installed in Xcode | Open **Xcode -> Settings -> Components / Platforms** and confirm **iOS** is downloaded |
| **Flutter SDK (`flutter --version`)** | **Dart >= 3.7.2** (matches `pubspec.yaml`) | Run `flutter upgrade` (or install from `docs.flutter.dev`) |
| **CocoaPods (`pod --version`)** | `1.15+` / `1.16+` | Install via Homebrew: `brew install cocoapods` *(avoid macOS system Ruby)* |
| **Flutter Doctor** | Xcode & CocoaPods green `✓` | Run `flutter doctor -v` |

### Sign In to Xcode
1. Open **Xcode -> Settings (`⌘,`) -> Accounts**.
2. Click **`+` -> Apple Account** and sign in with your Apple Developer Program account (\$99/year).
3. *(Optional)* Install **Transporter** from the Mac App Store as a reliable alternative for uploading `.ipa` files.

---

## 2. Apple Developer Portal & App Store Connect Setup

### A. Register the App ID & Push Notifications
1. Go to [developer.apple.com](https://developer.apple.com/account/resources/identifiers/list) -> **Certificates, Identifiers & Profiles -> Identifiers -> `+`**.
2. Choose **App IDs** -> **App**:
   - **Description**: `Flottio Driver`
   - **Bundle ID (Explicit)**: `com.flottio.driver`
   - **Capabilities**: Check **Push Notifications**
3. Click **Continue** -> **Register**.

### B. Connect APNs Push Key to Firebase *(Required for iOS Push Notifications)*
1. In Apple Developer Portal -> **Keys -> `+`**:
   - Name: `Flottio Driver APNs Key`
   - Check **Apple Push Notifications service (APNs)** -> **Continue** -> **Register**.
   - **Download the `.p8` file** (you can only download it once—back it up safely) and note the **Key ID** and your **Apple Team ID**.
2. Go to [Firebase Console](https://console.firebase.google.com/) -> project **`flottio-driver-mobile`** -> ⚙️ **Project settings -> Cloud Messaging -> Apple app configuration**:
   - Select the iOS app (`com.flottio.driver`).
   - Under **APNs Authentication Key**, click **Upload** and provide the `.p8` file, **Key ID**, and **Team ID**.

### C. Create the App in App Store Connect
1. Go to [appstoreconnect.apple.com](https://appstoreconnect.apple.com) -> **My Apps -> `+` -> New App**:
   - **Platforms**: iOS
   - **Name**: `Flottio Driver`
   - **Primary Language**: French or English
   - **Bundle ID**: `com.flottio.driver`
   - **SKU**: `flottio-driver-ios`
   - **User Access**: Full Access

---

## 3. Transfer Project & Configure Signing on the iMac

### A. Copy Project to the iMac
Clone via Git or copy the `flottio-driver` folder (skip `build/` and `android/key.properties`).

### B. Install Dependencies & CocoaPods
```bash
cd /path/to/flottio-driver
flutter clean
flutter pub get
cd ios
pod install --repo-update
cd ..
```

### C. Configure Xcode Workspace
Always open the **workspace**, never `.xcodeproj`:
```bash
open ios/Runner.xcworkspace
```

In Xcode:
1. Click **Runner** in the left navigator -> select the **Runner** target -> **Signing & Capabilities**:
   - Check **Automatically manage signing**.
   - Select your **Team**.
   - Confirm **Bundle Identifier** is `com.flottio.driver`.
   - Confirm **Push Notifications** and **Background Modes** (`Remote notifications`, `Background fetch`) are listed.
2. Under **General -> Supported Destinations**:
   - Currently `TARGETED_DEVICE_FAMILY` includes both **iPhone & iPad**.
   - If you do **not** want to prepare iPad screenshots or support iPad review, remove **iPad** here so the app targets **iPhone only**.
3. Verify **`GoogleService-Info.plist`** appears under the `Runner` folder in Xcode's left sidebar and has **Target Membership -> Runner** checked.
4. *(Recommended)* Test running on a physical iPhone or iOS Simulator first (`flutter run`).

---

## 4. Build, Archive & Upload to App Store Connect

### Option A: Via Xcode Organizer *(Recommended)*
1. Check `version:` in `pubspec.yaml` (e.g., `1.0.0+1` — increment the build number after `+` for every new upload).
2. In Xcode's top bar, set the destination to **Any iOS Device (arm64)**.
3. Menu bar: **Product -> Archive**.
4. When the **Organizer** window opens, select the new archive -> **Distribute App** -> **App Store Connect** -> **Upload**.
5. Wait ~5–15 minutes for Apple to process the build in **App Store Connect -> TestFlight**.

### Option B: Via Flutter CLI + Transporter
```bash
flutter build ipa --release
```
Then open Apple's **Transporter** app and drag in `build/ios/ipa/*.ipa` to upload.

---

## 5. App Store Connect Review Checklist

Before clicking **Add for Review**:

1. **TestFlight Verification**: Install the build on a real iPhone via TestFlight and verify:
   - First launch opens `https://driver.test.flottio.com` directly.
   - Logging in works.
   - Tapping the top-right 🌐 icon opens Connect Workspace and switches companies.
   - Location, Camera, Face ID, and Push Notifications behave properly.
2. **App Store Listing** *(full EN/FR descriptions & screenshot captions are in `GOOGLE_PLAY_DEPLOYMENT.md`)*:
   - **Subtitle** *(max 30 chars)*:
     - EN: `Eco-Driving & Performance Hub` *(29 chars)*
     - FR: `Éco-Conduite & Performance` *(26 chars)*
   - **Keywords** *(max 100 chars — no spaces after commas, no repeats of App Name/Subtitle)*:
     - EN *(94 chars)*: `fleet,telematics,gps,trips,safety,coaching,fuel,jmp,ddc,score,rankings,vehicle,log,eco,company`
     - FR *(98 chars)*: `conducteur,chauffeur,flotte,télématique,gps,trajets,sécurité,coaching,carburant,jmp,ddc,score,auto`
   - **Screenshots & Cover**:
     - Phone screenshots (`screenshots/`): Required for **iPhone 6.9" (or 6.7")** — at least 2–5 screenshots (plus iPad 13" screenshots *only if* iPad destination is kept enabled).
     - Apple Cover / Promotional Graphic: [`screenshots/CoverForApple.png`](./screenshots/CoverForApple.png) *(`3840 × 1646 px`, 8-bit RGB PNG, no alpha channel)*.
   - **Privacy Policy URL**: `https://flottio.com/privacy`.
   - **Support URL**: `https://flottio.com`.
3. **App Privacy (`Confidentialité de l'app`)**:
   - Declare **Location** (*Precise / Coarse* — App Functionality), **Diagnostics -> Crash Data** (Firebase Crashlytics), and **Identifiers -> Device ID** (Firebase Messaging / Analytics, matching your config).
4. **App Review Information** *(Critical — Apple rejects login-gated apps without this)*:
   - Check **Sign-in required** and fill in your demo driver **Username** and **Password**.
   - Paste this into **Notes**:
     ```text
     IMPORTANT — TWO-STEP ACCESS (WORKSPACE + LOGIN):

     1. Workspace / Client Name (if prompted):
     The app connects to the default "test" workspace automatically.
     However, if you see the "Connect Workspace" or "Unable to Reach Workspace" screen asking for a "CLIENT NAME", please enter:
        test
     (Do NOT enter the email address in the Client Name field.)
     Then tap CONTINUE / Connect.

     2. Driver Sign-In:
     Once the login page loads, enter the demo credentials provided above:
     - Email / Username: [YOUR_DEMO_EMAIL]
     - Password: [YOUR_DEMO_PASSWORD]

     Note: You can also switch workspaces anytime by tapping the globe icon (🌐) in the top-right corner of the login screen and entering "test".
     ```
5. **Export Compliance**:
   - When prompted on TestFlight/App Store Connect about encryption: your app only uses standard HTTPS/TLS provided by iOS. You can answer **No** (exempt standard encryption), or add `<key>ITSAppUsesNonExemptEncryption</key><false/>` to `ios/Runner/Info.plist` so Apple stops asking on every build.

---

## 6. Common Troubleshooting on iMac

- **CocoaPods UTF-8 error**: Add `export LANG=en_US.UTF-8` before running `pod install`.
- **CocoaPods out-of-sync specs**: Run `cd ios && rm -rf Pods Podfile.lock && pod install --repo-update`.
- **Firebase `GoogleService-Info.plist` not found at runtime**: Right-click `Runner` in Xcode -> **Add Files to "Runner"...** -> select `ios/Runner/GoogleService-Info.plist` with **Copy items if needed** unchecked and **Runner** target checked.
- **`aps-environment` entitlement warning**: `ios/Runner/Runner.entitlements` has `development`, which Xcode automatically switches to `production` when archiving for App Store distribution with automatic signing.
- **ATS (`NSAllowsArbitraryLoads`) question during review**: If Apple asks why `NSAllowsArbitraryLoads` is `true` in `ios/Runner/Info.plist`, either explain it supports custom private fleet servers or remove the `NSAppTransportSecurity` block since production Flottio uses HTTPS (`https://driver.<client>.flottio.com`).
