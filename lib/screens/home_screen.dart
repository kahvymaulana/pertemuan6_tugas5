import 'package:flutter/material.dart';
import '../data/wisata_data.dart';
import '../widgets/wisata_item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isGridView = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Katalog Wisata Indonesia"),
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              setState(() {
                isGridView = false;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.grid_view),
            onPressed: () {
              setState(() {
                isGridView = true;
              });
            },
          ),
        ],
      ),
      body: isGridView ? _buildGrid() : _buildList(),
    );
  }

  // === LIST VIEW SEDERHANA ===
  Widget _buildList() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: daftarWisata.length,
      itemBuilder: (context, index) {
        return WisataItemCard(
          wisata: daftarWisata[index],
          isListMode: true,
        );
      },
    );
  }

  // === GRID VIEW SEDERHANA ===
  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: daftarWisata.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return WisataItemCard(
          wisata: daftarWisata[index],
          isListMode: false,
        );
      },
    );
  }
}
