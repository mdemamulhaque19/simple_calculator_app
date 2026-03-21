import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'add_new_todo_screen.dart';
import 'list_of_todo.dart';

class ToDoApp extends StatefulWidget {
  const ToDoApp({super.key});

  @override
  State<ToDoApp> createState() => _ToDoAppState();
}

class _ToDoAppState extends State<ToDoApp> {
  List<Todo> todoList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("ToDo List"),
      ),
      body: ListView.builder(
          itemCount: todoList.length,
      itemBuilder: (context, index){
            final todo = todoList[index];
          return ListTile(
            onLongPress: (){
              setState(() {
                todoList.removeAt(index);
              });
            },
            title: Text(todo.title),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(todo.description),
                Text(todo.createdDate.toString()),
              ]
            ),
            trailing: Text(todo.status),
          );
      }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          Todo? todo = await Navigator.push(
              context, MaterialPageRoute(builder: (context)=> AddNewTodoScreen()
            )
          );
          if(todo != null){
            todoList.add(todo);
            setState(() {});
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

