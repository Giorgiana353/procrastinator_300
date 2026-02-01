import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/collection_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      /// Meniu lateral pentru navigare între ecrane
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.orange),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.timer_off, color: Colors.white, size: 40),
                Text("Meniu Leneș", style: TextStyle(color: Colors.white, fontSize: 24)),
              ],
            ),
          ),
          ListTile(
            /// Navigare către ecranul principal
            leading: const Icon(Icons.home),
            title: const Text("Acasă (Joc)"),
            onTap: () {
              Navigator.pop(context); // Închide drawer-ul
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
            },
          ),
          ListTile(
            /// Navigare către ecranul colecției de scuze
            leading: const Icon(Icons.inventory),
            title: const Text("Colecție Scuze"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CollectionScreen()));
            },
          ),
        ],
      ),
    );
  }
}