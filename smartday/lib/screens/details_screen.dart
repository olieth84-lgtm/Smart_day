import 'package:flutter/material.dart';
import '../models/task.dart'; // Мы скоро создадим и этот файл, не пугайся красного

class DetailsScreen extends StatelessWidget {
  final Task task;

  const DetailsScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали задачи'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Icon(
                    task.isDone ? Icons.check_circle : Icons.circle_outlined,
                    size: 40,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      task.name,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Text("Время:", style: Theme.of(context).textTheme.labelLarge),
            Text(task.time, style: Theme.of(context).textTheme.headlineMedium),
            
            const Spacer(),
            // Кнопка НАЗАД (требование Шага 3)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Возврат назад
                },
                child: const Text("Вернуться назад"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}