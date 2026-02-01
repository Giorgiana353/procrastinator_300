import 'dart:math';
import 'package:flutter/material.dart';
import '../common/constants.dart';
import '../data/mock_data.dart';
import 'details_screen.dart';
import 'collection_screen.dart'; // Presupunând că l-ai creat conform ideii anterioare

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Folosim double? pentru a detecta starea inițială (centrat)
  double? _top;
  double? _left;
  int _tries = 0;
  String _btnText = "Începe munca";

  void _handleTap() {
    final size = MediaQuery.of(context).size;

    setState(() {
      _tries++;

      if (_tries == 1) {
        _btnText = "Hopa! Am fugit!";
      } else if (_tries == 2) {
        _btnText = "Nici de data asta!";
      } else if (_tries >= 3) {
        _btnText = "Gata, am cedat...";
        _deblockAndNavigate();
        return; // Ieșim ca să nu mai genereze o poziție nouă
      }

      // Generăm coordonate noi random
      // Scădem 150 (lățimea aproximativă a butonului) ca să nu iasă din ecran
      _top = Random().nextDouble() * (size.height - 200) + 100;
      _left = Random().nextDouble() * (size.width - 150) + 50;
    });
  }

  void _deblockAndNavigate() {
    // Alegem o scuză random din cele posibile
    final randomExcuse = allPossibleExcuses[Random().nextInt(allPossibleExcuses.length)];
    
    // O adăugăm în lista de deblocate dacă nu e deja acolo
    if (!unlockedExcuses.contains(randomExcuse)) {
      unlockedExcuses.add(randomExcuse);
    }

    // Navigăm către detalii după o mică pauză ca să vadă utilizatorul textul de succes
    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailsScreen(excuse: randomExcuse),
        ),
      );

      // Resetăm butonul la centru pentru când se întoarce utilizatorul
      setState(() {
        _tries = 0;
        _btnText = "Iar vrei să muncești?";
        _top = null;
        _left = null;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // Dacă _top sau _left sunt null, folosim Center, altfel AnimatedPositioned
    bool isCentered = (_top == null || _left == null);

    return Scaffold(
      // Adăugăm un Drawer pentru navigare între ecrane (personalizare)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.orangeAccent),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.timer_off, size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text("Meniu Leneș", style: TextStyle(color: Colors.white, fontSize: 20)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Acasă"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.inventory_2),
              title: const Text("Colecția Mea"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const CollectionScreen()));
              },
            ),
          ],
        ),
      ),
      // Folosim un Builder pentru a deschide Drawer-ul dintr-un buton custom dacă nu avem AppBar
      body: Builder(builder: (context) {
        return Stack(
          children: [
            // Fundalul
            Positioned.fill(
              child: Image.asset(
                "assets/images/background.jpg",
                fit: BoxFit.cover,
              ),
            ),
            // Overlay întunecat
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.5)),
            ),

            // Buton pentru Meniu (Drawer)
            Positioned(
              top: 40,
              left: 20,
              child: IconButton(
                icon: const Icon(Icons.menu, color: Colors.white, size: 30),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),

            // Textul central
            const Center(
              child: Padding(
                padding: EdgeInsets.only(bottom: 250),
                child: Text(
                  AppTexts.homeWelcome,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    shadows: [Shadow(blurRadius: 10, color: Colors.black)],
                  ),
                ),
              ),
            ),

            // Butonul Interactiv
            isCentered
                ? Center(child: _buildFunnyButton())
                : AnimatedPositioned(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutBack,
                    top: _top,
                    left: _left,
                    child: _buildFunnyButton(),
                  ),
          ],
        );
      }),
    );
  }

  // Widget propriu extras pentru buton (Clasă privată internă)
  Widget _buildFunnyButton() {
    return GestureDetector(
      onTap: _handleTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.orangeAccent,
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))
          ],
        ),
        child: Text(
          _btnText,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}