import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/mood_service.dart';

class HistoryScreen extends StatelessWidget {
  final MoodService service;
  const HistoryScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    final moods = service.allMoods.reversed.toList(); // Paling baru di atas

    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F2),
      appBar: AppBar(
        title: Text("Riwayat Jejak", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: moods.isEmpty
          ? Center(
              child: Text("Belum ada jejak hari ini.", style: GoogleFonts.poppins(color: Colors.grey)),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: moods.length,
              itemBuilder: (context, index) {
                final item = moods[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDF7F2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(item.emoji, style: const TextStyle(fontSize: 24)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.moodType, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                            Text(
                              item.date.toString().substring(0, 16), // Biar rapi ambil Tgl & Jam
                              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}