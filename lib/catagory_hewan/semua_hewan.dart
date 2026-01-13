import 'package:flutter/material.dart';

class ProdukHewanPage extends StatelessWidget {
  final String kategori;
  const ProdukHewanPage({super.key, required this.kategori});

  // ================== DATA PRODUK ==================
  static const List<Map<String, dynamic>> semuaProduk = [
    {
      'nama': 'Gecko Lokal',
      'kategori': 'Gecko',
      'harga': 20000,
      'gambar': 'assets/gecko1.jpg',
    },
    {
      'nama': 'Gecko Leopard',
      'kategori': 'Gecko',
      'harga': 150000,
      'gambar': 'assets/leopard.jpg',
    },
    {
      'nama': 'Dino Purba',
      'kategori': 'Kadal',
      'harga': 1000000,
      'gambar': 'assets/dino1.jpg',
    },
    {
      'nama': 'Bunglon Hijau',
      'kategori': 'Kadal',
      'harga': 2000000,
      'gambar': 'assets/iguana2.jpg',
    },
    {
      'nama': 'Tokek Macan Tutul',
      'kategori': 'Kadal',
      'harga': 750000,
      'gambar': 'assets/iguana3.jpg',
    },
    {
      'nama': 'Kadal Naga Mata Merah',
      'kategori': 'Kadal',
      'harga': 3000000,
      'gambar': 'assets/iguana4.jpg',
    },
    {
      'nama': 'Lebah Madu',
      'kategori': 'Serangga',
      'harga': 500000,
      'gambar': 'assets/serangga1.jpeg',
    },
    {
      'nama': 'Boa Pelangi',
      'kategori': 'Ular',
      'harga': 400000,
      'gambar': 'assets/boa.jpg',
    },
    {
      'nama': 'Piton Albino',
      'kategori': 'Ular',
      'harga': 1000000,
      'gambar': 'assets/piton.jpg',
    },
    {
      'nama': 'Cobra Jawa',
      'kategori': 'Ular',
      'harga': 10000000,
      'gambar': 'assets/cobra.jpg',
    },
    {
      'nama': 'Kumbang Tanduk Lokal',
      'kategori': 'Serangga',
      'harga': 100000,
      'gambar': 'assets/kumbang.jpg',
    },
    {
      'nama': 'Kumbang Hercules',
      'kategori': 'Serangga',
      'harga': 400000,
      'gambar': 'assets/tanduk.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {

    // ================== FILTER ==================
    final produkKategori = kategori == "Semua"
        ? semuaProduk
        : semuaProduk
            .where((p) => p['kategori'] == kategori)
            .toList();

    return Scaffold(
      appBar: AppBar(title: Text(kategori)),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: produkKategori.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final item = produkKategori[index];

          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // GAMBAR
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.asset(
                      item['gambar'],
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // NAMA
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    item['nama'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

                // HARGA
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Rp ${item['harga']}',
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // BUTTON
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${item['nama']} ditambahkan ke keranjang',
                            ),
                          ),
                        );
                      },
                      child: const Text('Beli'),
                    ),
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
