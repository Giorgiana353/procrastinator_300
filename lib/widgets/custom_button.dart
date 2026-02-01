import 'package:flutter/material.dart';

class FunnyButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const FunnyButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    /// Buton personalizat cu stil amuzant
    return ElevatedButton(
      /// Stilizare specifică pentru buton
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orangeAccent,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      ),
      onPressed: onPressed,
      child: Text(text, style: const TextStyle(fontSize: 18, color: Colors.white)),
    );
  }
}