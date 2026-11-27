# Jigsaw Puzzle

A free, offline-first Flutter jigsaw puzzle game for Android and iOS. Turn personal photos or original built-in artwork into a puzzle, then put the pieces back together.

## Features

- **Real jigsaw geometry:** Interlocking tabs and sockets with matching neighbouring edges.
- **Your own photos:** Choose an image from the device photo library.
- **A curated offline collection:** 16 optimized nature and wildlife photographs are included in the app and work without an internet connection.
- **Three challenges:** Easy (9 pieces), Medium (16 pieces), and Hard (25 pieces).
- **Picture hint:** Preview the complete image while solving.
- **Game stats:** Track elapsed time, moves, remaining pieces, and completion progress.
- **Animated feedback:** Pieces animate into place and the board highlights while a piece is dragged over it.
- **Resume later:** The active image and puzzle progress are saved locally on the device.
- **Private by design:** Photos and save data stay in app-private local storage. There are no accounts, ads, subscriptions, or paid features.

## Run locally

Install the Flutter SDK, then run:

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

On Android or iOS, grant photo-library access when prompted. Built-in puzzles can be played without granting photo-library access.

## Local save data

The active photo is stored in the app's private documents directory. Puzzle dimensions, placed-piece indexes, timer, and move count are stored locally and used to restore the active game after the app is closed. Removing the app or clearing its application data removes the local save.

## Android builds through GitHub Actions

No Android SDK is needed on a developer's computer to produce Android builds. Every push to `main`, pull request, or manual workflow dispatch runs the Flutter checks and then builds:

- ABI-specific release APKs for ARM32, ARM64, and x86-64 devices.
- A Google Play Android App Bundle (`.aab`).
- A private Dart-symbol and Android R8 mapping archive for crash deobfuscation.

Open the repository's **Actions** tab, select **Flutter checks and Android builds**, open a successful run, and download the artifacts at the bottom of the run summary.

The release APKs and App Bundle are obfuscated. The APK downloads are split by CPU architecture so a device does not carry native libraries for other architectures. They remain unsigned until the Play upload key is configured. Use the ARM64 APK for most modern Android phones.

### Play signing

Do not commit a keystore or `android/key.properties`. To enable signed release builds, add these repository Actions secrets:

- `ANDROID_KEYSTORE_BASE64` — Base64-encoded upload keystore.
- `ANDROID_KEYSTORE_PASSWORD`
- `ANDROID_KEY_ALIAS`
- `ANDROID_KEY_PASSWORD`

The workflow decodes the keystore only on the ephemeral GitHub runner and writes a temporary `android/key.properties`. When the secrets are absent, the ABI-specific APKs and App Bundle are generated as unsigned release candidates.

**Permanent Android application ID:** `tech.iox.jigsawpuzzle`. This identifier is now set in the Android Gradle namespace, application ID, and Kotlin entry-point package. Keep it unchanged for all future Play Store updates.

## Project structure

- `lib/main.dart` — game flow, UI, photo selection, timer, and local save/restore.
- `lib/puzzle_logic.dart` — puzzle dimensions and deterministic complementary edge generation.
- `lib/jigsaw_piece.dart` — piece clipping paths and board-slot painting.
- `lib/puzzle_library.dart` — the offline photo library and category-filtered gallery.
- `test/puzzle_logic_test.dart` — puzzle dimension and edge-geometry tests.

## Project values

Jigsaw Puzzle is intended as a small gift: free to play, with no ads and no paid features.


## Android size and obfuscation

Production builds use Flutter's `--obfuscate` and `--split-debug-info` options. The matching Dart symbols and Android R8 `mapping.txt` file are uploaded as a separate private GitHub Actions artifact named `jigsaw-puzzle-private-obfuscation-symbols`. Keep that archive for every published version; do not ship it to users or commit it to the repository.

To symbolicate an obfuscated Flutter stack trace, save the Dart crash trace to a text file and run:

```sh
flutter symbolize \
  -i crash.txt \
  -d path/to/app.android-arm64.symbols
```

APK artifacts are built with `--split-per-abi`. The Play Store upload should use the AAB; Google Play generates device-specific APKs from it. Debug builds are intentionally not published as downloadable release artifacts because debug packages are substantially larger.

## Offline photo credits

The bundled photographs and their Unsplash photographer credits are listed in [assets/puzzles/ATTRIBUTION.md](assets/puzzles/ATTRIBUTION.md). The image files are resized to 960 × 720 and compressed for offline use.
