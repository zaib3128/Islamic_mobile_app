import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TasbeehProvider extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  TasbeehProvider() {
    _loadCount(); // Load the count when the provider is initialized
  }

  // Increment the counter
  void increment() {
    _count++;
    _saveCount();
    notifyListeners();
  }

  // Reset the counter
  void reset() {
    _count = 0;
    _saveCount();
    notifyListeners();
  }

  // Save to local storage
  Future<void> _saveCount() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('tasbeeh_count', _count);
  }

  // Load from local storage
  Future<void> _loadCount() async {
    final prefs = await SharedPreferences.getInstance();
    _count = prefs.getInt('tasbeeh_count') ?? 0;
    notifyListeners();
  }
}