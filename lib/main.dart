import 'package:flutter/material.dart';
// Gunakan relative path yang paling aman
import 'screens/home_screen.dart';
import 'services/mood_service.dart';

void main() async {
  // Pastikan binding flutter siap
  WidgetsFlutterBinding.ensureInitialized();
  
  final moodService = MoodService();
  await moodService.loadData(); // Tunggu data diambil dari memori

  runApp(MoodTrackerApp(service: moodService));
}

class MoodTrackerApp extends StatelessWidget {
  final MoodService service;
  const MoodTrackerApp({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(service: service),
    );
  }
}