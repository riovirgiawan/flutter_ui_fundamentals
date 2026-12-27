import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/course_provider.dart';

class FavoriteSummary extends StatelessWidget {
  const FavoriteSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteCount =
        context.watch<CourseProvider>().favorites.length;

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(Icons.favorite, color: Colors.red),
                const SizedBox(width: 8),
                Text(
                  'Jumlah course favorit: $favoriteCount',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: favoriteCount == 0
                  ? null
                  : () {
                      context
                          .read<CourseProvider>()
                          .clearFavorites();

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Semua favorite dihapus.'),
                        ),
                      );
                    },
              child: const Text('Hapus Semua'),
            ),
          ],
        ),
      ),
    );
  }
}

