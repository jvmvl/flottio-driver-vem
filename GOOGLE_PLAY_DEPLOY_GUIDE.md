# Flottio Mobile App — Google Play Deployment Guide & Handoff

Use this file in another Flottio Flutter app's chat to audit the project, apply the same production setup used for **Flottio Driver**, generate all Google Play Store listing texts, and build a signed `.aab` bundle.

---

## 1. Reference Conventions (from `flottio-driver`)

| Item | Flottio Driver Value | Convention for This App |
| :--- | :--- | :--- |
| **Company / Publisher** | Synapsis KS Morocco (`https://flottio.com`) | Synapsis KS Morocco (`https://flottio.com`) |
| **Application ID** | `com.flottio.driver` | Choose a unique ID (e.g., `com.flottio.mobile` or `com.flottio.manager`) |
| **Deep-Link OAuth Scheme** | `com.flottio.driver` | Match `applicationId` (must **not** stay `org.traccar.manager`) |
| **Tenant URL Pattern** | `https://driver.<client>.flottio.com` | Verify this app's exact subdomain (e.g., `https://mobile.<client>.flottio.com`) |
| **Initial Version** | `1.0.0+1` | `1.0.0+1` in `pubspec.yaml` |
| **Keystore Directory** | `/home/jamal-chahir/Bureau/flottio-keys/` | Create a **separate** `.jks` file in `/home/jamal-chahir/Bureau/flottio-keys/` |
| **Signing Config File** | `android/key.properties` (gitignored) | `android/key.properties` (gitignored) |
| **Brand Colors** | Slate `#0F172A`, Indigo `#6366F1` / `#4F46E5`, Emerald `#10B981` | Match this app's theme |
| **Graphic Footer** | `© Synapsis KS • Morocco` (no year so it stays evergreen) | `© Synapsis KS • Morocco` |

---

## 2. Instructions for the AI Assistant in This Project

When this file is provided in the other app's workspace, please inspect the codebase and help me complete the following steps:

### A. Code & Android Config Audit
1. **Application ID (`android/app/build.gradle.kts`)**:
   - Check `applicationId` (make sure it is not `org.traccar.manager`). Update it to this app's unique `com.flottio.<app>` ID.
2. **Custom URL / OAuth Deep-Link Scheme**:
   - Search for `org.traccar.manager` across `lib/`, `android/`, and `ios/` (especially `lib/main_screen.dart`, `android/app/src/main/AndroidManifest.xml`, and `ios/Runner/Info.plist`) and replace it with this app's `applicationId` to prevent conflicts between installed Flottio/Traccar apps.
3. **Firebase Configuration**:
   - Check `android/app/google-services.json` and `lib/firebase_options.dart` (ensure they do not still point to `traccar-manager-app`).
   - Guide me to run:
     ```bash
     export PATH="$PATH:$HOME/.pub-cache/bin"
     flutterfire configure --android-package-name=com.flottio.<app>
     ```
   - Ensure `lib/main.dart` initializes Firebase with:
     ```dart
     await Firebase.initializeApp(
       options: DefaultFirebaseOptions.currentPlatform,
     );
     ```
4. **Release Signing Setup**:
   - Ensure `android/app/build.gradle.kts` reads `rootProject.file("key.properties")` (falling back if needed):
     ```kotlin
     val keystoreProperties = Properties()
     val keystorePropertiesFile = rootProject.file("key.properties").takeIf { it.exists() }
         ?: rootProject.file("../../environment/key.properties")
     if (keystorePropertiesFile.exists()) {
         keystoreProperties.load(FileInputStream(keystorePropertiesFile))
     }
     ```
   - Add `/key.properties` and `*.jks` to `android/.gitignore`.
5. **App Metadata & Version (`pubspec.yaml`)**:
   - Set `description` to this app's real name and `version: 1.0.0+1`.
   - Verify `android:label` in `android/app/src/main/AndroidManifest.xml` and `CFBundleDisplayName` in `ios/Runner/Info.plist`.
6. **UI Polish Checks (same cleanup done on Flottio Driver)**:
   - Remove any hardcoded customer names (such as `cegelec`) from text field placeholders and validation errors.
   - Check the workspace/client switcher button (e.g., use a clean circular worldwide globe icon `Icons.language_rounded` if appropriate).
7. **Advertising ID (`AD_ID`) Check**:
   - Check `pubspec.yaml` for `firebase_analytics` and inspect the merged release `AndroidManifest.xml` for `com.google.android.gms.permission.AD_ID`.
   - Advise whether to:
     - **Option 1 (Fastest):** Keep `firebase_analytics` and answer **Yes -> Analytics** in Google Play's Advertising ID declaration.
     - **Option 2 (Cleanest):** Remove unused `firebase_analytics` (or strip `AD_ID` with `tools:node="remove"`), rebuild, and answer **No** in Play Console.

---

### B. Keystore & Release Build Commands

Run these commands once the code & Firebase config are ready:

```bash
# 1. Generate a dedicated upload keystore for this app (outside the repo)
mkdir -p /home/jamal-chahir/Bureau/flottio-keys
keytool -genkey -v -keystore /home/jamal-chahir/Bureau/flottio-keys/flottio-<app>-upload.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Create `android/key.properties` (using the password entered in `keytool`):
```properties
storePassword=YOUR_PASSWORD
keyPassword=YOUR_PASSWORD
keyAlias=upload
storeFile=/home/jamal-chahir/Bureau/flottio-keys/flottio-<app>-upload.jks
```

Build the signed Android App Bundle (`.aab`):
```bash
flutter clean
flutter pub get
flutter build appbundle --release
```
Output file for Google Play Console:
`build/app/outputs/bundle/release/app-release.aab`

*(Back up the `.jks` file and password securely—you cannot publish app updates without it.)*

---

### C. Google Play Store Info & Copy to Generate for This App

Please inspect this app's screens, features, and permissions, then generate ready-to-paste content in **both English (`en-US`) and French (`fr-FR`)** for:

1. **Main Store Listing (`Fiche Play Store principale`)**:
   - **App name** (max 30 chars)
   - **Short description** (max 80 chars)
   - **Full description** (max 4,000 chars, formatted with clear sections and bullet points)
2. **Release Notes for v1.0.0** (max 500 chars per language)
3. **Store Settings (`Paramètres du Store`)**:
   - Recommended **Category** & up to **5 Tags**
   - Contact Email, Website (`https://flottio.com`), and Privacy Policy URL
4. **App Content Declarations (`Contenu de l'application`)**:
   - **Privacy Policy URL**
   - **App Access**: Draft reviewer test instructions (Client workspace + demo credentials)
   - **Ads**: `No`
   - **Advertising ID**: Match the actual merged manifest (`Yes -> Analytics` if `AD_ID` is present, otherwise `No`)
   - **Data Safety Form**: Exact data types collected based on this app's permissions & SDKs (Location, Camera, Biometrics, Firebase Crashlytics, Firebase Messaging, etc.)
   - **Content Rating (IARC)** & **Target Audience** (`18 and over`)
5. **Graphics & Feature Graphic (`Éléments graphiques`)**:
   - **App Icon**: `512 × 512 px` PNG
   - **Feature Graphic**: `1024 × 500 px` PNG/JPG (no transparency, 15% safe zone)
     - Provide AI image prompt options + Header, Sub-header, and evergreen footer (`© Synapsis KS • Morocco`)
   - **Phone Screenshots**: 2–8 screenshots (`1080 × 1920 px`) + slide captions (Header + Sub-header per screen)
