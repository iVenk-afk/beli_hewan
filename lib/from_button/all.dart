  import 'package:flutter/material.dart';

  class SyaratDanKetentuan extends StatelessWidget {
  const SyaratDanKetentuan({super.key});
  @override
  Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(
  title: const Text("Syarat dan Ketentuan", style: TextStyle(color: Colors.white)),
  backgroundColor: const Color(0xFF6B2424),
  leading: IconButton(
  icon: const Icon(Icons.arrow_back, color: Colors.white),
  onPressed: () => Navigator.pop(context),
),
  ),
  body: ListView(
  padding: const EdgeInsets.all(20),
  children: [
  const Text("Syarat dan Ketentuan", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
  const Divider(),
  _itemKetentuan("1. Keamanan Transaksi", "Semua transaksi di PythonMen dijamin aman."),
  _itemKetentuan("2. Kondisi Hewan", "Kami menjamin hewan sehat saat dikirim (Sesuai foto/video)."),
  _itemKetentuan("3. Pengembalian", "Klaim kematian harus menyertakan video unboxing utuh."),
  _itemKetentuan("4. Waras!!!", "Wajib waras agar tidak meyusahkan kurir."),
],
  ),
  );
}
  Widget _itemKetentuan(String judul, String isi) {
  return Padding(
  padding: const EdgeInsets.symmetric(vertical: 10),
  child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
  Text(judul, style: const TextStyle(fontWeight: FontWeight.bold)),
  Text(isi),
],
  ),
    );
  }
}
  class PenarikanScreen extends StatelessWidget {
  const PenarikanScreen({super.key});
  @override
  Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(title: const Text("Kebijakan Penarikan"), backgroundColor: const Color(0xFF6B2424), foregroundColor: Colors.white),
  body: ListView(
  padding: const EdgeInsets.all(20),
  children: const [
  Text("• Proses penarikan dana membutuhkan waktu 1-3 hari kerja."),
  Text("• Penarikan hanya dapat dilakukan ke rekening yang terdaftar."),
  Text("• Biaya admin ditanggung oleh pengguna."),
  Text("• Apabila anda memesan COD harap WARAS!!!"),
],
  ),
    );
  }
}              
  class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});
  @override
  Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(title: const Text("FAQ"), backgroundColor: const Color(0xFF6B2424), foregroundColor: Colors.white),
  body: ListView(
  padding: const EdgeInsets.all(20),
  children: const [
  Text("Q: Nyari apa bang?", style: TextStyle(fontWeight: FontWeight.bold)),
  Text("A: Nyari hewan bang?"),
  Text("Q  Di sini aja bang"),
  Text("A  Oke bang"),
  SizedBox(height: 15),
  Text("Q: Lokasi toko di mana?", style: TextStyle(fontWeight: FontWeight.bold)),
  Text("A: Banjarmasin, Kalimantan Selatan."),
],
  ),
    );
  }
}