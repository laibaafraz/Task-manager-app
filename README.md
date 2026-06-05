# Task Manager App - Final Project

A Flutter task management app built as the Final Project covering state management, persistent storage, and UI enhancements.

---

## Features

- Add tasks using a dialog box
- Display all tasks in a ListView
- Mark tasks as complete or incomplete
- Delete tasks
- Summary card showing Total, Done and Pending task counts
- Data saved using SharedPreferences — tasks remain after app restart
- Custom AppBar with title and action button
- Floating Action Button for quick task adding
- Icons from the Flutter Icons library

---

## What I Learned

- How to build a complete task management app in Flutter
- How to use `AlertDialog` to take input from the user
- How to create a custom `AppBar` with action buttons
- How to use a data model class to structure app data
- How to save and load complex data using SharedPreferences
- How to use `FloatingActionButton` and icons for better UI

---

## How It Works

| Action | What Happens |
|--------|-------------|
| Tap + button or FAB | Dialog opens to add a new task |
| Tap circle icon | Task is marked complete or incomplete |
| Tap delete icon | Task is removed from the list |
| App Restart | All tasks are loaded back automatically |

---

## Project Structure

```
lib/
├── main.dart
├── homescreen.dart
└── task.dart
```

---

## Packages Used

| Package | Version | Purpose |
|---------|---------|---------|
| shared_preferences | ^2.2.2 | Save and load tasks locally |

---

## Concepts Used

- `StatefulWidget` and `setState` for state management
- `SharedPreferences` for persistent local storage
- `ListView.builder` for rendering task list
- `AlertDialog` for adding new tasks
- Custom `AppBar` with action button
- `FloatingActionButton` for quick task addition
- Data model class `Task` with `toJson` and `fromJson`
- Icons from `Icons` library for visual appeal

---

## How to Run

```bash
flutter pub get
flutter run
```
