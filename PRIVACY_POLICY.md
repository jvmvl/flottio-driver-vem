# Privacy Policy — Flottio Driver (`com.flottio.driver`)

**Effective Date:** November 2026  
**Publisher & Data Controller:** Synapsis KS Morocco  
**Application Identifier:** `com.flottio.driver` (Android & iOS)  
**Target Portal:** `https://driver.<company>.flottio.com`

---

## 1. Overview & Purpose
**Flottio Driver** is an enterprise driver companion mobile application developed and published by **Synapsis KS Morocco**. It connects professional drivers authorized by their employer organization to their dedicated company workspace (`https://driver.<company>.flottio.com`) to view personal Eco-Driving scorecards, execute Journey Management Plan (JMP) missions, submit digital pre-trip vehicle inspections, report maintenance issues, and toggle their **Pro / Private Privacy Mode**.

---

## 2. Device Permissions & Data Collection Disclosures

### 2.1 Location Data (`ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `NSLocationWhenInUseUsageDescription`)
- **Purpose:** Used to display the driver's real-time location on the navigation map, validate arrival at assigned Journey Management Plan (JMP) checkpoints, and assist field operations.
- **Driver Privacy Mode (Pro / Private):** When a driver switches to **Private Mode** outside working hours, live location visibility is masked from fleet managers and dispatchers.
- **No Advertising Use:** Location data is strictly operational and is never sold or shared with advertising networks.

### 2.2 Camera Access (`android.permission.CAMERA`, `NSCameraUsageDescription`)
- **Purpose:** Used strictly upon explicit user interaction to scan vehicle/workspace QR codes and capture photos for digital vehicle inspections or mechanical issue reports. The camera is never accessed in the background.

### 2.3 Biometric Authentication (`android.permission.USE_BIOMETRIC`, `NSFaceIDUsageDescription`)
- **Purpose:** Used 100% locally on-device via `local_auth` and `flutter_secure_storage` (Android Keystore / iOS Keychain) to unlock the driver's saved session token using Face ID, Touch ID, or fingerprint. Biometric data never leaves the user's device and is never accessible to Synapsis KS Morocco.

### 2.4 Push Notifications & Crash Diagnostics (`firebase_messaging`, `firebase_crashlytics`)
- **Purpose:** Firebase Cloud Messaging (FCM) is used to deliver real-time mission notifications, safety alerts, and inspection reminders. Firebase Crashlytics collects anonymized crash logs to ensure application reliability.

---

## 3. Data Security, Retention & User Rights (Moroccan Law 09-08 & GDPR)
- **Encryption:** All network traffic is encrypted using HTTPS / TLS 1.3.
- **Data Sharing:** Operational records are accessible solely to the driver's authorizing employer organization. Synapsis KS Morocco never sells user data to third parties.
- **Your Rights & Account Deletion:** In accordance with Moroccan Law No. 09-08 (CNDP) and GDPR, users may request access, correction, or deletion of their account data through their fleet administrator or by contacting our Data Protection Officer (DPO):
  - **Company:** Synapsis KS Morocco
  - **Email:** `privacy@flottio.com` / `contact@flottio.com`

---

*© 2026 Synapsis KS Morocco. All rights reserved.*
