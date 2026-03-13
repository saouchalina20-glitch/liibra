import 'package:flutter/material.dart';
import 'auth/Splash_Screen.dart';
import 'auth/login_page.dart';
import 'auth/role_choose_page.dart';
import 'splash_screen.dart'; // استدعاء ملف SplashScreen.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Libra 2.1',
      theme: ThemeData(
        primaryColor: const Color(0xFF4A342A), // Espresso
        scaffoldBackgroundColor: const Color(0xFFF5F1EA), // Linen
        fontFamily: 'Cairo',
      ),
      home: const SplashScreen(), // استخدمي اسم الكلاس الصحيح وبـ const
    );
  }
}
