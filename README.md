# 🐾 Pet Finder App

A modern **Flutter** application for finding and discovering pets — built with **Clean Architecture** principles and powered by **BLoC state management**.

---

## ✨ Features

- 🐶 **Onboarding Experience:** Smooth introduction for new users  
- 🐕 **Pet Discovery:** Browse and explore available pets with details  
- 🐈 **Pet Categories:** Filter pets by various types  
- 🔍 **Search Functionality:** Advanced search and filters  
- 📚 **Breed Information:** Detailed breed models and info  
# 🐾 Pet Finder App

A modern Flutter app to discover pets, built with a clean, scalable architecture and BLoC for state management.

—

## ✨ Features

- 🐶 Smooth onboarding experience
- 🐕 Browse pets with details
- 🐈 Category-based filtering
- 🔍 Search with filters
- 📱 Responsive UI
- ⚡ Image caching for performance

—

## 🏗️ Architecture (Overview)

The project uses a feature-first structure with shared layers under `core`.

```
lib/
├── core/
│   ├── bloc/                        # Common BLoC utilities/observer
│   ├── di/                          # Dependency injection
│   ├── extensions/                  # Utilities & extensions
│   ├── networking/                  # Dio setup & networking
│   ├── routing/                     # Navigation & routing
│   ├── theming/                     # Colors, styles, typography
│   └── widgets/                     # Reusable widgets
├── features/
│   ├── onboarding/
│   │   └── presentation/
│   │       ├── screens/
│   │       └── widgets/
│   ├── home/
│   │   └── presentation/
│   │       ├── screens/
│   │       └── widgets/
│   └── splash/
│       └── presentation/
│           └── screens/
├── main.dart
└── pet_finder_app.dart
```

—

## 🛠️ Tech Stack (from `pubspec.yaml`)

- flutter_bloc • get_it • go_router
- dio • retrofit • pretty_dio_logger
- freezed/freezed_annotation • json_serializable • build_runner
- flutter_screenutil • flutter_svg • cached_network_image • gap
- flutter_secure_storage

Note: Check exact versions in `pubspec.yaml` for updates.

—

## 🚀 Getting Started

### Prerequisites
- Flutter (stable channel)
- Dart SDK: >= 3.8.1 (matches `environment.sdk`)
- Android Studio or VS Code
- iOS toolchain (optional for iOS builds)

### Install & Run
1) Get dependencies
```bash
flutter pub get
```
2) Generate code (if using freezed/retrofit)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```
3) Run the app
```bash
flutter run
```

—

## 🧪 Code Generation

- Watch mode:
```bash
flutter pub run build_runner watch --delete-conflicting-outputs
```
- One-time build:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

—

## 📂 Assets Structure
```
assets/
└── images/
		├── home/
		├── onboarding/
		└── splash/
```

—

## 🖼️ Screenshots

| Splash | Onboarding | Home |
|-------|------------|------|
| ![Splash](screen_shots/splash.png) | ![Onboarding](screen_shots/onboarding.png) | ![Home](screen_shots/home.png) |

—

## ⚙️ Configuration

- Networking: `lib/core/networking/`
- Router: `lib/core/routing/app_router.dart`
- Theming: `lib/core/theming/`

—

## 🌿 Branching & Commits (optional but recommended)

- Branches:
	- `main`: stable releases
	- `develop`: day-to-day development
	- `feature/<name>`: new features (e.g., `feature/onboarding`)
	- `refactor/<scope>`: refactors and cleanups

- Conventional Commits examples:
	- `feat: ...`, `fix: ...`, `refactor: ...`, `docs: ...`, `chore: ...`

—

## 🤝 Contributing

Contributions are welcome. Please open an issue before major changes and follow the commit style above.

—

## 📜 License

No license specified yet. Consider adding one (e.g., MIT).
### 🌍 API Configuration
Edit your API endpoints in:
```
lib/core/networking/api_constants.dart
```

### 🎨 Theme Configuration
Customize app colors, styles, and typography in:
```
lib/core/theming/
```

---

## 👨‍💻 Author

**Mohamed Elsayed**  
[LinkedIn Profile](https://www.linkedin.com/in/mosayyyed)  
Software Engineer | Flutter Developer  

