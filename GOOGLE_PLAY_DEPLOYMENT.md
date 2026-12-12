# Flottio Driver — Google Play & App Store Listing & Release Guide

> [!NOTE]
> **Package / Bundle ID:** `com.flottio.driver` · **Display Name:** `Flottio Driver` · **Version:** `1.0.0+2`  
> **Publisher:** Synapsis KS Morocco (`https://flottio.com`) · **Portal Pattern:** `https://driver.<client>.flottio.com` (default: `https://driver.test.flottio.com`)  
> **Firebase Project:** `flottio-driver-mobile` (Android App ID: `1:93548387998:android:e65193591e641b38b0a58f`)  
> **Permissions:** `INTERNET`, `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION` (foreground WebView map), `CAMERA`, `USE_BIOMETRIC`  
> **Advertising ID (`AD_ID`):** Present via `firebase_analytics` → Declare **Yes → Analytics** in Play Console.

---

## 1. Release Setup & Build Commands

### Firebase Configuration (`com.flottio.driver`)
Android is configured against the `flottio-driver-mobile` Firebase project (`android/app/google-services.json`, `lib/firebase_options.dart`). To sync both Android and iOS (`ios/Runner/GoogleService-Info.plist`):

```bash
export PATH="$PATH:$HOME/.pub-cache/bin"
flutterfire configure \
  --yes \
  --project=flottio-driver-mobile \
  --platforms=android,ios \
  --android-package-name=com.flottio.driver \
  --ios-bundle-id=com.flottio.driver
```

### Upload Keystore & `android/key.properties`
Store the upload keystore outside the repository (`../flottio-keys/flottio-driver-upload.jks`):

```bash
keytool -genkey -v -keystore /home/jamal-chahir/Bureau/flottio-keys/flottio-driver-upload.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Configure `android/key.properties` (gitignored in `android/.gitignore`):

```properties
storePassword=YOUR_PASSWORD
keyPassword=YOUR_PASSWORD
keyAlias=upload
storeFile=/home/jamal-chahir/Bureau/flottio-keys/flottio-driver-upload.jks
```

> [!CAUTION]
> Back up `flottio-driver-upload.jks` and its password in a secure vault. You cannot publish updates to Google Play without this upload key.

### Build & Verify the Signed Release `.aab`

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

**Output bundle for Google Play Console:**
`build/app/outputs/bundle/release/app-release.aab`

Quick checks after building:

```bash
# Inspect all merged release permissions
grep "uses-permission" build/app/intermediates/merged_manifest/release/processReleaseMainManifest/AndroidManifest.xml

# Confirm upload keystore signature is present inside the bundle
unzip -l build/app/outputs/bundle/release/app-release.aab | grep "   META-INF/"
```

---

## 2. Main Store Listing (`Fiche Play Store principale` & App Store)

### English (`en-US`)

#### App Name *(14 / 30 chars)*
```text
Flottio Driver
```

#### Subtitle *(App Store — 29 / 30 chars)*
```text
Eco-Driving & Performance Hub
```

#### Short Description *(Google Play — 70 / 80 chars)*
```text
Eco-driving, trip tracking, and driver performance for Flottio fleets.
```

#### Promotional Text *(App Store — 128 / 170 chars)*
```text
Track your eco-driving score, inspect daily trips, and stay synced with your company's Flottio workspace directly from your phone.
```

#### Keywords *(App Store — 94 / 100 chars; omits words already in App Name & Subtitle)*
```text
fleet,telematics,gps,trips,safety,coaching,fuel,jmp,ddc,score,rankings,vehicle,log,eco,company
```

#### Full Description *(~1,900 / 4,000 chars)*
```text
Flottio Driver is the dedicated mobile companion by Synapsis KS Morocco for drivers working with fleets powered by the Flottio telematics platform. Designed to encourage safer, greener, and more efficient driving, it brings your eco-driving score, journey plans, coaching, fuel records, and fleet rankings together in one app.

Connect directly to your company's Flottio workspace (driver.<company>.flottio.com) and manage your daily road activity from a fast, intuitive interface.

KEY FEATURES

• Eco-Driving & Performance Hub
Track your overall driving score, assigned vehicle status, odometer, and Defensive Driving Certificate (DDC) validity at a glance.

• Journey Management Plans (JMP)
Organize and track your scheduled trips with List and Calendar views, submission status tracking, and instant approval alerts.

• Eco-Driving Coaching & DDC Simulation
Improve road safety and fuel efficiency with daily tips, searchable eco-driving practices with video guides, and Defensive Driving Certification (DDC) simulations.

• Fuel Fill-Up Recording
Log refuel entries quickly with fuel quantity, unit price, odometer reading, gas station, payment method, and full-tank tracking for fleet validation.

• Fleet Rankings & Leaderboard
Compare your weekly eco-driving score against your fleet standings and track your progress week after week.

• Instant Alerts & Notifications
Receive real-time push notifications for harsh braking events, daily driving reports, JMP approvals, daily coaching quizzes, and DDC expiration reminders.

• Enterprise-Grade Security & Biometrics
Protect your driver session with on-device biometric authentication (Fingerprint / Face ID), encrypted token storage, and HTTPS/TLS communication.

WHO IS THIS APP FOR?
Flottio Driver is built for professional drivers whose organization has an active Flottio fleet management subscription from Synapsis KS Morocco. Contact your fleet manager for your workspace name and driver login credentials.

Learn more at https://flottio.com
```

---

### French (`fr-FR`)

#### Nom de l'application *(14 / 30 caractères)*
```text
Flottio Driver
```

#### Sous-titre *(App Store — 26 / 30 caractères)*
```text
Éco-Conduite & Performance
```

#### Brève description *(Google Play — 71 / 80 caractères)*
```text
Éco-conduite, suivi des trajets et performance conducteur avec Flottio.
```

#### Texte promotionnel *(App Store — 139 / 170 caractères)*
```text
Suivez votre score d'éco-conduite, consultez vos trajets quotidiens et restez connecté à l'espace Flottio de votre entreprise en temps réel.
```

#### Mots-clés *(App Store — 98 / 100 caractères ; sans doublons du Nom/Sous-titre)*
```text
conducteur,chauffeur,flotte,télématique,gps,trajets,sécurité,coaching,carburant,jmp,ddc,score,auto
```

#### Description complète *(~2,100 / 4,000 caractères)*
```text
Flottio Driver est l'application mobile dédiée aux conducteurs des flottes équipées de la plateforme télématique Flottio, développée par Synapsis KS Maroc. Conçue pour encourager une conduite plus sûre, plus écologique et plus économique, elle réunit votre score d'éco-conduite, vos plans de trajet (JMP), votre coaching, vos pleins de carburant et votre classement flotte dans une seule application.

Connectez-vous directement à l'espace Flottio de votre entreprise (driver.<entreprise>.flottio.com) et suivez votre activité routière depuis une interface fluide et intuitive.

FONCTIONNALITÉS CLÉS

• Hub Éco-Conduite & Performance
Consultez votre score global d'éco-conduite, l'état de votre véhicule assigné, le kilométrage et la validité de votre certification conduite défensive (DDC).

• Plans de Gestion des Trajets (JMP)
Planifiez et suivez vos déplacements en vue Liste ou Calendrier avec statut de validation et disponibilité conducteur.

• Coaching Éco-Conduite & Simulation DDC
Progressez chaque jour grâce aux conseils quotidiens, aux bonnes pratiques filtrables avec vidéos explicatives et aux simulations DDC.

• Suivi des Pleins de Carburant
Enregistrez vos ravitaillements (litres, prix unitaire, kilométrage, station, mode de paiement et plein complet) avec historique pour validation flotte.

• Classement Flotte (Rankings)
Suivez votre position hebdomadaire au sein de votre flotte et mesurez l'évolution de vos performances.

• Alertes & Notifications Instantanées
Recevez des notifications push en temps réel pour les freinages brusques, rapports quotidiens, validations JMP, quiz de coaching et rappels d'expiration DDC.

• Sécurité Entreprise & Biométrie
Protégez votre session conducteur grâce à l'authentification biométrique locale (empreinte digitale / Face ID), au stockage chiffré des jetons et aux échanges sécurisés HTTPS/TLS.

À QUI S'ADRESSE CETTE APPLICATION ?
Flottio Driver est destinée aux conducteurs professionnels dont l'entreprise dispose d'un abonnement actif à la plateforme Flottio de Synapsis KS Maroc. Contactez votre gestionnaire de flotte pour obtenir le nom de votre espace client et vos identifiants conducteur.

En savoir plus sur https://flottio.com
```

---

## 3. Release Notes — v1.0.0 (`Notes de version`)

### English (`en-US`) *(310 / 500 chars)*
```text
Initial public release of Flottio Driver v1.0.0:
• Quick multi-tenant workspace connection (driver.<client>.flottio.com)
• Eco-driving dashboard, driving safety scores, and detailed trip history
• Real-time Firebase push notifications for driving and fleet alerts
• Biometric token protection and native XLSX/KML/CSV/GPX export sharing
```

### French (`fr-FR`) *(350 / 500 chars)*
```text
Première version publique de Flottio Driver v1.0.0 :
• Connexion rapide à l'espace entreprise (driver.<client>.flottio.com)
• Tableau de bord d'éco-conduite, scores de sécurité et historique des trajets
• Notifications push instantanées pour les alertes de conduite et de flotte
• Protection biométrique et partage natif des exports XLSX/KML/CSV/GPX
```

---

## 4. Store Settings (`Paramètres du Store`)

| Field | Value |
| :--- | :--- |
| **App or game** | App (`Application`) |
| **Category** | **Business** (`Professionnel`) *(Secondary / App Store: Navigation or Productivity)* |
| **Tags (up to 5)** | `Business`, `Auto & Vehicles`, `Telematics`, `Fleet management`, `Productivity` *(FR: Professionnel, Auto et véhicules, Télématique, Gestion de flotte, Productivité)* |
| **Developer / Publisher** | Synapsis KS Morocco |
| **Contact Email** | `contact@flottio.com` |
| **Website / Support URL** | `https://flottio.com` |
| **Privacy Policy URL** | `https://flottio.com/privacy` *(unified live policy for Flottio Mobile & Flottio Driver)* |

---

## 5. App Content Declarations (`Contenu de l'application`)

### 5.1 Privacy Policy & Account Deletion URL
Use **`https://flottio.com/privacy`** in both:
- **App content → Privacy policy**
- **App content → Data safety → Delete account URL**

### 5.2 App Access (`Accès à l'application`) & App Store Review Notes
Select: **"All or some functionality is restricted"** → Add new instructions:

- **Name:** `Demo Driver Account (Test Workspace)`
- **Username / Email:** `[DEMO_EMAIL]`
- **Password:** `[DEMO_PASSWORD]`
- **Additional Instructions (EN):**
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
- **Instructions supplémentaires (FR):**
  ```text
  IMPORTANT — ACCÈS EN DEUX ÉTAPES (ESPACE CLIENT + CONNEXION) :

  Il s'agit d'une application professionnelle B2B dédiée aux conducteurs, connectée à un espace Flottio propre à chaque entreprise.

  1. Nom d'espace / Client Name (si demandé) :
  Au premier lancement, l'application se connecte automatiquement à l'espace par défaut « test » (driver.test.flottio.com).
  Toutefois, si l'écran « Connect Workspace » ou « Unable to Reach Workspace » demande un « CLIENT NAME », veuillez saisir uniquement :
     test
  (Ne saisissez PAS l'adresse e-mail dans le champ Client Name.)
  Appuyez ensuite sur CONTINUE / Connect.

  2. Connexion conducteur :
  Une fois la page de connexion affichée, utilisez les identifiants de démonstration ci-dessus :
  - E-mail / Identifiant : [DEMO_EMAIL]
  - Mot de passe : [DEMO_PASSWORD]

  Remarque : Vous pouvez changer d'espace client à tout moment en appuyant sur l'icône globe (🌐) en haut à droite de l'écran de connexion et en saisissant « test ».
  ```

### 5.3 Ads & Advertising ID
- **Contains ads (`Annonces`):** **No** (`Non`)
- **Advertising ID (`Identifiant publicitaire`):**
  - **Does your app use advertising ID?** → **Yes** (`Oui`)
  - **Reason:** Check **Analytics** (`Analyse`) only *(retained via `firebase_analytics` → `com.google.android.gms.permission.AD_ID`)*.

### 5.4 Data Safety Form (`Sécurité des données`)

**Overview answers:**
- Does your app collect or share any of the required user data types? → **Yes**
- Is all of the user data collected by your app encrypted in transit? → **Yes** (HTTPS/TLS)
- Do you provide a way for users to request that their data is deleted? → **Yes** (`https://flottio.com/privacy`)
- Do you share data with third parties? → **No** *(Firebase acts as a service provider/processor for notifications, crash reporting, and analytics)*

**Exact Data Types to Declare:**

| Category | Data Type | Collected | Shared | Optional? | Purpose | Source in Codebase |
| :--- | :--- | :---: | :---: | :---: | :--- | :--- |
| **Location** | Approximate & Precise location | Yes | No | Yes (foreground permission prompt) | App functionality (showing current position on map inside portal) | `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION` (`onGeolocationPermissionsShowPrompt`) |
| **Personal info** | Email address / User IDs | Yes | No | No (required for login) | Account management, App functionality | Tenant web portal login (`driver.<client>.flottio.com`) |
| **Photos and videos** | Photos *(only if camera capture is used inside portal)* | Yes | No | Yes (user-initiated) | App functionality (QR scan / vehicle documentation) | `CAMERA` permission |
| **App activity** | App interactions | Yes | No | No | Analytics | `firebase_analytics` |
| **App info & performance** | Crash logs & Diagnostics | Yes | No | No | Analytics, App functionality | `firebase_crashlytics` |
| **Device or other IDs** | Device or other IDs (FCM token, Installation ID, Advertising ID) | Yes | No | No | App functionality (push alerts), Analytics | `firebase_messaging`, `firebase_analytics` |

> [!TIP]
> **Biometrics:** Biometric authentication (`USE_BIOMETRIC` / `local_auth` / Face ID) runs 100% locally on-device to unlock `flutter_secure_storage`, so biometric data is never collected or transmitted off-device.

### 5.5 Content Rating (IARC) & Target Audience
- **Target Audience:** **18 and over** (`18 ans et plus`) — B2B enterprise driver app; not designed for children.
- **IARC Questionnaire:** Select **Utility, Productivity, Communication, or Other** → Answer **No** to violence, sexuality, language, controlled substances, gambling, and public user-to-user chat/UGC. Expected rating: **PEGI 3 / Everyone**.
- **Government Apps / Financial Features / Health:** **No** (`Non`).

---

## 6. Graphics & Store Assets (`Éléments graphiques`)

### 6.1 App Icon (`512 × 512 px` PNG for Google Play · `1024 × 1024 px` RGB for iOS)
- Based on `assets/images/flottio_logo.png` on a crisp white `#FFFFFF` background (no alpha channel for iOS).

### 6.2 Feature Graphic & Apple Cover (`screenshots/`)
- **Google Play Feature Graphic:** [`screenshots/Flottio Driver.png`](./screenshots/Flottio%20Driver.png) *(verified `1024 × 500 px`, 8-bit RGB PNG, no alpha channel)*
- **Apple Cover / Promotional Graphic:** [`screenshots/CoverForApple.png`](./screenshots/CoverForApple.png) *(verified `3840 × 1646 px`, 8-bit RGB PNG, no alpha channel)*
- Keep all text and logo elements within the **center 15% safe zone** (at least 40 px margin from edges).

- **Brand Palette:** Deep Slate `#0F172A`, Indigo `#6366F1` / `#4F46E5`, Emerald `#10B981`, Crisp White `#FFFFFF`

**Copy Overlay — English (`en-US`):**
- **Badge / Eyebrow:** `DRIVER APP`
- **Header:** `Flottio Driver` *(or `Drive Smarter. Drive Greener.`)*
- **Sub-header:** `Eco-Driving & Performance Hub` *(or `Track your eco-driving score, trips & live alerts`)*
- **Footer:** `© Synapsis KS • Morocco` *(no year so the graphic stays evergreen)*

**Copy Overlay — French (`fr-FR`):**
- **Badge / Eyebrow:** `APP CONDUCTEUR`
- **Header:** `Flottio Driver` *(or `Conduisez Mieux. Conduisez Éco.`)*
- **Sub-header:** `Hub Éco-Conduite & Performance` *(or `Suivez votre éco-score, trajets et alertes en direct`)*
- **Footer:** `© Synapsis KS • Maroc` *(sans année pour rester intemporel)*

**AI Image Prompt — Minimalist Dark Telemetry & Glassmorphism Eco-Score (Used Style):**
> `Minimalist dark tech background banner (1024x500, 2:1 aspect ratio) for a mobile telematics app. Deep slate blue-black background (#0F172A) with a soft glowing indigo (#6366F1) and emerald (#10B981) mesh gradient on the right side. Subtle 3D glassmorphism elements floating on the right: a glowing eco-driving score ring gauge (94), a GPS navigation pin, and a shield icon for safe driving. The left side is kept clean and dark for the Flottio logo and bold white typography. Modern Apple/Stripe-inspired SaaS marketing banner, ultra-crisp, smooth lighting, no watermarks.`

### 6.3 Phone Screenshots (`screenshots/`, 2–8 screenshots)

All 7 source screenshots are included in [`screenshots/`](./screenshots/):

| Slide | File | EN Title & Subtitle | FR Title & Subtitle |
| :---: | :--- | :--- | :--- |
| **1** | [`Login.png`](./screenshots/Login.png) | **Login**<br>`Secure driver workspace access` | **Connexion**<br>`Accès sécurisé à votre espace` |
| **2** | [`Home.png`](./screenshots/Home.png) | **Eco-Driving Score**<br>`Vehicle status & live score gauge` | **Score Éco-Conduite**<br>`Véhicule assigné et score en direct` |
| **3** | [`Coaching.png`](./screenshots/Coaching.png) | **Driver Coaching**<br>`Eco practices, tips & DDC quiz` | **Coaching Conducteur**<br>`Bonnes pratiques et simulation DDC` |
| **4** | [`JMP.png`](./screenshots/JMP.png) | **Journey Plans (JMP)**<br>`Calendar & trip schedule view` | **Plans de Trajet (JMP)**<br>`Planning calendrier et missions` |
| **5** | [`Record.png`](./screenshots/Record.png) | **Fuel Records**<br>`Log fill-ups & track fuel costs` | **Suivi Carburant**<br>`Enregistrez vos pleins facilement` |
| **6** | [`Rankings.png`](./screenshots/Rankings.png) | **Fleet Rankings**<br>`Weekly standings & driver leaderboard` | **Classement Flotte**<br>`Suivez votre rang chaque semaine` |
| **7** | [`Notifs.png`](./screenshots/Notifs.png) | **Live Alerts**<br>`Safety events, JMP & DDC reminders` | **Alertes en Direct**<br>`Sécurité, JMP et rappels DDC` |

> [!TIP]
> **Quick review note on screenshots:** `Login.png` still shows the old `cegelec` pill in the top-right corner (before switching to the globe icon), and `Home.png` shows `Test Dev` / `AYOUB TISSIR` / `NO PLATE`. If you publish publicly, consider retaking `Login.png` with the new globe icon before uploading to the stores.
