import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:quran/quran.dart' as quran;

import '../providers/prayer_provider.dart';
import '../services/storage_service.dart';
import 'quran_screen.dart';
import 'surah_detail_screen.dart';
import 'duas_screen.dart';
import 'prayer_times_screen.dart';
import 'tasbeeh_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // This function forces the UI to refresh when returning from other screens
  void _refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final prayerProvider = context.watch<PrayerProvider>();
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 150.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text("Islamic App",
                  style: GoogleFonts.amiri(fontWeight: FontWeight.bold, color: Colors.white)),
              background: Container(color: primaryColor),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // The bookmark banner that updates dynamically
                  _buildLastReadBanner(),
                  const SizedBox(height: 16),
                  _buildPrayerCard(prayerProvider, context),
                  const SizedBox(height: 24),
                  const Text("Quick Tools",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildQuickGrid(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLastReadBanner() {
    return FutureBuilder<Map<String, int>?>(
      // UniqueKey forces the FutureBuilder to re-run its 'future' on every build
      key: UniqueKey(),
      future: StorageService.getLastRead(),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null) {
          final int surah = snapshot.data!['surah']!;
          final int verse = snapshot.data!['verse']!;

          return Card(
            color: Theme.of(context).primaryColor,
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              leading: const Icon(Icons.bookmark, color: Colors.white, size: 30),
              title: const Text("Continue Reading",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text(
                "Surah ${quran.getSurahName(surah)}: Verse $verse",
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SurahDetailScreen(
                      surahNumber: surah,
                      initialVerse: verse,
                    ),
                  ),
                ).then((_) => _refresh()); // Refresh when coming back
              },
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildPrayerCard(PrayerProvider provider, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(provider.prayerTimes?.date ?? "Loading..."),
            const SizedBox(height: 10),
            const Text("Fajr", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(provider.prayerTimes?.fajr ?? "--:--",
                style: TextStyle(fontSize: 48, color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 15,
      crossAxisSpacing: 15,
      children: [
        _toolItem(Icons.menu_book, "Read Quran", Colors.orange, const QuranScreen()),
        _toolItem(Icons.favorite, "Daily Duas", Colors.red, const DuasScreen()),
        _toolItem(Icons.timer, "Prayer Times", Colors.blue, const PrayerTimesScreen()),
        _toolItem(Icons.touch_app, "Tasbeeh", Colors.teal, const TasbeehScreen()),
      ],
    );
  }

  Widget _toolItem(IconData icon, String title, Color color, Widget nextScreen) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => nextScreen)
        ).then((_) => _refresh()); // Refresh when coming back
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}