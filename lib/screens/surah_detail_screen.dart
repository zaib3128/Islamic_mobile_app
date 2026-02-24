import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quran/quran.dart' as quran;
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../services/storage_service.dart';

class SurahDetailScreen extends StatefulWidget {
  final int surahNumber;
  final int initialVerse;

  const SurahDetailScreen({
    super.key,
    required this.surahNumber,
    this.initialVerse = 1,
  });

  @override
  State<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  // Controller for the auto-jump logic
  final ItemScrollController _itemScrollController = ItemScrollController();

  @override
  void initState() {
    super.initState();

    // Automatically save this Surah as the last read when opened
    StorageService.saveLastRead(widget.surahNumber, widget.initialVerse);

    // After the first frame, jump to the saved verse if it's not the first one
    if (widget.initialVerse > 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _itemScrollController.jumpTo(index: widget.initialVerse - 1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          quran.getSurahName(widget.surahNumber),
          style: GoogleFonts.amiri(fontWeight: FontWeight.bold),
        ),
      ),
      body: ScrollablePositionedList.builder(
        itemCount: quran.getVerseCount(widget.surahNumber),
        itemScrollController: _itemScrollController,
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (context, index) {
          int verseNumber = index + 1;

          // GestureDetector is more robust than InkWell for long-presses inside scrollable lists
          return GestureDetector(
            behavior: HitTestBehavior.opaque, // Captures touches in the entire padding area
            onLongPress: () async {
              // 1. Save to Storage
              await StorageService.saveLastRead(widget.surahNumber, verseNumber);

              if (!mounted) return;

              // 2. Clear old snackbars and show new one
              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Verse $verseNumber marked as Last Read"),
                  backgroundColor: Theme.of(context).primaryColor,
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Verse Number Badge
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        "$verseNumber",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Arabic Text
                  Text(
                    quran.getVerse(widget.surahNumber, verseNumber, verseEndSymbol: true),
                    textAlign: TextAlign.right,
                    style: GoogleFonts.amiri(
                      fontSize: 28,
                      height: 2.2,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Translation Text
                  Text(
                    quran.getVerseTranslation(widget.surahNumber, verseNumber),
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 16),
                    child: Divider(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}