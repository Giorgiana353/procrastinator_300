import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Importă pachetul nou
import '../models/excuse.dart';

class DetailsScreen extends StatefulWidget {
  final Excuse excuse;
  const DetailsScreen({super.key, required this.excuse});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  // Funcție pentru deschiderea link-ului
  Future<void> _launchUrl() async {
    final Uri url = Uri.parse(widget.excuse.url);
    if (!await launchUrl(url)) {
      throw Exception('Nu am putut deschide $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    /// Ecranul de detalii pentru o scuză specifică
    return Scaffold(
      appBar: AppBar(title: const Text("Plan de Evadare")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: widget.excuse.text,
              child: Image.asset(widget.excuse.imagePath, height: 350, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                widget.excuse.text,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            
            // BUTONUL INTERACTIV (Cel cu link-ul)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: _launchUrl,
                icon: const Icon(Icons.rocket_launch),
                label: Text(widget.excuse.actionText),
              ),
            ),
            
            const SizedBox(height: 10),
            
            // BUTONUL DE FAVORITE
            TextButton.icon(
              onPressed: () {
                setState(() {
                  widget.excuse.isFavorite = !widget.excuse.isFavorite;
                });
              },
              icon: Icon(
                widget.excuse.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
              label: Text(widget.excuse.isFavorite ? "E la favorite!" : "Pune la favorite"),
            ),
          ],
        ),
      ),
    );
  }
}