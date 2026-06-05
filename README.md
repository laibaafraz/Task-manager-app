Task Manager App - Final Project
A Flutter task management app built for the Final Project covering state management, persistent storage, and UI enhancements.

Features

Add tasks using a dialog box (AppBar button or FAB)
Display all tasks in a ListView
Mark tasks as complete / incomplete
Delete tasks
Summary card showing Total, Done and Pending counts
Data saved using SharedPreferences (persists on restart)
Custom AppBar with title and action button
Icons from the Flutter Icons library


Project Structure
lib/
├── main.dart                  # App entry point
├── models/
│   └── task.dart              # Task data model
└── screens/
    └── home_screen.dart       # Main screen with all functionality

Packages Used
PackageVersionPurposeshared_preferences^2.2.2Save and retrieve tasks locally

How to Run
bashflutter pub get
flutter run

Concepts Covered

setState for UI state management
SharedPreferences for persistent local storage
ListView.builder for rendering task list
AlertDialog for adding tasks
Custom AppBar with action button
FloatingActionButton for quick task addition
Icons from Icons library
