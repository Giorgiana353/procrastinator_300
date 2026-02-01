import 'package:flutter/material.dart';
import '../data/mock_data.dart'; // Importă fișierul unde e lista
import '../widgets/app_drawer.dart';
import 'details_screen.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    /// Ecran cu tab-uri pentru scuze deblocate și favorite
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Colecția Mea"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Deblocate", icon: Icon(Icons.lock_open)),
              Tab(text: "Favorite", icon: Icon(Icons.favorite)),
            ],
          ),
        ),
        drawer: const AppDrawer(),
        body: TabBarView(
          children: [
            // FOLOSIM unlockedExcuses AICI
            _buildExcuseList(unlockedExcuses), 
            // FILTRĂM favoritele din cele deblocate
            _buildExcuseList(unlockedExcuses.where((e) => e.isFavorite).toList()),
          ],
        ),
      ),
    );
  }

  Widget _buildExcuseList(List<dynamic> list) {
    /// Construiește o listă de scuze pe baza listei furnizate
    if (list.isEmpty) {
      return const Center(
        child: Text("Încă nu ai deblocat nicio scuză.\nJoacă-te cu butonul din Home!", 
        textAlign: TextAlign.center)
      );
    }
    /// Construiește lista de scuze
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final item = list[index];
        /// Construiește fiecare element din listă
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          child: ListTile(
            leading: Hero(tag: item.text, child: Image.asset(item.imagePath, width: 50)),
            title: Text(item.text),
            onTap: () => Navigator.push(context, MaterialPageRoute(
              builder: (context) => DetailsScreen(excuse: item)
            )),
          ),
        );
      },
    );
  }
}