class PrayerTimeModel {
  final String fajr;
  final String dhuhr;
  final String asr;
  final String maghrib;
  final String isha;
  final String date;

  PrayerTimeModel({
    required this.fajr,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.date,
  });

  // Factory constructor to map the Aladhan API response
  factory PrayerTimeModel.fromJson(Map<String, dynamic> json) {
    // Aladhan API structure: data -> timings
    final timings = json['data']['timings'];
    final dateInfo = json['data']['date']['readable'];

    return PrayerTimeModel(
      fajr: timings['Fajr'] ?? "00:00",
      dhuhr: timings['Dhuhr'] ?? "00:00",
      asr: timings['Asr'] ?? "00:00",
      maghrib: timings['Maghrib'] ?? "00:00",
      isha: timings['Isha'] ?? "00:00",
      date: dateInfo ?? "",
    );
  }
}