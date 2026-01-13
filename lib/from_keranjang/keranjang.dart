import 'package:flutter/material.dart';

class BlankPage extends StatelessWidget {
  final String title; // Judul halaman akan berubah sesuai menu yang diklik

  const BlankPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title, 
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
        ),
        backgroundColor: const Color(0xFF6B2424),
        iconTheme: const IconThemeData(color: Colors.white), // Tombol back jadi putih
      ),
      backgroundColor: Colors.white, // Menampilkan halaman putih saja
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.hourglass_empty, size: 80, color: Colors.grey[300]),
            const SizedBox(height: 10),
            Text(
              "Halaman $title Belum Tersedia", 
              style: TextStyle(color: Colors.grey[400], fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}