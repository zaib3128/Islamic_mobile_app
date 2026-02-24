import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prayer_model.dart';

class PrayerService {
  Future<PrayerTimeModel> getPrayerTimes(String city, String country) async {
    final url = Uri.parse(
        'https://api.aladhan.com/v1/timingsByCity?city=$city&country=$country&method=2');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return PrayerTimeModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load prayer times');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}