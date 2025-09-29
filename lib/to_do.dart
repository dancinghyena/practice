import 'package:flutter_practice/main.dart';
import 'package:flutter_practice/to_do.dart';

class ToDo {
  late String title;
  late List<Task> tasks = [];

  bool get iscomplete {
    for (int i = 0; i < tasks.length; i++) {
      if (tasks[i].complete == false) return false;
    }
    return true;
  }

  ToDo({required this.title, required this.tasks});

  int get counter => tasks.length;
}

class Task {
  late final String name;
  late bool complete;

  Task(this.name, {this.complete = false});
}
