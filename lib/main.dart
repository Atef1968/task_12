import 'package:flutter/material.dart';
import 'package:task_11/screens/home_screen.dart';

void main() {
  runApp(const Task11());
}

class Task11 extends StatelessWidget {
  const Task11({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }
}
