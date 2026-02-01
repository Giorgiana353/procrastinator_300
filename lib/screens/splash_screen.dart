import 'package:flutter/material.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    /// Inițializează ecranul de splash și navighează la ecranul principal după 2 secunde
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    /// Ecran de splash simplu cu titlul aplicației
    return const Scaffold(
      backgroundColor: Colors.orange,
      body: Center(
        child: Text("PROCRASTINATOR\n3000", 
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
      ),
    );
  }
}