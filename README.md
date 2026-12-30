# Lesson 18: Friendly permission request

## What I did
- The app asks for camera permission only when the user taps "Take a photo".
- Before the system prompt, a dialog explains why the camera is needed.
- Allowed: the camera opens and the photo shows on screen.
- Denied: a message tells the user they can try again.
- Permanently denied: a dialog explains how to turn the camera on in Settings, with an "Open Settings" button.
- Data used: no personal data. The app only shows the photo the user takes on their own phone.

## What I learned
(Write this part in your own words after testing on your phone.)
- Asking at the right moment, with a reason, gets better answers than asking on launch.
- A permanent denial cannot be fixed by asking again, so the app must send the user to Settings.

## How to run
1. flutter create . (if needed), then copy lib/main.dart and pubspec.yaml here.
2. Follow SETUP_NOTES.md for Android and iOS.
3. flutter pub get, then flutter run on a real phone.

## Test checklist
- [ ] First tap shows the explanation dialog
- [ ] "Not now" leaves the app working
- [ ] Allow opens the camera
- [ ] Deny shows the retry message
- [ ] Deny twice (permanent on Android) shows the Settings dialog
- [ ] Changing the permission in Settings and returning works

## Screenshots
Put real screenshots from your phone in the screenshots/ folder:
1. explanation dialog
2. denied message
3. permanently denied dialog
4. photo taken
