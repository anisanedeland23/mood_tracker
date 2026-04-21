import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/mood.dart';

class MoodService {
  List<Mood> _moodList = [];
  List<Mood> get allMoods => _moodList;

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? moodData = prefs.getString('mood_history');
    if (moodData != null) {
      Iterable decoded = jsonDecode(moodData);
      _moodList = decoded.map((item) => Mood.fromJson(item)).toList();
    }
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_moodList.map((m) => m.toJson()).toList());
    await prefs.setString('mood_history', encoded);
  }

  void addMood(String type, String emoji) {
    final newMood = Mood(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      moodType: type,
      emoji: emoji,
      date: DateTime.now(),
    );
    _moodList.add(newMood);
    _saveToPrefs();
  }

  int get totalEntries => _moodList.length;

  String getMostFrequentMood() {
    if (_moodList.isEmpty) return "Belum ada data";
    Map<String, int> mapping = {};
    for (var m in _moodList) {
      mapping[m.moodType] = (mapping[m.moodType] ?? 0) + 1;
    }
    var sortedKeys = mapping.keys.toList()
      ..sort((a, b) => mapping[b]!.compareTo(mapping[a]!));
    return sortedKeys.first;
  }
}