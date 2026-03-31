# Tickit

A simple and clean to-do list app built with Flutter. Manage your tasks with a modern dark-themed interface, persistent local storage, and cross-platform support.

## Features

- Add, complete, and delete tasks
- View active and completed tasks in separate screens
- Completion timestamps on finished tasks
- Clear all completed tasks at once
- Data persists between sessions (stored locally on device)
- Runs on Android, iOS, Web, Windows, Linux, and macOS

## Screenshots

| Home | Add Task | Task Added | Completed |
|------|----------|------------|-----------|
| ![Home](tickit/screenshots/home.png) | ![Add Task](tickit/screenshots/addTask.png) | ![Task Added](tickit/screenshots/taskAdded.png) | ![Completed](tickit/screenshots/completed.png) |

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) >= 3.35.0 (includes Dart)

You only need additional tools for the platform(s) you want to target:

- **Android** — Android SDK + an emulator or physical device
- **Web** — Chrome (or any modern browser)
- **Windows** — Visual Studio Build Tools
- **iOS / macOS** — Xcode (macOS only)

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/Hadia-Arab/tickit
cd Tickit/tickit
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Verify your environment

```bash
flutter doctor
```

Resolve any issues reported by `flutter doctor` before proceeding.

## Running the App

### List available devices

```bash
flutter devices
```

### Run on a specific device

```bash
flutter run -d <device_id>
```

### Common run targets

```bash
# Android emulator
flutter run -d android

# iOS simulator (macOS only)
flutter run -d ios

# Chrome (web)
flutter run -d chrome

# Windows desktop
flutter run -d windows

# Linux desktop
flutter run -d linux
```

### Hot reload and hot restart

While the app is running:

- Press `r` in the terminal to hot reload
- Press `R` to hot restart
- Press `q` to quit

## Building for Release

### Android APK

```bash
flutter build apk
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Play Store)

```bash
flutter build appbundle
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS (macOS only)

```bash
flutter build ios
```

Output: `build/ios/iphoneos/Runner.app`

### Web

```bash
flutter build web
```

Output: `build/web/`

### Windows

```bash
flutter build windows
```

Output: `build/windows/runner/Release/`

### Linux

```bash
flutter build linux
```

Output: `build/linux/x64/release/bundle/`

## Testing

### Run all tests

```bash
flutter test
```

### Run with coverage

```bash
flutter test --coverage
```

### Run a specific test file

```bash
flutter test test/widget_test.dart
```

## Code Quality

### Analyze for issues

```bash
flutter analyze
```

### Format code

```bash
dart format lib/ test/
```

### Auto-fix lint issues

```bash
dart fix --apply
```

## Project Structure

```
tickit/
├── lib/
│   ├── main.dart               # App entry point and theme setup
│   ├── app_colors.dart         # Centralized color constants
│   ├── models/
│   │   └── task.dart           # Task data model with JSON serialization
│   ├── services/
│   │   └── task_service.dart   # Business logic and local storage
│   ├── screens/
│   │   ├── home_screen.dart    # Active tasks screen
│   │   └── completed_screen.dart # Completed tasks screen
│   └── widgets/
│       └── task_tile.dart      # Reusable task list item widget
└── test/
    └── widget_test.dart        # Widget tests
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter |
| Language | Dart |
| Local storage | shared_preferences |
| Date formatting | intl |
| State management | StatefulWidget + setState |
| Theme | Material Design 3 (dark) |

## Cleaning Up

Remove build artifacts:

```bash
flutter clean
```

Then run `flutter pub get` again before building.

