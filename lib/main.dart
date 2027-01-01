import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:task_manager/view/homepage.dart';

void main() {
  runApp(TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Task Manager",
      theme: ThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: Colors.tealAccent,
          onPrimary: Colors.white,
          secondary: Colors.orange,
          onSecondary: Colors.teal,
          error: Colors.red,
          onError: Colors.red,
          surface: Colors.grey,
          onSurface: Colors.yellow,
        ),
      ),
      home: Homepage(),
    );
  }
}
