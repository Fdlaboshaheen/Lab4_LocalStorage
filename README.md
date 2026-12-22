# Local Storage with Flutter – Lab 4

Smart Mobile App Development with AI · Kinneret Academic College

A Student Management app: add, edit, delete and sort students. They are saved in local storage with the `localstorage` package, so they survive a page refresh.

## Structure

| File | Purpose |
|------|---------|
| `lib/student_model.dart` | `Student` with `fromMap` / `toMap` |
| `lib/student_provider.dart` | `StudentProvider`: the list, its changes, and saving/loading as JSON |
| `lib/edit_student_screen.dart` | One screen for adding and editing |
| `lib/home_screen.dart` | The student list, swipe to delete, and the sort menu |
| `lib/main.dart` | Step 8: the app with local storage |
| `lib/step7_in_memory.dart` | Step 7: the same app without local storage |
| `test/widget_test.dart` | Widget tests for both versions and the three challenges |

## Challenges

1. **Delete a student:** swipe a row away (`Dismissible`).
2. **Bad age:** `int.tryParse` and a SnackBar instead of a crash.
3. **Sort order:** by order added, name or age, saved under its own key, `sortOrder`.

## Run

```bash
flutter pub get
flutter run -d chrome                                # with local storage
flutter run -d chrome -t lib/step7_in_memory.dart    # Step 7, in memory only
flutter test
```

`flutter run` may use a new port and a temporary Chrome profile each time, so test saving by refreshing the page, not by restarting the command.

## Differences from the lab code

- The provider's storage is optional, so Step 7 and Step 8 share the same code.
- Imports `package:material_ui/material_ui.dart`, because `package:flutter/material.dart` is deprecated in current Flutter.
- Run locally in Chrome instead of the Cloud IDE, so `hot_reload.sh` isn't needed.

## Screenshots

| Step 7: students added | Step 7: gone after a refresh |
|---|---|
| ![](screenshots/1_in_memory_students.png) | ![](screenshots/2_in_memory_after_refresh.png) |

| Step 8: students added | Step 8: still there after a refresh |
|---|---|
| ![](screenshots/3_local_storage_students.png) | ![](screenshots/4_local_storage_after_refresh.png) |

| Challenge 1: swipe to delete | Challenge 2: bad age |
|---|---|
| ![](screenshots/5_challenge1_swipe_delete.png) | ![](screenshots/6_challenge2_bad_age.png) |

| Challenge 3: sort menu | Challenge 3: sorted by name after a refresh |
|---|---|
| ![](screenshots/7_challenge3_sort_menu.png) | ![](screenshots/8_challenge3_sorted_after_refresh.png) |
