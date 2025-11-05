// screens/edukasi_page.dart
import 'package:flutter/material.dart';

class EdukasiPage extends StatelessWidget {
  // List informasi edukasi
  final List<Map<String, String>> edukasiData = [
    {
      'title': 'Pentingnya Konsumsi Air yang Cukup',
      'content':
          '''Air adalah kebutuhan dasar tubuh manusia yang sangat penting untuk menjaga kesehatan. Dehidrasi dapat menyebabkan berbagai masalah kesehatan, mulai dari kelelahan hingga gangguan fungsi organ. Dengan menggunakan Galonin, Anda memastikan pasokan air minum yang cukup setiap hari tanpa harus keluar rumah.
             Pastikan Anda cukup minum air setiap hari! Rekomendasi minimal adalah 8 gelas atau sekitar 2 liter air per hari untuk menjaga kesehatan tubuh  ''',
      'image': 'lib/assets/galon.png', 
    },
    {
      'title': ' Keuntungan Menggunakan Aplikasi Galonin untuk Pengiriman Air Minum',
      'content':
          '''Galonin memudahkan pengguna untuk mendapatkan pasokan air minum dengan cepat dan praktis langsung ke rumah mereka. Dengan aplikasi ini, pengguna tidak perlu lagi repot membeli air mineral secara langsung atau mencari tempa jual air minum.
              Nikmati kenyamanan layanan antar air minum langsung ke rumah Anda! Galonin menyediakan pengiriman cepat, praktis, dan harga terjangkau.''',
      'image': 'lib/assets/galon.png',
    },
    {
      'title': 'Keamanan dan Kualitas Air Minum',
      'content':
          '''Pastikan air yang Anda konsumsi berkualitas dan aman untuk kesehatan. Galonin bekerja sama dengan penyedia air yang terjamin kualitasnya, sehingga Anda bisa mendapatkan air minum yang bersih dan aman.
             Air minum yang Anda terima selalu terjamin kualitasnya! Galonin hanya bekerja sama dengan penyedia air yang memenuhi standar kebersihan dan keamanan. ''',
      'image': 'lib/assets/galon.png',
    },
    {
      'title': 'Cara Memesan Air di Galonin',
      'content':
          '''Bagi pengguna baru, penting untuk memberikan informasi yang mudah dipahami tentang bagaimana cara menggunakan aplikasi Galonin untuk memesan air minum. Ini akan meningkatkan kenyamanan dan kepuasan pengguna.
            Cara mudah pesan air minum di Galonin: 
              1. Pilih jumlah dan jenis air minum yang Anda inginkan. 
              2. Tentukan waktu dan alamat pengiriman. 
              3. Bayar melalui berbagai metode pembayaran. 
              4. Nikmati air segar yang langsung diantar ke rumah Anda''',
      'image': 'lib/assets/galon.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Center(
                child: Text(
                  'Informasi Edukasi',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 12, 35, 77),
                    letterSpacing: 1.2,
                    fontFamily: 'Montserrat',
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),

            // Konten List Informasi Edukasi
            Expanded(
              child: ListView.builder(
                itemCount: edukasiData.length,
                itemBuilder: (context, index) {
                  final item = edukasiData[index];
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB(255, 12, 35, 77),
                          spreadRadius: 2,
                          blurRadius: 6,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar untuk Edukasi
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            item['image']!,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 12),

                        // Informasi Edukasi
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title']!,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Montserrat',
                                  color: Color.fromARGB(255, 12, 35, 77),
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                item['content']!,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                  height: 1.4,
                                ),
                                textAlign: TextAlign.justify, // Menambahkan TextAlign.justify
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
