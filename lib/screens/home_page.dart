// screens/home_page.dart
import 'package:flutter/material.dart';
import 'pick_location_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: screenHeight * 0.03), // 3% dari tinggi layar
            _buildSearchBar(context, screenWidth),
            SizedBox(height: screenHeight * 0.03), // 3% dari tinggi layar
            _buildHeaderSection(context, screenWidth, screenHeight),
            SizedBox(height: screenHeight * 0.03), // 3% dari tinggi layar
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04), // 4% dari lebar layar
                child: Text(
                  'Pilih Jenis Air!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 12, 35, 77),
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.02), // 2% dari tinggi layar
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04), // 4% dari lebar layar
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: _buildArmadaCard(
                        context,
                        armada: 'Aqua',
                        imagePath: 'lib/assets/aqua.png',
                        title: 'Aqua',
                        rating: 'max: unlimited',
                        discount: 'Rp.25.000',
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.04), // 4% dari lebar layar
                    Expanded(
                      child: _buildArmadaCard(
                        context,
                        armada: 'Isi Ulang',
                        imagePath: 'lib/assets/isiulang.png',
                        title: 'Isi Ulang',
                        rating: 'max: unlimited',
                        discount: 'Rp.65.000',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Search Bar Widget
  Widget _buildSearchBar(BuildContext context, double screenWidth) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04), // 4% dari lebar layar
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03), // 3% dari lebar layar
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.search, color: Colors.grey),
            SizedBox(width: screenWidth * 0.02), // 2% dari lebar layar
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search Trash',
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header Section
  Widget _buildHeaderSection(BuildContext context, double screenWidth, double screenHeight) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.04), // 4% dari lebar layar
      padding: EdgeInsets.all(screenWidth * 0.04), // 4% dari lebar layar
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 12, 35, 77),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ANDA HAUS?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: screenHeight * 0.03, // 3% dari tinggi layar
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: screenHeight * 0.01), // 1% dari tinggi layar
                Text(
                  'TAPI GALON ABIS?!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: screenHeight * 0.03, // 3% dari tinggi layar
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: screenHeight * 0.01), // 1% dari tinggi layar
                Text(
                  'HUBUNGI KAMI!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: screenHeight * 0.03, // 3% dari tinggi layar
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Image.asset(
            'lib/assets/galon.png',
            width: screenWidth * 0.30, // 30% dari lebar layar
            height: screenHeight * 0.25, // 25% dari tinggi layar
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }

  // Widget Armada Card
  Widget _buildArmadaCard(
    BuildContext context, {
    required String armada,
    required String imagePath,
    required String title,
    required String rating,
    required String discount,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PickLocationPage(armada: armada),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 350, // Tinggi card diperbesar
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Color.fromARGB(255, 12, 35, 77).withOpacity(0.4),
              blurRadius: 15,
              spreadRadius: 2,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ukuran gambar lebih besar
            Image.asset(
              imagePath,
              width: 120,
              height: 120,
            ),
            SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              '$discount',
              style: TextStyle(color: Colors.red, fontSize: 16),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star, color: Colors.orange, size: 18),
                SizedBox(width: 4),
                Text(
                  rating,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 12, 35, 77),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PickLocationPage(armada: armada),
                  ),
                );
              },
              child: Text('Pesan', style: TextStyle(fontSize: 14, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
