import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _surahKey = 'last_surah';
  static const String _verseKey = 'last_verse';
  static const String _favKey = 'favorite_surahs';

  static Future<void> saveLastRead(int surah, int verse) async {
    final prefs = await SharedPreferences.getInstance();
    // Use setInt and ensure we wait for it to finish
    await prefs.setInt(_surahKey, surah);
    await prefs.setInt(_verseKey, verse);
    print("Saved: Surah $surah, Verse $verse"); // Debug log
  }

  static Future<Map<String, int>?> getLastRead() async {
    final prefs = await SharedPreferences.getInstance();
    int? surah = prefs.getInt(_surahKey);
    int? verse = prefs.getInt(_verseKey);

    if (surah != null && verse != null) {
      return {'surah': surah, 'verse': verse};
    }
    return null;
  }

  // Toggle favorite status
  static Future<void> toggleFavorite(int surahNumber) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favs = prefs.getStringList(_favKey) ?? [];
    String surahStr = surahNumber.toString();

    if (favs.contains(surahStr)) {
      favs.remove(surahStr);
    } else {
      favs.add(surahStr);
    }
    await prefs.setStringList(_favKey, favs);
  }

// Check if a surah is favorited
  static Future<bool> isFavorite(int surahNumber) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favs = prefs.getStringList(_favKey) ?? [];
    return favs.contains(surahNumber.toString());
  }
}

