import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const GradebookApp());
}

class GradebookApp extends StatelessWidget {
  const GradebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Gradebook',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}