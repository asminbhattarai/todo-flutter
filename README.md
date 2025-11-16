# Flutter To-Do App

A Flutter application for managing tasks with complete CRUD operations, built with Hive for local storage.

## Features

- Complete CRUD operations for tasks and categories
- Task prioritization (low, Medium, High)
- Due date management
- Category organization
- Search and filter functionality
- Undo deleted tasks with SnackBar
- Offline-first with Hive NoSQL database
- Clean Material Design UI with custom theming

## APK Download

If you need apk file, you can download it from [here](https://github.com/asminbhattarai/todo-flutter/releases). The prerequisites mentioned below are not required to download the apk file.

## Prerequisites

- Flutter 3.0.0 or higher
- Android Studio or VS Code
- Android emulator or physical device

## Installation

1. Clone the repository
   ```bash
   git clone https://github.com/asminbhattarai/todo-flutter.git
   cd todo-flutter
   ```

2. Install dependencies
   ```bash
   flutter pub get
   ```

3. Generate app icons
   ```bash
   dart run flutter_launcher_icons:main
   ```

4. Run the app
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── config/        # App theme and configuration
├── models/        # Data models
├── providers/     # State management
├── repositories/  # Data access layer
├── screens/       # App screens
├── utils/         # Constants and extensions
└── widgets/       # Reusable UI components
```

## Dependencies

- Hive - Fast NoSQL database for local storage
- provider - State management solution
- intl - Internationalization and date formatting
- flutter_launcher_icons - App icon generation
- google_fonts - Custom typography
- flutter_slidable - Swipe actions for tasks
- uuid - Unique ID generation

## Building for Production

```bash
# Clean build artifacts
flutter clean

# Install dependencies
flutter pub get

# Build release APK
flutter build apk --release
```

APK location: `build/app/outputs/flutter-apk/app-release.apk`

## Author

Made by Asmin Bhattarai

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

Happy Coding! :)
