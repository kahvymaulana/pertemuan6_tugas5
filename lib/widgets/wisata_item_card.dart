import 'package:flutter/material.dart';
import '../models/wisata.dart';
import '../screens/detail_screen.dart';

class WisataItemCard extends StatelessWidget {
  final Wisata wisata;
  final bool isListMode;

  const WisataItemCard({
    super.key,
    required this.wisata,
    this.isListMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(wisata: wisata),
          ),
        );
      },
      child: Card(
        elevation: 3,
        margin: const EdgeInsets.all(5),
        child: isListMode ? _buildListItem() : _buildGridItem(),
      ),
    );
  }

  // ================= LIST ITEM ===================
  Widget _buildListItem() {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // untuk Gambar bang
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              wisata.imageUrl,
              height: isListMode ? 120 : 160,
              width: isListMode ? 120 : double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: isListMode ? 120 : 160,
                  width: isListMode ? 120 : double.infinity,
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.broken_image,
                    size: 40,
                    color: Colors.grey,
                  ),
                );
              },
            ),
          ),


          const SizedBox(width: 12),

          // Teks
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  wisata.nama,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        wisata.lokasi,
                        style: const TextStyle(fontSize: 13),
                        overflow: TextOverflow.ellipsis,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= GRID ITEM ===================
  Widget _buildGridItem() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            child: Image.network(
              wisata.imageUrl,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                wisata.nama,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 14),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      wisata.lokasi,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12),
                    ),
                  )
                ],
              ),
            ],
          ),
        )
      ],
    );
  }
}
