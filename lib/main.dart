import 'package:flutter/material.dart';
import 'screens/request_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Solicitudes Estudiantiles',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const RequestScreen(),
    );
  }
}