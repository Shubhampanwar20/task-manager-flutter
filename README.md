# 🚀 Task Manager App (Flutter)

A modern **Task Manager Application** built using Flutter with advanced features like task dependency blocking, search & filter, and local data persistence.

---

## 📱 Features

* ✅ Create, edit, and delete tasks
* 🔒 Dependency-based task blocking
* 🔍 Search tasks instantly
* 🎯 Filter tasks (All / To-Do / Done)
* 💾 Local storage using SharedPreferences
* ✏️ Edit & update tasks
* 🗑️ Delete tasks

---

## 🧠 How It Works

* Task B can depend on Task A
* If Task A is NOT completed → Task B is **blocked**
* Once Task A is DONE → Task B becomes active

---

## 🛠️ Tech Stack

* Flutter (Dart)
* SharedPreferences
* Material UI

---

## 🚀 Getting Started

```bash
git clone https://github.com/Shubhampanwar20/task-manager-flutter.git
cd task-manager-flutter
flutter pub get
flutter run
```

---

## 📂 Project Structure

```
lib/
 ├── models/
 │    └── task.dart
 ├── screens/
 │    ├── home_screen.dart
 │    └── add_task_screen.dart
 └── main.dart
```

---

## 💡 Future Improvements

* 🔥 Firebase integration
* 🔐 Login system
* 🌙 Dark mode
* 🔔 Notifications

---

## 👨‍💻 Author

**Shubham Panwar**

---

⭐ Star this repo if you like it!
