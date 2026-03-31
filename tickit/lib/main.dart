import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const TickItApp());
}

class TickItApp extends StatelessWidget {
  const TickItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TickIt',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF141414),
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF4ADE80),
          surface: Color(0xFF1E1E1E),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}