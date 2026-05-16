import 'package:flutter/material.dart';
import 'feedback_screen.dart';

// Точка входа в приложение
void main() {
  runApp(MyApp());
}

// Корневой виджет — StatelessWidget, сам по себе не меняется
// Просто настраивает MaterialApp и передаёт управление FeedbackScreen
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Убираем красный баннер DEBUG
      title: 'Обратная связь',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: FeedbackScreen(),
    );
  }
}
