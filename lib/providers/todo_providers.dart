import 'package:flutter/material.dart';
import '../models/todo.dart';

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];
  int _nextId = 1;

  List<Todo> get todos => List.unmodifiable(_todos);

  void addTodo(String title, {String? description}) {
    final todo = Todo(id: _nextId++, title: title, description: description);
    _todos.add(todo);
    notifyListeners();
  }

  void updateTodo(int id, String title, {String? description}) {
    final i = _todos.indexWhere((t) => t.id == id);
    if (i == -1) return;
    _todos[i].title = title;
    _todos[i].description = description;
    notifyListeners();
  }

  void removeTodo(int id) {
    _todos.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void toggleDone(int id) {
    final i = _todos.indexWhere((t) => t.id == id);
    if (i == -1) return;
    _todos[i].done = !_todos[i].done;
    notifyListeners();
  }

  List<Todo> get completed => _todos.where((t) => t.done).toList();
}
