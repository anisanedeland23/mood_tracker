import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/mood_service.dart';

class InputScreen extends StatefulWidget {
  final MoodService service;
  const InputScreen({super.key, required this.service});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  // 1. Controller untuk mengatur geseran
  late PageController _pageController;
  int _currentPage = 0;

  // Data mood kita
  final List<Map<String, dynamic>> _moods = [
    {"type": "Senang", "emoji": "😊", "color": Colors.orange},
    {"type": "Sedih", "emoji": "😢", "color": Colors.blue},
    {"type": "Marah", "emoji": "😡", "color": Colors.red},
    {"type": "Netral", "emoji": "😐", "color": Colors.grey},
    {"type": "Ngantuk", "emoji": "😴", "color": Colors.indigo},
  ];

  @override
  void initState() {
    super.initState();
    // viewportFraction 0.7 artinya item tengah ngambil 70% layar, 
    // sisanya buat nampilin potongan item kiri & kanan
    _pageController = PageController(initialPage: 0, viewportFraction: 0.7);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            "Gimana Perasaanmu?",
            style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            "Geser untuk memilih mood",
            style: GoogleFonts.poppins(color: Colors.grey),
          ),
          
          // 2. ANIMATED SLIDER (Main Attraction)
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (value) => setState(() => _currentPage = value),
              itemCount: _moods.length,
              itemBuilder: (context, index) {
                return AnimatedBuilder(
                  animation: _pageController,
                  builder: (context, child) {
                    double value = 0;
                    if (_pageController.position.haveDimensions) {
                      value = index.toDouble() - (_pageController.page ?? 0);
                      // Efek mengecil saat menjauh dari tengah
                      value = (1 - (value.abs() * 0.25)).clamp(0.0, 1.0);
                    } else {
                      // Initial state sebelum geser
                      value = index == 0 ? 1.0 : 0.75;
                    }
                    return Transform.scale(
                      scale: Curves.easeInOut.transform(value),
                      child: Opacity(
                        opacity: value,
                        child: child,
                      ),
                    );
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // EMOJI RAKSASA
                      Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          color: _moods[index]['color'].withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            _moods[index]['emoji'],
                            style: const TextStyle(fontSize: 100),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        _moods[index]['type'],
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: _moods[index]['color'],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // 3. TOMBOL SET MOOD (Kaya di gambar referensi)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
            child: SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _moods[_currentPage]['color'],
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                ),
                onPressed: () {
                  widget.service.addMood(
                    _moods[_currentPage]['type'], 
                    _moods[_currentPage]['emoji']
                  );
                  Navigator.pop(context);
                },
                child: Text(
                  "Set Mood ${_moods[_currentPage]['type']} 👋",
                  style: GoogleFonts.poppins(
                    fontSize: 18, 
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}