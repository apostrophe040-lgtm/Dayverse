# DAYVERSE

**Make Life Meaningful.**

Android-first Flutter starter for a premium personal life-management product.

## Included in this first milestone

- Premium graphite dark theme and reusable design tokens
- Five-destination navigation: Home, Dayflow, Mindspace, Goals, You
- Home dashboard with date-aware greeting and focus overview
- Dayflow task capture and interactive completion
- Mindspace note capture
- Goals progress interactions
- Profile/settings overview
- Feature-first folder structure

## Requirements

- Flutter stable (Dart 3.4+)
- Android Studio or Android SDK
- JDK supported by your installed Flutter/Gradle toolchain

## Run

```bash
flutter pub get
flutter run
```

## Build a release APK

```bash
flutter build apk --release
```

Output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

For Play Store:

```bash
flutter build appbundle --release
```

## Architecture

- `app/`: app bootstrap and route configuration
- `core/theme/`: design tokens and Material theme
- `shared/widgets/`: reusable UI components
- `features/`: feature-owned presentation and future domain/data layers

## Next engineering milestones

1. Add persistent repositories for tasks, notes, habits and goals.
2. Add local notifications and reminder scheduling.
3. Add onboarding, profile settings and accessibility review.
4. Add authentication and optional cloud sync.
5. Add tests, CI workflow, signing configuration and release pipeline.

The current screens are an interactive starter implementation. Data is held in memory in this milestone; it is not yet synchronized or persisted after the app is closed.


## Build an APK with GitHub Actions

1. Create a new GitHub repository and upload this project.
2. Make sure the default branch is named `main`.
3. Open the repository's **Actions** tab.
4. Select **Build DAYVERSE APK** and choose **Run workflow** (or push to `main`).
5. Wait for the workflow to finish successfully.
6. Open the completed workflow run and download the `dayverse-release-apk` artifact.
7. Extract the ZIP artifact and install `app-release.apk` on your Android phone.

The workflow generates the Android platform scaffold, installs Flutter dependencies,
analyzes the Dart project, builds a release APK, and uploads it as an artifact.
This produces an unsigned-by-your-own-key release build suitable for personal testing;
configure Android app signing before publishing to Google Play.
