import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DuasScreen extends StatelessWidget {
  const DuasScreen({super.key});

  final List<Map<String, String>> dailyDuas = const [
    {
      "title": "Before Sleeping",
      "arabic": "بِاسْمِكَ رَبِّي وَضَعْتُ جَنْبِي وَبِكَ أَرْفَعُهُ",
      "translation": "In Your name my Lord, I lie down and in Your name I rise."
    },
    {
      "title": "After Waking Up",
      "arabic": "الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ",
      "translation": "Praise be to Allah who gave us life after death and to Him is the return."
    },
    {
      "title": "Entering Mosque",
      "arabic": "اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ",
      "translation": "O Allah, open the gates of Your mercy for me."
    },
    {
      "title": "Leaving Mosque",
      "arabic": "اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ",
      "translation": "O Allah, I ask You from Your favor."
    },
    {
      "title": "For Parents",
      "arabic": "رَّبِّ ارْحَمْهُمَا كَمَا رَبَّيَانِي صَغِيرًا",
      "translation": "My Lord, have mercy upon them as they brought me up when I was small."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Daily Duas', style: GoogleFonts.amiri(fontSize: 26)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: dailyDuas.length,
        itemBuilder: (context, index) {
          final dua = dailyDuas[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ExpansionTile(
              leading: Icon(Icons.wb_sunny_outlined, color: Colors.orange.shade700),
              title: Text(
                dua['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        dua['arabic']!,
                        textAlign: TextAlign.right,
                        style: GoogleFonts.amiri(
                          fontSize: 24,
                          height: 1.8,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        dua['translation']!,
                        textAlign: TextAlign.left,
                        style: const TextStyle(
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}