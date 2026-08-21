import 'package:flutter/material.dart';
import 'pages/welcome_page.dart';

void main() {
  runApp(const BmiApp());
}

// الـWidget الرئيسية للتطبيق.
class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F7FF),
      ),

      // أول صفحة تظهر.
      home: const WelcomePage(),
    );
  }
}