import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:shared_preferences/shared_preferences.dart';
import '../services/storage_service.dart';
import 'surah_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Use a UniqueKey to force the FutureBuilder to rebuild
  // every time setState is called.
  Key _refreshKey = UniqueKey();

  void _refresh() {
    setState(() {
      _refreshKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Surahs"),
        centerTitle: true,
      ),
      body: FutureBuilder<SharedPreferences>(
        key: _refreshKey, // Key helps the builder realize it needs to restart
        future: SharedPreferences.getInstance(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          // Fetch the exact same key used in StorageService
          List<String> favs = snapshot.data!.getStringList('favorite_surahs') ?? [];

          if (favs.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 60, color: Colors.grey),
                  SizedBox(height: 16),
                  Text("No favorites yet", style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: favs.length,
            itemBuilder: (context, index) {
              int surahNumber = int.parse(favs[index]);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text('$surahNumber'),
                  ),
                  title: Text(quran.getSurahName(surahNumber)),
                  subtitle: Text(
                    quran.getSurahNameArabic(surahNumber),
                    style: const TextStyle(fontSize: 16, color: Colors.teal),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () async {
                      await StorageService.toggleFavorite(surahNumber);
                      _refresh(); // Instantly removes it from the list
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SurahDetailScreen(surahNumber: surahNumber),
                      ),
                    ).then((_) => _refresh()); // Refresh when returning from detail
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}