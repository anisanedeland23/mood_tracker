class Mood {
  final String id;
  final String moodType;
  final String emoji;
  final DateTime date;

  Mood({required this.id, required this.moodType, required this.emoji, required this.date});

  // Tambahkan ini: Mengubah Object ke Map (JSON)
  Map<String, dynamic> toJson() => {
    'id': id,
    'moodType': moodType,
    'emoji': emoji,
    'date': date.toIso8601String(),
  };

  // Tambahkan ini: Mengubah Map (JSON) kembali ke Object
  factory Mood.fromJson(Map<String, dynamic> json) => Mood(
    id: json['id'],
    moodType: json['moodType'],
    emoji: json['emoji'],
    date: DateTime.parse(json['date']),
  );
}