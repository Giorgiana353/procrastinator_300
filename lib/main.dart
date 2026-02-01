import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() => runApp(const ProcrastinatorApp());

class ProcrastinatorApp extends StatelessWidget {
  const ProcrastinatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    /// Punctul de intrare al aplicației
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.orange,
      ),
      home: const SplashScreen(),
    );
  }
}