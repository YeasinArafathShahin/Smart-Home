import 'package:flutter/material.dart';

import 'screens/dashboard_screen.dart';

void main() {
  runApp(const SmartHomeApp());
}

class SmartHomeApp extends StatelessWidget {
  const SmartHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Home',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4AA7A8),
          brightness: Brightness.light,
        ),
        fontFamily: null,
      ),
      home: const DashboardScreen(),
    );
  }
}
