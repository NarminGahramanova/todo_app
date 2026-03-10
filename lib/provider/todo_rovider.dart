import 'package:flutter/material.dart';
import 'package:todo_app/models/todo_model.dart';
import '../models/todo_model.dart';

class ToDOtProvider extends ChangeNotifier {
  List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  void addTodo(String title) {
    final newTodo = Todo(id: DateTime.now().toString(), title: title);
    _todos.add(newTodo);
    notifyListeners();
  }

  void deletedTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }

  void toggleTodo(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    _todos[index] = _todos[index].copyWith(isCompleted: !_todos[index].isCompleted,);
    notifyListeners();
  }
}
