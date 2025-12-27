import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:todo_app/sqlite_helper.dart';

class AddNewTaskPage extends StatefulWidget {
  const AddNewTaskPage({super.key});

  @override
  State<AddNewTaskPage> createState() => _AddNewTaskPageState();
}

class _AddNewTaskPageState extends State<AddNewTaskPage> {
  var taskName = "";
  var taskDesc = "";
  final taskNameController = TextEditingController();
  final taskDescController = TextEditingController();

  @override
  void dispose() {
    taskNameController.dispose();
    taskDescController.dispose();
    super.dispose();
  }

  clearText() {
    taskNameController.clear();
    taskDescController.clear();
  }

  displayMessage(message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.black87,
      textColor: Colors.white,
    );
    Navigator.pop(context);
  }

  Future<void> addNewTask(String taskName, String taskDesc) async {
    await SQLHelper.addNewTask(taskName, taskDesc);
    displayMessage("Task added successfully");
    clearText();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff10223d),
      appBar: AppBar(
        title: Text(
          'Add New Task',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff223d),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 5),
              Padding(
                padding: EdgeInsets.all(8),
                child: TextFormField(
                  maxLines: 10,
                  cursorColor: Colors.white,
                  autofocus: false,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Task Description',
                    labelStyle: TextStyle(fontSize: 15, color: Colors.white),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 1),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white, width: 1),
                    ),
                    errorStyle: TextStyle(color: Colors.red, fontSize: 15),
                  ),
                  controller: taskDescController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter task Description';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 5),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xff2b3c5a)),
                  onPressed: (){
                  setState(() {
                    taskName = taskNameController.text;
                    taskDesc = taskDescController.text;
                    addNewTask(taskName, taskDesc);
                    clearText();
                  });
                  }, child: Text('Add New Task'))
            ],
          ),
        ),
      ),
    );
  }
}
