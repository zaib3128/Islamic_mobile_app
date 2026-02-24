import 'package:flutter/material.dart';
import '../models/prayer_model.dart';
import '../services/prayer_service.dart';

class PrayerProvider extends ChangeNotifier {
  final PrayerService _service = PrayerService();

  PrayerTimeModel? _prayerTimes;
  bool _isLoading = false;
  String _error = '';

  // Getters
  PrayerTimeModel? get prayerTimes => _prayerTimes;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> fetchTimes(String city, String country) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _prayerTimes = await _service.getPrayerTimes(city, country);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}