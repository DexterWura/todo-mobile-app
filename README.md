# Todo App - Flutter

A beautiful, feature-rich todo application built with Flutter, inspired by Apple's design language.

## Features

✨ **Core Features:**
- ✅ Create, edit, and delete tasks
- ✅ Mark tasks as completed with smooth animations
- ✅ Add images to tasks (from gallery or camera)
- ✅ Rich text descriptions
- ✅ Task categories (General, Work, Personal, Shopping, Health, Other)
- ✅ Priority levels (Low, Medium, High)
- ✅ Due dates with visual indicators
- ✅ Tags support
- ✅ Filter by category
- ✅ Sort by date, priority, or title
- ✅ Show/hide completed tasks
- ✅ Swipe to delete
- ✅ Beautiful Apple-inspired UI design
- ✅ Smooth animations and transitions
- ✅ Statistics dashboard

## Screenshots

The app features a clean, modern interface with:
- Card-based task layout
- Color-coded priority indicators
- Category badges
- Due date indicators
- Image previews
- Smooth animations

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS Simulator / Android Emulator or physical device

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd todo-mobile-app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Generate Hive adapters (if needed):
```bash
flutter pub run build_runner build
```

4. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── task.dart            # Task data model
│   └── task.g.dart          # Generated Hive adapter
├── providers/
│   └── task_provider.dart   # State management with Provider
├── screens/
│   ├── home_screen.dart     # Main screen with task list
│   └── task_edit_screen.dart # Create/Edit task screen
├── widgets/
│   ├── task_item.dart       # Task list item widget
│   └── filter_bottom_sheet.dart # Filter and sort UI
└── theme/
    └── app_theme.dart        # Apple-inspired theme
```

## Dependencies

- **provider**: State management
- **hive**: Local database storage
- **image_picker**: Image selection from gallery/camera
- **intl**: Date formatting
- **uuid**: Unique ID generation

## Usage

### Creating a Task

1. Tap the "+" button in the bottom right
2. Enter task title (required)
3. Add description (optional)
4. Add image from gallery or camera
5. Set category, priority, and due date
6. Tap "Save"

### Managing Tasks

- **Complete**: Tap the circle checkbox
- **Edit**: Tap on the task card
- **Delete**: Swipe left on a task or use the delete option in edit screen
- **Filter**: Tap the filter icon in the app bar
- **Sort**: Use the filter bottom sheet to change sort order

## Design Philosophy

The app follows Apple's Human Interface Guidelines:
- Clean, minimal design
- System colors and typography
- Smooth animations
- Intuitive gestures
- Clear visual hierarchy

## Future Enhancements

- [ ] Task reminders/notifications
- [ ] Task search functionality
- [ ] Dark mode support
- [ ] Task sharing
- [ ] Cloud sync
- [ ] Recurring tasks
- [ ] Subtasks
- [ ] Task templates

## License

This project is open source and available for personal and commercial use.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

