import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'todo_provider.dart';
import 'todo.dart'; 

class ToDoItem extends StatelessWidget {
  final ToDo todo;

  const ToDoItem({Key? key, required this.todo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final todoProvider = context.read<ToDoProvider>();

    return Container(
      margin: const EdgeInsets.only(bottom: 15), 
      child: ListTile(
        onTap: () {
          todoProvider.handleToDoChange(todo); 
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15), 
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        tileColor: const Color(0xFF1E293B), 
        leading: Icon(
          todo.isDone ? Icons.check_box : Icons.radio_button_unchecked, 
          color: const Color(0xFF0EA5E9), 
        ),
        title: Text(
          todo.todoText ?? '',
          style: TextStyle(
            fontSize: 16,
            color: todo.isDone ? Colors.grey : Colors.white, 
            decoration: todo.isDone ? TextDecoration.lineThrough : null, 
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.all(0),
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            color: const Color(0xFFEF4444).withOpacity(0.2), // Soft red background
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            color: const Color(0xFFEF4444), 
            iconSize: 18,
            icon: const Icon(Icons.delete),
            onPressed: () {
              todoProvider.deleteToDoItem(todo.id!); 
            },
          ),
        ),
      ),
    );
  }
}