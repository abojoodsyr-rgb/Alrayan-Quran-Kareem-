# الريان – القرآن الكريم تلاوة وقراءة

Android application (Java + WebView) designed to remain lightweight and support Android 5.0+ at the manifest level (minSdk 21). The project uses no Firebase and no paid API.

## Build APK

1. Upload the entire folder contents to a GitHub repository (keep `.github/workflows/build-apk.yml`).
2. Open the repository → Actions → **Build Android APK** → Run workflow (or push to `main`).
3. Open the completed workflow run → Artifacts → `AlRayan-Quran-APK` and download the ZIP containing `app-debug.apk`.

You can also build locally with JDK 17, Android SDK 35 and Gradle 8.9+ using `gradle assembleDebug`.

## Features in this starter release
- Arabic light interface, 114-surah index, search, font sizing.
- A dedicated Settings screen with persistent light/dark appearance, font size, default reciter, and data controls.
- Quran text retrieved from AlQuran Cloud API on first launch and cached in localStorage for subsequent offline reading.
- Resume reading and save surah bookmark.
- Audio streaming with selectable reciters (requires internet).

## Important data notes
- Quran text is served as the `quran-uthmani` edition by AlQuran Cloud; verify the source/version and attribution before public distribution. Tanzil's Quran text licence requires verbatim reproduction, attribution, a link to tanzil.net, and inclusion of its copyright notice. See https://tanzil.net/docs/Text_License
- This starter does not bundle the Quran text in the APK. First launch requires internet; after successful retrieval, reading is cached on the device. Audio is streamed sequentially by ayah; the current ayah can be downloaded. Whole-surah offline audio packs are not included in this starter build.
- This is a debug-build starter. Before Play Store/public release, complete QA, privacy review, signing configuration, and verify all Quran text/audio sources.
