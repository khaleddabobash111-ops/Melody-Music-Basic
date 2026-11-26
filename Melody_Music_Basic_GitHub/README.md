# Melody Music Basic

A minimal Flutter starter version of Melody Music.

## Included
- Simple dark music-player interface
- Three demo playlist items
- Selectable demo tracks
- Play/pause button for UI demonstration

## Important
This is a basic UI starter. It does **not** play real audio yet. No audio files,
database, permissions, or `audio_service` integration are included.

## Run locally

Install Flutter, then run:

```bash
flutter pub get
flutter run
```

## Build APK locally

```bash
flutter build apk --release
```

The APK will be created at:

`build/app/outputs/flutter-apk/app-release.apk`

## Build APK with GitHub Actions

1. Upload this folder's contents to a GitHub repository.
2. Open the repository's **Actions** tab.
3. Run **Build Android APK**.
4. Download the `melody-music-basic-apk` artifact from the completed workflow.

GitHub Actions generates the Android platform files during the workflow.
