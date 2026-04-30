# Expense Tracker — Flutter App

A simple and clean mobile application built with Flutter that helps users track their daily expenses. Built as a course project for **SWE404 – Mobile Application Development** at Altinbaş University.

---

## Features

- View all expenses on a dashboard with a running total
- Add new expenses with a title and amount
- Data is saved permanently using a local SQLite database (survives app restarts)
- Input validation to prevent empty or invalid entries
- Clean and minimal Material Design UI

---

## Screenshots

| Dashboard | Add Expense |
|-----------|-------------|
| ![Dashboard](screenshots/dashboard.png) | ![Add Expense](screenshots/add_expense.png) |

---

## Tech Stack

| Technology | Purpose |
|------------|---------|
| Flutter (Dart) | UI framework |
| sqflite | Local SQLite database |
| path | Database file path resolution |

---

## Project Structure

```
lib/
├── main.dart                   # App entry point
├── models/
│   └── expense.dart            # Expense data model
├── screens/
│   ├── dashboard_screen.dart   # Home screen — shows total and expense list
│   └── add_expense_screen.dart # Form screen — add a new expense
└── services/
    └── database_helper.dart    # SQLite database logic (singleton)
```

---

## How It Works

1. On launch, the app loads all saved expenses from the local SQLite database
2. The dashboard shows the total amount and a list of all expenses
3. Tapping the **+** button opens the Add Expense screen
4. After entering a title and amount and tapping **Save**, the expense is written to the database and the dashboard refreshes automatically

---

## Getting Started

### Prerequisites
- Flutter SDK installed
- An Android emulator or physical device

### Run the app

```bash
git clone https://github.com/Omer-Suliman/expense-tracker-flutter.git
cd expense-tracker-flutter
flutter pub get
flutter run
```

---

## Course Info

- **Course:** SWE404 – Mobile Application Development  
- **University:** Altinbaş University  
- **Instructor:** Dr. Fatma Kuzey Edeş Huyal
