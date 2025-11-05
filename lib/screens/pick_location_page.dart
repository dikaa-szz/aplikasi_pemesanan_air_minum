// screens/pick_location_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart'; // Import baru untuk Flutter Map
import 'package:latlong2/latlong.dart'; // Import baru untuk tipe LatLng
import 'payment_page.dart'; // Import halaman pembayaran

class PickLocationPage extends StatefulWidget {
  final String armada; // Armada yang dipilih (Motor/Truck)

  PickLocationPage({required this.armada});

  @override
  _PickLocationPageState createState() => _PickLocationPageState();
}

class _PickLocationPageState extends State<PickLocationPage> {
  // GoogleMapController dihapus, tidak diperlukan untuk fungsionalitas tap sederhana

  // Koordinat awal (Gunakan LatLng dari latlong2)
  final LatLng _initialPosition = LatLng(-7.781173490392317, 110.367383038006);

  // Marker untuk lokasi yang dipilih (menggunakan List<Marker> untuk flutter_map)
  LatLng? _selectedLocation;
  List<Marker> _markers = [];

  // Fungsi saat peta diketuk
  // Parameter disesuaikan: (TapPosition, LatLng)
  void _onMapTapped(TapPosition tapPosition, LatLng latlng) {
    setState(() {
      _selectedLocation = latlng;
      _markers.clear();
      // Marker di flutter_map memerlukan 'point' dan widget 'child'
      _markers.add(
        Marker(
          point: latlng,
          width: 40, // Lebar marker
          height: 40, // Tinggi marker
          child: const Icon(
            Icons.location_pin,
            color: Color.fromARGB(255, 230, 0, 0), // Warna merah untuk pin lokasi
            size: 40,
          ),
          // Tambahkan anchor agar pin berada tepat di titik koordinat
          alignment: Alignment.topCenter,
        ),
      );
    });
    // Menampilkan lokasi yang dipilih di console untuk debugging
    print('Lokasi Terpilih: ${latlng.latitude}, ${latlng.longitude}');
  }

  // Fungsi menampilkan dialog berhasil
  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('Proses Berhasil'),
          content: Text('Lokasi telah dipilih dan proses berhasil.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Tutup dialog
                // Navigasi ke halaman pembayaran dengan data armada
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentPage(armada: widget.armada),
                  ),
                );
              },
              child: Text('Lanjutkan ke Pembayaran'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 12, 35, 77),
        title: Text('Pick Up Location', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white), // Untuk ikon kembali
      ),
      body: Stack(
        children: [
          // Widget Flutter Map
          FlutterMap(
            options: MapOptions(
              initialCenter: _initialPosition, // Koordinat tengah awal
              initialZoom: 15.0, // Level zoom awal
              onTap: _onMapTapped, // Tap peta untuk memilih lokasi
              minZoom: 3.0,
              maxZoom: 18.0,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all & ~InteractiveFlag.rotate, // Nonaktifkan rotasi
              ),
            ),
            children: [
              // 1. Tile Layer (Mengambil peta dari OpenStreetMap)
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                // User Agent harus diatur
                userAgentPackageName: 'com.example.your_app_name',
              ),
              // 2. Marker Layer (Menampilkan marker lokasi yang dipilih)
              MarkerLayer(
                markers: _markers,
              ),
            ],
          ),

          // Tombol Pick Up Now
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () {
                if (_selectedLocation != null) {
                  _showSuccessDialog(); // Tampilkan dialog sukses
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Silakan pilih lokasi terlebih dahulu!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 12, 35, 77),
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 5,
              ),
              child: Text(
                'Pick Up Now',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}