# Demo Facebook Homepage (Learning Project)

This folder contains a **learning/demo Flutter app** that recreates a Facebook-like home experience to practice:

- Flutter UI layout (feed, stories, app bars, bottom navigation)
- Navigation between screens
- Firebase Authentication (email/password + Google sign-in)
- Basic Firestore usage (creating a `users/{uid}` profile document)

The app name in Flutter tooling is `test_app` (see `pubspec.yaml`).

---

## What this app includes

**UI screens**

- Splash screen (entry point)
- Sign-in / Sign-up screen
  - Email + password sign-in
  - Email + password registration (sends verification email)
  - Password reset email
  - Google sign-in
- Facebook-style home feed UI
- Friends screen
- Watch screen (video content)

**Firebase features**

- `firebase_core` to initialize Firebase
- `firebase_auth` for authentication
- `google_sign_in` for Google OAuth (mobile + web handling)
- `cloud_firestore` to create a basic `users/{uid}` document

---

## Getting started

From this folder:

```powershell
flutter pub get
flutter run
```

If you want to run on a specific device (example Android emulator):

```powershell
flutter devices
flutter run -d emulator-5554
```

---

## Firebase setup notes

This project uses Firebase. Ensure you have:

1. A Firebase project created
2. Correct configuration files generated (Android/iOS/Web)
3. Sign-in methods enabled in Firebase Console:
   - Email/Password
   - Google

The code initializes Firebase in `lib/main.dart`.

---

## Project structure (high level)

```
demo_facebook_homepage/
	lib/
		main.dart                    # Firebase init + app entry
		splash_screen.dart           # Splash UI
		sign_in_page.dart            # Email + Google auth UI
		auth_service.dart            # Auth + Firestore user doc helper
		facebook_home_page.dart      # Feed UI + navigation
		facebook_friends_page.dart   # Friends tab
		facebook_watch_page.dart     # Watch tab (video)
		firebase_options.dart        # Firebase config (generated)
	assets/images/                 # Local images (e.g. logo)
```

---

## Troubleshooting

- **Google sign-in fails on Android**: verify the SHA-1/SHA-256 keys are set in Firebase Console for your Android app, then re-download `google-services.json`.
- **Email verification**: registration sends a verification email. Sign-in still works, but the UI warns if email is not verified.
- **Gradle download errors**: this is usually network/DNS/proxy related. Retry when your connection is stable.

---

## Learning checklist (ideas)

- Replace hard-coded demo posts with Firestore posts
- Add persistent user profile editing
- Improve navigation (named routes)
- Add better state management (Provider/Riverpod/Bloc)
