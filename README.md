# Notes App

A simple notes app built with Flutter.

## Features

- Add a note with a title and content
- Edit an existing note by tapping it
- Delete a note, with an Undo option
- Search notes by title or content
- Notes are saved on the device and stay after closing the app
- Notes are shown with the most recently updated first

## Getting Started

```bash
flutter pub get
flutter run
```

## Project Structure

- `lib/model/note.dart` — the note model
- `lib/provider/notes_provider.dart` — state management and local storage
- `lib/screen/` — the app screens and widgets
