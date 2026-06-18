import 'package:flutter/material.dart';
import 'todo.dart';

class ToDoProvider extends ChangeNotifier {
  final List<ToDo> _todosList = ToDo.todoList();
  List<ToDo> _foundToDo = [];

  ToDoProvider() {
    _foundToDo = _todosList;
  }

  List<ToDo> get foundToDo => _foundToDo;

  void handleToDoChange(ToDo todo) {
    todo.isDone = !todo.isDone;
    notifyListeners();
  }

  void deleteToDoItem(String id) {
    _todosList.removeWhere((item) => item.id == id);
    _foundToDo = List.from(_todosList);
    notifyListeners();
  }

  void addToDoItem(String toDo) {
    if (toDo.trim().isNotEmpty) {
      _todosList.add(ToDo(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        todoText: toDo,
      ));
      _foundToDo = List.from(_todosList);
      notifyListeners();
    }
  }

  void runFilter(String enteredKeyword) {
    List<ToDo> results = [];
    if (enteredKeyword.isEmpty) {
      results = _todosList;
    } else {
      results = _todosList
          .where((item) => item.todoText!
              .toLowerCase()
              .contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    _foundToDo = results;
    notifyListeners();
  }
}