import 'package:flutter/material.dart';
import 'views/splash_screen_ui.dart';

void main() {
  runApp(const TaxiFareApp());
}

class TaxiFareApp extends StatelessWidget {
  const TaxiFareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Taxi Fare Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD32F2F),
          primary: const Color(0xFFD32F2F),
          surface: const Color(0xFFFFF5F5),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF5F5),
      ),
      home: const SplashScreenUi(),
    );
  }
}