import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/course_provider.dart';

const String _studentName = 'Gede Rio Virgiawan Saputra';
const String _studentId = '2415051015';

class ChangeNotifierDemo extends StatelessWidget {
  const ChangeNotifierDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final courseProvider = context.watch<CourseProvider>();

    return Card(
      margin: const EdgeInsets.only(top: 16, bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Eksperimen ChangeNotifier',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text('$_studentId - $_studentName'),
            const SizedBox(height: 12),
            Text(
              'Jumlah favorite: ${courseProvider.favorites.length}',
            ),
            const SizedBox(height: 8),
            Text(
              courseProvider.favorites.isEmpty
                  ? 'Belum ada favorite.'
                  : 'Favorite: ${courseProvider.favorites.join(', ')}',
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final id in [
                  'MOB01',
                  'MOB02',
                  'MOB03',
                ])
                  ElevatedButton(
                    onPressed: () {
                      context
                          .read<CourseProvider>()
                          .toggleFavorite(id);
                    },
                    child: Text(
                      courseProvider.favorites.contains(id)
                          ? 'Hapus $id'
                          : 'Pilih $id',
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

