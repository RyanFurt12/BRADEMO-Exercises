import 'package:flutter/material.dart';
import 'package:flutter_app/pages/bottom_app_bar.dart';
import 'package:flutter_app/pages/form_screen.dart';
import 'package:flutter_app/pages/task_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercicios da aula 05',
      theme: ThemeData(primarySwatch: Colors.lightBlue),
      //home: FormScreen(),
      home: const BottomAppBarDemo(),
      //home: TaskApp(),
    );
  }
}

