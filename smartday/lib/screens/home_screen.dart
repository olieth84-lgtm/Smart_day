import 'package:flutter/material.dart';
import '../models/task.dart';
import 'details_screen.dart'; // Импортируем второй экран

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [
    Task(name: "Утренняя пробежка", time: "07:00", isDone: true),
    Task(name: "Планерка", time: "10:00", isDone: false),
    Task(name: "Изучение Flutter", time: "14:00", isPriority: true),
  ];

  final TextEditingController _taskController = TextEditingController();

  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }

  void _addNewTask(String taskName) {
    if (taskName.isNotEmpty) {
      setState(() {
        _tasks.add(Task(
          name: taskName, 
          time: "${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}"
        ));
      });
      _taskController.clear();
      Navigator.of(context).pop();
    }
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Новая задача"),
        content: TextField(
          controller: _taskController,
          decoration: const InputDecoration(hintText: "Например: Купить молоко"),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Отмена")),
          FilledButton(onPressed: () => _addNewTask(_taskController.text), child: const Text("Добавить")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) { 
    return Scaffold(
      appBar: AppBar(title: const Text("SmartDay: Задачи")),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return Card(
            child: ListTile(
              // --- ВОТ ТУТ РЕАЛИЗАЦИЯ ШАГА 2 (Кнопка перехода) ---
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsScreen(task: task),
                  ),
                );
              },
              // ----------------------------------------------------
              leading: Checkbox(
                value: task.isDone,
                onChanged: (val) => _toggleTask(index),
              ),
              title: Text(task.name),
              subtitle: Text(task.time),
              trailing: const Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}