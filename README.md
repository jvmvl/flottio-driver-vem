# EcoDrive & JMP

Dedicated mobile companion app for **VEM** drivers, powered by the [Flottio](https://flottio.com) telematics platform by **Synapsis KS Morocco**.

## Overview

**EcoDrive & JMP** connects directly to the VEM driver workspace (`https://driver.vem.flottio.com`) without requiring manual workspace configuration, giving drivers a fast native mobile experience for eco-driving performance and journey management.

### Key Features

- **Eco-Driving & Performance Hub**: Track driving scores, assigned vehicle status, odometer readings, and Defensive Driving Certificate (DDC) validity.
- **Journey Management Plans (JMP)**: Manage scheduled trips with list and calendar views, submission tracking, and approval notifications.
- **Coaching & DDC Simulations**: Access eco-driving best practices, video guides, and DDC practice simulations.
- **Fuel Fill-Up Logging**: Record refuel entries with quantity, price, odometer reading, station, and payment details.
- **Fleet Rankings**: View weekly eco-driving standings and track progress over time.
- **Native Capabilities**: Push notifications (Firebase Cloud Messaging), biometric token storage, geolocation & camera permissions, and native report sharing.

## App Configuration

| Setting | Value |
| :--- | :--- |
| **Display Name** | `EcoDrive & JMP` |
| **Android `applicationId`** | `com.synapsisks.ecodrive` |
| **iOS Bundle Identifier** | `com.synapsisks.ecodrive` |
| **OAuth / Deep-Link Scheme** | `com.synapsisks.ecodrive` |
| **Target Workspace** | `vem` (`https://driver.vem.flottio.com`) |
| **Firebase Project** | `flottio-driver-mobile` |

## Development & Build

Install dependencies and run locally:

```shell
flutter pub get
flutter run
```

Run static analysis and unit tests:

```shell
flutter analyze
flutter test
```

Build a signed Android App Bundle (`.aab`) for Google Play (requires `android/key.properties`):

```shell
flutter build appbundle --release
```

## Publisher

**Synapsis KS Morocco** — [https://flottio.com](https://flottio.com)
