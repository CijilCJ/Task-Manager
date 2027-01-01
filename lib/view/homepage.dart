import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  static List<String> task = [];
  final TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Text Task Manager")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text("Text Task"),
              content: TextField(),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      task.add(controller.text);
                      controller.clear();
                      print(task.length);
                    });
                    Navigator.pop(context);
                  },
                  child: Text("Save"),
                ),
              ],
            ),
          );
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: task.length,
          itemBuilder: (context, index) {
            ListTile(
              title: Text(task[index], style: TextStyle(color: Colors.amber)),
            );
          },
        ),
      ),
    );
  }
}
