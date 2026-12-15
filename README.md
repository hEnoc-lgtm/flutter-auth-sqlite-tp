# Flutter Auth SQLite — Mobile Development Lab

A mobile application built with **Flutter** and **Dart** implementing a complete user authentication flow (**Register**, **Login**, and **Home** screens) backed by an embedded local **SQLite** database.

## Features

- **User Registration (`RegisterPage`)**: Input validation (non-empty fields, password confirmation matching, and unique email enforcement in the database).
- **User Login (`LoginPage`)**: Credential verification against SQLite with instant visual feedback via `SnackBar`.
- **Home Dashboard (`HomePage`)**: Displays the authenticated user's profile and handles logout navigation.
- **Local Persistence (`DatabaseHelper`)**: Manages the `auth_app.db` database and `users` table using the `sqflite` package.
- **Custom UI (`WaveHeader`)**: Custom-shaped header drawn with quadratic Bezier curves (`CustomClipper<Path>`).

## Project Structure

```text
lib/
├── database/
│   └── db_helper.dart       # SQLite singleton and user CRUD operations
├── screens/
│   ├── register_page.dart   # Registration form screen
│   ├── login_page.dart      # Login form screen
│   └── home_page.dart       # Post-authentication home screen
├── widgets/
│   └── wave_header.dart     # Reusable wave-clipped header widget
└── main.dart                # App entry point and Material 3 theme
Tech Stack
Flutter (SDK 3.50+) & Dart

sqflite & path (local relational SQLite storage)

Material Design 3

Getting Started
Clone the repository:

Bash
git clone [https://github.com/](https://github.com/)<your-username>/<repo-name>.git
cd <repo-name>

Install dependencies:

Bash
flutter pub get
Run the application on an Android emulator or physical device:

Bash
flutter run