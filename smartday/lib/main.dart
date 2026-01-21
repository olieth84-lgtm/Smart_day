import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // Подключаем экран, который мы создали

void main() {
  runApp(const SmartdayApp());
}

class SmartdayApp extends StatelessWidget {
  const SmartdayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smartday',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const HomeScreen(), // <-- Вот здесь мы переходим в файл home_screen.dart
    );
  }
}