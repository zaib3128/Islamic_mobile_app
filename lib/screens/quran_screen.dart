import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart' as quran;
import '../services/storage_service.dart';
import 'surah_detail_screen.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<int> _filteredSurahs = List.generate(114, (i) => i + 1);

  void _filterSurahs(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredSurahs = List.generate(114, (i) => i + 1);
      } else {
        _filteredSurahs =
            List.generate(114, (i) => i + 1).where((number) {
              final name =
              quran.getSurahName(number).toLowerCase();
              final arabicName =
              quran.getSurahNameArabic(number);
              final input = query.toLowerCase();

              return name.contains(input) ||
                  arabicName.contains(input) ||
                  number.toString() == input;
            }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'The Holy Quran',
          style: GoogleFonts.amiri(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              onChanged: _filterSurahs,
              decoration: InputDecoration(
                hintText:
                "Search Surah name or number...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
        ),
      ),
      body: _filteredSurahs.isEmpty
          ? const Center(child: Text("No Surahs found"))
          : ListView.builder(
        itemCount: _filteredSurahs.length,
        itemBuilder: (context, index) {
          int surahNumber =
          _filteredSurahs[index];

          return Card(
            margin: const EdgeInsets.symmetric(
                horizontal: 15, vertical: 6),
            elevation: 2,
            shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:
                Theme.of(context)
                    .primaryColor
                    .withOpacity(0.1),
                child: Text(
                  '$surahNumber',
                  style: TextStyle(
                    color: Theme.of(context)
                        .primaryColor,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                quran.getSurahName(
                    surahNumber),
                style: const TextStyle(
                    fontWeight:
                    FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    "${quran.getPlaceOfRevelation(surahNumber)} • ${quran.getVerseCount(surahNumber)} Verses",
                    style: const TextStyle(
                        fontSize: 12),
                  ),
                  Text(
                    quran.getSurahNameArabic(
                        surahNumber),
                    style: GoogleFonts.amiri(
                      fontSize: 18,
                      color: Theme.of(context)
                          .primaryColor,
                    ),
                  ),
                ],
              ),
              trailing:
              FutureBuilder<bool>(
                future: StorageService
                    .isFavorite(
                    surahNumber),
                builder:
                    (context, snapshot) {
                  bool isFav =
                      snapshot.data ??
                          false;

                  return IconButton(
                    icon: Icon(
                      isFav
                          ? Icons.favorite
                          : Icons
                          .favorite_border,
                      color: isFav
                          ? Colors.red
                          : Colors.grey,
                    ),
                    onPressed:
                        () async {
                      await StorageService
                          .toggleFavorite(
                          surahNumber);
                      setState(() {});
                    },
                  );
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SurahDetailScreen(
                            surahNumber:
                            surahNumber),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}