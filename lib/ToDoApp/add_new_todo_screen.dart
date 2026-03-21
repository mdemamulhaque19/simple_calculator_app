import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'list_of_todo.dart';

class AddNewTodoScreen extends StatefulWidget {
  const AddNewTodoScreen({super.key});

  @override
  State<AddNewTodoScreen> createState() => _AddNewTodoScreenState();
}

class _AddNewTodoScreenState extends State<AddNewTodoScreen> {
  final TextEditingController  _titleTEController = TextEditingController();
  final TextEditingController  _descriptionTEController = TextEditingController();
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Todo"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleTEController,
                decoration: InputDecoration(
                  hintText: "Title",
                ),
                validator: (String? value){
                  if (value?.trim().isEmpty ?? true){
                    return "Title is required";
                  }
                    return null;

                }

              ),
              TextFormField(
                controller: _descriptionTEController,
                decoration: InputDecoration(
                  hintText: "Description",
                ),
                  validator: (String? value){
                    if (value?.trim().isEmpty ?? true){
                      return "Description is required";
                    }
                      return null;

                  }

              ),
              SizedBox(height: 10,),
              ElevatedButton(
                  onPressed: (){
                    if(_formkey.currentState!.validate() == false){
                      return;
                    }
                    Todo todo = Todo(
                      title: _titleTEController.text.trim(),
                      description: _descriptionTEController.text.trim(),
                      status: 'Pending',
                      createdDate: DateTime.now(),
                    );
                    Navigator.pop(context, todo);
                  }, child: Text('Save')
              )

            ]
          ),
        ),
      )
    );
  }
}
