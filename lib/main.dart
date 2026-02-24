import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Core and Theme
import 'package:islamic_app/core/app_theme.dart';

// Providers
import 'package:islamic_app/providers/prayer_provider.dart';
import 'package:islamic_app/providers/tasbeeh_provider.dart';

// Screens
import 'package:islamic_app/screens/home_screen.dart';
import 'package:islamic_app/screens/quran_screen.dart';
import 'package:islamic_app/screens/favorites_screen.dart'; // 👈 NEW
import 'package:islamic_app/screens/prayer_times_screen.dart';
import 'package:islamic_app/screens/tasbeeh_screen.dart';
import 'package:islamic_app/screens/duas_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PrayerProvider()),
        ChangeNotifierProvider(create: (_) => TasbeehProvider()),
      ],
      child: const IslamicApp(),
    ),
  );
}

class IslamicApp extends StatelessWidget {
  const IslamicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Islamic App',
      theme: AppTheme.lightTheme,
      home: const MainNavigationWrapper(),
    );
  }
}

class MainNavigationWrapper extends StatefulWidget {
  const MainNavigationWrapper({super.key});

  @override
  State<MainNavigationWrapper> createState() =>
      _MainNavigationWrapperState();
}

class _MainNavigationWrapperState
    extends State<MainNavigationWrapper> {

  int _selectedIndex = 0;

  // 👇 Added FavoritesScreen at index 2
  final List<Widget> _screens = [
    const HomeScreen(),
    const QuranScreen(),
    const FavoritesScreen(), // 👈 NEW TAB
    const PrayerTimesScreen(),
    const TasbeehScreen(),
    const DuasScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle:
        const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            activeIcon: Icon(Icons.menu_book),
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border), // 👈 NEW
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time),
            activeIcon: Icon(Icons.access_time_filled),
            label: 'Prayers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.touch_app_outlined),
            activeIcon: Icon(Icons.touch_app),
            label: 'Tasbeeh',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome_outlined),
            activeIcon: Icon(Icons.auto_awesome),
            label: 'Duas',
          ),
        ],
      ),
    );
  }
}