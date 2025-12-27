import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:todo_app/add_new_task.dart';
import 'package:todo_app/sqlite_helper.dart';
import 'package:todo_app/update_task_page.dart';

class TaskListPage extends StatefulWidget {
  const TaskListPage({super.key});

  @override
  State<TaskListPage> createState() => _TaskListPageState();
}

class _TaskListPageState extends State<TaskListPage> {
  List<Map<String, dynamic>> allTasks = [];
  bool isLoading = true;

  void _refreshTasks() async {
    final data = await SQLHelper.getAllTasks();
    setState(() {
      allTasks = data;
      isLoading = false;
    });
    setState(() {
      if (allTasks.isEmpty) isLoading = true;
    });
  }

  @override
  void initState() {
    _refreshTasks();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    setState(() {
      _refreshTasks();
    });
    return Scaffold(
      backgroundColor: Color(0xff10223d),
      appBar: AppBar(
        title: Text('To Do Application', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Color(0xff10223d),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xff2b3c5a),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddNewTaskPage()),
          );
        },
        child: Icon(Icons.add),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: allTasks.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UpdateDeleteTask(
                          originalTaskName: allTasks[index]['taskName'],
                          originalTaskDesc: allTasks[index]['taskDesc'],
                          id: allTasks[index]['id'],
                        ),
                      ),
                    );
                  },
                  child: DataCard(
                    taskName: allTasks[index]['taskName'],
                    taskDesc: allTasks[index]['taskDesc'],
                    id: allTasks[index]['id'],
                  ),
                );
              },
            ),
    );
  }
}

class DataCard extends StatefulWidget {
  final String taskName;
  final String taskDesc;
  final int id;

  const DataCard({
    super.key,
    required this.taskName,
    required this.taskDesc,
    required this.id,
  });

  @override
  State<DataCard> createState() => _DataCardState();
}

class _DataCardState extends State<DataCard> {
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

  Future<void> deleteTask(int id) async {
    await SQLHelper.deleteTask(id);
    displayMessage("Task deleted successfully");
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(5.0),
      child: Card(
        elevation: 0,
        color: Color(0xff2b3c5a),
        child: Slidable(
          endActionPane:  ActionPane(
            motion: StretchMotion(),
            children: [
              SlidableAction(
                label: 'Delete',
                backgroundColor: Colors.red,
                icon: Icons.delete,
                onPressed: (context) {
                  deleteTask(widget.id);
                },
              ),
            ],
          ),

          child: Container(
            margin: EdgeInsets.all(5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    widget.taskName,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ),
                SizedBox(height: 6),
                Padding(
                  padding: EdgeInsets.fromLTRB(8, 0, 8, 8),
                  child: Text(
                    widget.taskDesc,
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
