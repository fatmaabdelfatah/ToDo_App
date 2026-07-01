# ToDo App - Flutter Cubit

A simple ToDo application built using Flutter and Cubit for state management.

## Features

* Add Task
* Delete Task
* Display Tasks
* Mark task as completed
* Edit existing task
* Show total number of tasks
* Clear all tasks
* Automatic UI updates using Cubit

## State Management

This project uses **Cubit** from flutter_bloc to manage application state.

The app contains:

* **TaskCubit** → Handles all business logic
* **TaskState** → Represents different states of the app

States used:

* `TaskInitial`
* `TaskUpdate`

## Project Structure

```bash
lib/
│
├── cubit/
│   ├── task_cubit.dart
│   └── task_state.dart
│
├── models/
│   └── todo.dart
│
├── screens/
│   └── home.dart
│
└── main.dart
```

## How It Works

* User adds a task using the floating action button.
* The task is stored in a local list inside Cubit.
* Cubit emits a new state whenever tasks are added, updated, or deleted.
* UI rebuilds automatically using BlocBuilder.

## Technologies Used

* Flutter
* Dart
* Cubit (flutter_bloc)




