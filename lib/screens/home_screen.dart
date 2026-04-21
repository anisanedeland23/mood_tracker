import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/mood_service.dart';
import 'input_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  final MoodService service;
  const HomeScreen({super.key, required this.service});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F2), // Warna background krem pastel
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text(
                "Halo, Anisa! 👋",
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
              ),
              Text(
                "Apa kabarmu hari ini?",
                style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              
              // CARD INSIGHT ESTETIK
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9), // Hijau pastel lembut
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Trend Mood Kamu", style: GoogleFonts.poppins(fontSize: 14)),
                          Text(
                            widget.service.getMostFrequentMood(),
                            style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
                          ),
                          const SizedBox(height: 10),
                          Text("${widget.service.totalEntries} hari tercatat", style: GoogleFonts.poppins(fontSize: 12)),
                        ],
                      ),
                    ),
                    Icon(Icons.analytics_rounded, size: 60, color: Colors.green.withOpacity(0.3)),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // TOMBOL NAVIGASI
              _buildBigButton(
                context, 
                "Catat Mood Sekarang", 
                Icons.add_circle_outline, 
                const Color(0xFF5D4037), 
                () async {
                  await Navigator.push(context, MaterialPageRoute(builder: (context) => InputScreen(service: widget.service)));
                  setState(() {});
                }
              ),
              const SizedBox(height: 16),
              _buildBigButton(
                context, 
                "Lihat Riwayat", 
                Icons.history_rounded, 
                Colors.orange, 
                () => Navigator.push(context, MaterialPageRoute(builder: (context) => HistoryScreen(service: widget.service)))
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBigButton(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 16),
            Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: color)),
            const Spacer(),
            Icon(Icons.arrow_forward_ios, size: 16, color: color.withOpacity(0.5)),
          ],
        ),
      ),
    );
  }
}