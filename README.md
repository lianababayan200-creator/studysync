# StudySync — Flutter UI prototype

A frontend-only Flutter implementation of the StudySync reference screens. It uses mock data and local in-memory state; there is no backend or authentication service.

## Included screens
1. Welcome / onboarding
2. Login
3. Home dashboard
4. Subjects list
5. Assignments list with All / Completed / Not completed filters
6. Calendar with selectable dates and event list
7. New assignment form (adds an item to local state)
8. Academic progress
9. Subject details
10. Event details
11. Profile / settings
12. Weekly success summary

## Run in VS Code
1. Install Flutter SDK and the Flutter + Dart extensions in VS Code.
2. Extract this ZIP.
3. Open the `studysync` folder in VS Code (the folder containing `pubspec.yaml`).
4. In the terminal run:
   ```bash
   flutter doctor
   flutter pub get
   flutter run
   ```
5. Choose an Android emulator, iOS simulator (macOS only), or Chrome device from the VS Code device selector.

## Notes
- Login is a demo entry point: any tap on Log In continues into the app.
- Data is sample data and resets when the app restarts.
- The UI is responsive and uses Material 3 widgets.
- To generate native platform folders if needed, run `flutter create .` from this folder after extracting.

## Latest UI update
- Refined the bottom navigation to a compact five-item bar closer to the supplied reference.
- Profile menu actions now open working detail screens/dialogs.
- Notifications switch changes state, Theme opens System/Light/Dark choices, and Log Out asks for confirmation and returns to the welcome screen.
- The app remains a frontend demo: profile edits and theme selection are local UI behavior, not persisted to a server.
