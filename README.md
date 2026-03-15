# Instagram Feed Clone (Flutter)

## Project Overview

This project is a Flutter implementation of the **Instagram Home Feed UI** with key interactions and architectural practices.
The goal of this project was to replicate the real Instagram feed experience while following clean architecture and proper state management practices.

---

## Demo Video

Watch the demo here:
VIDEO LINK → https://1drv.ms/v/c/7f7a318566d578a5/IQByTyWJh0WiQ75xRq48vrhGAc7AdtNNo-cZh-2wzpa6gOw?e=qwxigt

The demo shows:

* Shimmer loading state
* Smooth infinite scrolling
* Pinch-to-Zoom interaction
* Like and Save toggle interactions
* Instagram-style scrolling behavior

---

## How to Run the Project

Follow these steps to run the project locally.

### 1. Clone the Repository

```bash
git clone https://github.com/sanskar024/Instagram_homepage.git
```

### 2. Navigate to the Project Folder

```bash
cd Instagram_homepage
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the Application

Connect an emulator or physical device and run:

```bash
flutter run
```

---

## Requirements

Make sure the following are installed before running the project:

### Development Environment

* Flutter SDK
* Android Studio or VS Code
* Android Emulator or Physical Device

You can verify your Flutter installation using:

```bash
flutter doctor
```

### Flutter Dependencies

The project uses the following packages:

* **provider** → state management
* **cached_network_image** → network image loading and caching
* **pinch_zoom_release_unzoom** → pinch-to-zoom image interaction

These dependencies will automatically install when running:

```bash
flutter pub get
```

---

## Features

* Instagram-style Home Feed UI
* Stories tray with gradient story ring
* Carousel posts with horizontal scrolling
* Pinch-to-Zoom image interaction
* Double-tap like animation
* Toggle Like and Save interactions
* Snackbar feedback for unimplemented buttons
* Shimmer loading effect for initial data load
* Smooth infinite scrolling feed
* Cached network images for optimized loading
* Clean folder structure with separation of concerns

---

## State Management

This project uses **Provider** for state management.

Provider was chosen because:

* It is lightweight and easy to implement.
* It provides reactive UI updates when application state changes.
* It separates business logic from UI components.
* It scales well for medium-sized Flutter applications.

The feed state is handled in:

```
lib/providers/feed_provider.dart
```

Responsibilities of the provider:

* Managing the list of posts
* Simulating API latency (1.5 seconds delay)
* Handling infinite scroll pagination
* Updating UI through `notifyListeners()`

---

## Architecture

The project follows a **clean separation of concerns**:

```
lib/
 ├ models/
 │   └ post_model.dart
 │
 ├ providers/
 │   └ feed_provider.dart
 │
 ├ screens/
 │   ├ home_screen.dart
 │   ├ search.dart
 │   ├ reels.dart
 │   ├ profile.dart
 │   └ bottom_nav.dart
 │
 ├ widgets/
 │   ├ post_card.dart
 │   ├ post_shimmer.dart
 │   └ story_widget.dart
 │
 └ main.dart
```

This structure keeps the UI, state management, and data models cleanly separated.

---

## Dependencies Used

Main packages used in this project:

* **provider** → state management
* **cached_network_image** → efficient network image loading & caching
* **pinch_zoom_release_unzoom** → pinch-to-zoom image interaction

---

## Asset Strategy

To follow the assignment requirement:

* Images are loaded using **high-quality public URLs**.
* Images are **not bundled in pubspec.yaml**.
* Network images are cached using `cached_network_image` to improve performance and reduce repeated downloads.

---

## Performance Considerations

* Image caching using `cached_network_image`
* Shimmer placeholders during loading
* Lazy loading with pagination
* Optimized widget rebuilds using Provider

---

## Author

**Sanskar Gupta**
