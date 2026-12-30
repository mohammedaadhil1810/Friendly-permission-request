# Platform setup for the camera permission

## Android: android/app/src/main/AndroidManifest.xml
Add inside <manifest>, above <application>:

    <uses-permission android:name="android.permission.CAMERA" />

## iOS: ios/Runner/Info.plist
Add inside <dict>:

    <key>NSCameraUsageDescription</key>
    <string>We use the camera only to take the photo you asked for.</string>

Then run: flutter pub get
