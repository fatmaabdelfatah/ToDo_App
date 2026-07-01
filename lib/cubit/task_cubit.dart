import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../models/task.dart';

part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  List<Task>tasks=[];

  void addTask(String title){
    tasks.add(Task(title: title, checked: false));
    emit(TaskUpdate(List.from(tasks)));
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
    if (tasks.isEmpty) {
      emit(TaskInitial());
    } else {
      emit(TaskUpdate(List.from(tasks)));
    }
  }

  void updateTask(int index, bool value) {
    tasks[index].checked = value;
    emit(TaskUpdate(List.from(tasks)));
  }

  void clearTasks() {
    tasks.clear();
    emit(TaskInitial());
  }

  void editTask(int index, String newTitle) {
    tasks[index].title = newTitle;
    emit(TaskUpdate(List.from(tasks)));
  }
}
