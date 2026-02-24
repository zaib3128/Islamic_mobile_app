class Surah {
  final int id;
  final String name;
  final String arabic;
  final int verses;
  final String type;

  Surah({
    required this.id,
    required this.name,
    required this.arabic,
    required this.verses,
    required this.type,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      id: json['id'],
      name: json['name'],
      arabic: json['arabic'],
      verses: json['verses'],
      type: json['type'],
    );
  }
}