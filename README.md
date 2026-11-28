# KURD VIP — Flutter starter

This is the first runnable **frontend MVP** for KURD VIP, built with Flutter for Android and iOS.

## Included
- Kurdish Sorani, Arabic, and English language switching
- RTL layout for Kurdish and Arabic; LTR for English
- Home, Rooms, Messages, Profile, Settings, and Admin preview screens
- Room list and local demo chat interaction
- Royal gift catalogue placeholders (lion, peacock, panther, eagle)
- Dark purple / gold visual theme

## Run
1. Install Flutter SDK and Android Studio (Android) or Xcode (iOS/macOS).
2. Unzip this project.
3. In the project folder run:
   ```bash
   flutter pub get
   flutter run
   ```

## Important: what is not connected yet
This is a frontend starter, not a production social app. Real accounts, cloud database, real-time chat, voice rooms, moderation, push notifications, payments/coin ledger, and animated MP4 gifts still need backend integration, provider credentials, security rules, and device testing. The gift images here are emoji placeholders, not MP4 animations.

## Production next steps
1. Add Supabase/Firebase authentication and database.
2. Add real-time chat and voice-room provider (e.g. Agora or a comparable service).
3. Build secure admin roles and audit logs.
4. Add a server-authoritative wallet/coin ledger and payment integrations.
5. Produce original 3D gift animations as MP4 with licensing and optimize for mobile.
6. Add reporting/blocking, age/safety controls, privacy policy, and app-store compliance.

## Build an APK with GitHub Actions (no local Flutter installation needed)
1. Create a GitHub repository and upload the contents of this folder to its `main` branch.
2. Open the repository's **Actions** tab.
3. Select **Build KURD VIP Android APK** and choose **Run workflow** (or push to `main`).
4. When the run finishes, open it and download the `kurd-vip-release-apk` artifact.
5. Extract the artifact; it contains `app-release.apk`.

This workflow compiles the Android frontend. It does not add backend services or turn demo interactions into live chat/voice.
