# 🖋️ Dakwat Mobile V2

[![Flutter](https://img.shields.io/badge/Flutter-3.13-blue?logo=flutter)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey)](#)

A **modular Flutter app** for browsing posts from the Dakwat website.  
This is a **V2 rewrite** of the original V1 app (single main.dart) into a clean, maintainable, modular project.

---

## 📱 Features
- Fetches posts via WordPress API
- Shimmer loading animations
- Display post image, title, excerpt/full text
- Full content reading
- Hubungi Kami (Contact page)
- Pull-to-refresh support
- Works on **Android & iOS**

---

## 📂 Project Structure
```text
lib/
├── main.dart            # Entry point
├── app.dart             # App-level configuration
├── pages/
│   ├── main_page.dart
│   ├── wp_page.dart
│   ├── contacts.dart
├── widgets/
│   ├── post_card.dart
│   ├── shimmer_list.dart
├── services/
│   ├── api_service.dart
└── utils/
    ├── html_utils.dart
```
## 🚀 Getting Started
Prerequisites

Flutter SDK >= 3.0

Android Studio or VS Code with Flutter extensions

Android/iOS emulator or physical device

## Installation

Clone the repository:
```bash
git clone https://github.com/wanusername/dakwat_mobile.git
cd dakwat_mobile
```
Install dependencies:
```bash
flutter pub get
```
Run the app:
```bash
flutter run
```
## 🛠 Dependencies
http – API requests
google_fonts – Custom fonts
webview_flutter – Web content display
shimmer – Loading animation
html_unescape – Decode HTML entities

## 🔧 Usage
Pull-to-refresh posts
Tap a post to see full content
Scroll to load more posts
Navigate using bottom navigation bar

##⚡ Notes
V2 is modular; easy to extend with new features
Keep pubspec.yaml updated when adding packages
Run flutter clean if build issues appear
Enable Developer Mode on Windows if building with plugins

## 📜 License
MIT License © 2025 blurenciel
