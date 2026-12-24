# JyotirNova Flutter Starter

**Tagline:** Ancient Wisdom. Cosmic Intelligence.

This is a fresh Flutter starter project for the JyotirNova Android app. It includes a branded UI prototype, five navigation areas, a birth-details form preview, a chart illustration, and placeholder feature areas.

## Important status

This package is a **source-code starter**, not an APK. The astrology screens are illustrative placeholders. It does not yet calculate planetary positions, Kundali charts, divisional charts, KP sub-lords, Shadbala, Dashas, Panchang, or matching results. These must be implemented and validated separately before the app is used commercially.

The included PNGs are branding concepts. The square emblem is not yet a production adaptive Android icon. We can convert and install final assets after the first build.

## Build on Windows

1. Install Flutter and Android Studio:
   - Flutter: https://docs.flutter.dev/get-started/install/windows
   - Android Studio: https://developer.android.com/studio
2. Extract this ZIP to a simple folder, for example `C:\JyotirNova`.
3. Open PowerShell in that folder.
4. Run these commands:

```powershell
flutter create --platforms=android .
flutter pub get
flutter doctor
flutter run
```

5. To create a debug APK for your Android phone:

```powershell
flutter build apk --debug
```

The APK will be at:

`build\app\outputs\flutter-apk\app-debug.apk`

Copy that APK to your phone and install it. You may need to allow installation from the file manager/browser you used to download it.

## Phone-only note

A phone can install and test an APK, review screens, and send screenshots. Building and maintaining this Flutter project is substantially easier on a Windows or Mac computer. We can still use your phone for reviews and testing.

## Ownership and publishing

Keep the project ZIP, source repository, signing credentials, Google Play Console account, and payments profile under your own control. Do not share passwords or signing keys in chat. Google Play publishing requires your own developer account and applicable registration/payment steps.

## Next development stages

1. Build and install the UI prototype.
2. Finalise icon, splash screen, app package ID and brand assets.
3. Add a validated astronomical calculation layer with documented ayanamsa, house-system, timezone and precision settings.
4. Add Vedic, KP, Vargas, Shadbala, Dashas, matching and reporting modules.
5. Add privacy, consent, security, testing, accessibility and payment integration before launch.

Trademark clearance for JyotirNova is still pending. Do not treat the name or logo as legally cleared yet.
