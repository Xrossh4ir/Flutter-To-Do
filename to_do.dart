import 'package:flutter/material.dart';
import 'package:to_do/dialog_box.dart';
import 'package:to_do/my_card.dart';
import 'package:to_do/my_variables.dart';
import 'package:to_do/shared_preferences_functions.dart';

class ToDo extends StatefulWidget {
  final int listCount;
  final List<dynamic> taskList;

  const ToDo({super.key, required this.listCount, required this.taskList});

  @override
  State<ToDo> createState() => _ToDoState();
}

class _ToDoState extends State<ToDo> {
  List<dynamic> tasks = [];

  @override
  void initState() {
    super.initState();
    saveTaskList(TaskList);
    loadTask();
  }

  Future<void> loadTask() async {
    final loaded = await loadTaskList();

    if (loaded.isEmpty) {
      await saveTaskList(TaskList);
      await saveListCount(listCount);
      setState(() {
        tasks = TaskList;
      });
    } else {
      setState(() {
        tasks = loaded;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 75,
        centerTitle: true,
        elevation: 12,
        title: Text(
          'To-Do List',
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: SizedBox(
        height: MediaQuery.of(context).size.height * 0.08,
        width: MediaQuery.of(context).size.height * 0.08,
        child: FittedBox(
          child: FloatingActionButton(
            onPressed: () async {
              await showDialog(
                context: context,
                builder: (context) {
                  return DialogBox();
                },
              );
              await loadTask();
            },
            child: Icon(Icons.add, size: 32),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 24),
        child: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.08,
                width: MediaQuery.of(context).size.width * 0.8,
                child: MyCard(
                  taskName: tasks[index][0],
                  isChecked: tasks[index][1],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
