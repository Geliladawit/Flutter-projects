import 'package:flutter/material.dart';

class Task{
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});
}

void main(){
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget{
  const TodoApp({super.key});

  @override
  Widget build(BuildContext comtext){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme : ThemeData(primaryColor: Colors.blue),
      home :const TodoScreen(),
    );
  }
}

class TodoScreen extends StatefulWidget{
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen>{
  final List<Task> _tasks = [
    Task(title:"Buy groceries"),
    Task(title:"Walk the dog"),
    Task(title:"Study Flutter"),
  ];

  final TextEditingController _controller = TextEditingController();

  void _addTask(){
    if (_controller.text.isNotEmpty){
      setState((){
        _tasks.add(Task(title: _controller.text));
        _controller.clear();
      });
      Navigator.pop(context);
    }
  }

  void _toggleTask(int index){
    setState((){
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: const Text("Quick Tasks")),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index){
          return ListTile(
            title: Text(
              _tasks[index].title,
              style: TextStyle(
                decoration: _tasks[index].isDone ? TextDecoration.lineThrough : null,
              ),
            ),
            leading: Checkbox(
              value: _tasks[index].isDone,
              onChanged: (value) => _toggleTask(index),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: (){
                setState(() {
                  _tasks.removeAt(index);
                });
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
        ),
    );
  }
  void _showAddDialog(){
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Task"),
        content: TextField(controller: _controller, autofocus:true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(onPressed: _addTask, child: const Text("Add")),
        ],
      ),
      );
  }
}