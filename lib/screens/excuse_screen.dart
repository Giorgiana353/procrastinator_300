import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import 'details_screen.dart';
import '../widgets/app_drawer.dart'; // Adaugă importul pentru meniu

class ExcuseScreen extends StatelessWidget {
  const ExcuseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    /// Ecran care afișează scuzele deblocate
    return Scaffold(
      appBar: AppBar(title: const Text("Scuze Deblocate")),
      drawer: const AppDrawer(), // Adaugă meniul și aici pentru navigare ușoară
      body: unlockedExcuses.isEmpty 
        ? const Center(
            child: Text(
              "Nu ai deblocat nicio scuză încă!\nDu-te la Home și prinde butonul.",
              textAlign: TextAlign.center,
            ),
          )
        : ListView.builder(
            // CORECTARE: Am schimbat globalExcuses în unlockedExcuses
            itemCount: unlockedExcuses.length, 
            itemBuilder: (context, index) {
              // CORECTARE: Am schimbat globalExcuses în unlockedExcuses
              final item = unlockedExcuses[index]; 
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: Hero(
                    tag: item.text, 
                    child: Image.asset(item.imagePath, width: 50, fit: BoxFit.cover),
                  ),
                  title: Text(item.text),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(excuse: item),
                    ),
                  ),
                ),
              );
            },
          ),
    );
  }
}