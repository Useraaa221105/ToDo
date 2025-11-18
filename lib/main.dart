import 'package:flutter/material.dart';
import 'screens/index.dart'; // Главный экран созадачками

void main() {
  // Запускаем приложение Flutter
  runApp(const ToDoApp());
}

// Основной виджет приложения (корневой)
class ToDoApp extends StatelessWidget {
  const ToDoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo', // Название приложения (шапка)
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, // Современный стиль Material Design 3
      ),
      home: const IndexScreen(), // Первый экран, где отображаются задачи
    );
  }
}
