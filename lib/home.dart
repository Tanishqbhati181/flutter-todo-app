import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'todo_provider.dart';
import 'todo.dart';
import 'todo_item.dart'; 

class Home extends StatelessWidget {
  Home({Key? key}) : super(key: key);

  final _todoController = TextEditingController();

  @override
  Widget build(BuildContext context) {   
    final todoProvider = context.watch<ToDoProvider>();

    return Scaffold(
     backgroundColor: const Color(0xFF121824),
      appBar: _buildAppBar(),
      body: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              children: [
                searchBox(context),
                Expanded(
                  child: ListView(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 30, bottom: 20),
                        child: const Text(
                          'All ToDos',
                          style: TextStyle(
                            fontSize: 28, 
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      for (ToDo todoo in todoProvider.foundToDo.reversed)
                        ToDoItem(todo: todoo),
                    ],
                  ),
                )
              ],
            ),
          ),
          
          Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20, right: 15, left: 20),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3), 
                          offset: const Offset(0.0, 4.0), 
                          blurRadius: 15.0
                        ),
                      ],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: TextField(
                      controller: _todoController,
                      style: const TextStyle(color: Colors.white), // Likhne wala text white
                      decoration: const InputDecoration(
                        hintText: 'Add a new todo item',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(bottom: 20, right: 20),
                  child: ElevatedButton(
                    onPressed: () {
                      if (_todoController.text.isNotEmpty) {
                        todoProvider.addToDoItem(_todoController.text);
                        _todoController.clear();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0EA5E9), 
                      minimumSize: const Size(60, 60),
                      elevation: 5,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text('+', style: TextStyle(fontSize: 32, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget searchBox(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        // Search box color matching the inputs
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        onChanged: (value) => context.read<ToDoProvider>().runFilter(value),
        style: const TextStyle(color: Colors.white),
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 14),
          prefixIcon: Icon(Icons.search, color: Colors.grey, size: 22),
          prefixIconConstraints: BoxConstraints(maxHeight: 40, minWidth: 35),
          border: InputBorder.none,
          hintText: 'Search your tasks...',
          hintStyle: TextStyle(color: Colors.grey),
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF121824), // Matching background
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Icon(Icons.menu, color: Colors.white, size: 28),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF0EA5E9), width: 1.5),
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage('assets/avatar.jpeg'),
            ),
          ),
        ],
      ),
    );
  }
}