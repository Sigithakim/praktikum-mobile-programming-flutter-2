import 'package:flutter/material.dart';

void main() {
  runApp(MainPage());
}

class MainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 82, 81, 81),
          elevation: 4, // sedikit bayangan agar tidak flat
          centerTitle: true,
          title: Text(
            "Sigit Online Shop",
            style: TextStyle(
              color: Colors.white, // teks hitam agar kontras
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          iconTheme: IconThemeData(color: Colors.black), // ikon jadi hitam
          actions: [
            IconButton(
              icon: Icon(Icons.search),
              onPressed: () {},
            ),
            IconButton(
              icon: Icon(Icons.shopping_cart),
              onPressed: () {},
            ),
          ],
        ),

        body: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.all(16),
            child: Column(
              children: [
                // Header dengan avatar dan teks
                Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(
                        'https://picsum.photos/id/433/4752/3168'
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Hai Sigit Ganteng, Selamat Datang!',
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.04,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // Banner promo responsif
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      Image.network(
                        'https://picsum.photos/id/119/3264/2176',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.25,
                      ),
                      Positioned(
                        bottom: 16,
                        left: 16,
                        child: Text(
                          'FLASH SALE UP TO 50%',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 0, 0, 0),
                            fontSize: MediaQuery.of(context).size.width * 0.05,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Navigasi kategori
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildCategoryButton("Baju"),
                      _buildCategoryButton("Celana"),
                      _buildCategoryButton("Sepatu"),
                      _buildCategoryButton("Aksesoris"),
                      _buildCategoryButton("Elektronik"),
                      _buildCategoryButton("Buku"),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Grid produk responsif
                GridView.count(
                  crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
                  childAspectRatio: 0.7,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    _buildProductCard("Laptop", "Rp. 5.000.000",
                        "https://picsum.photos/id/6/5000/3333"),
                    _buildProductCard("Gelas", "Rp. 50.000",
                        "https://picsum.photos/id/30/1280/901"),
                    _buildProductCard("Garpu Set", "Rp. 100.000",
                        "https://picsum.photos/id/23/3887/4899"),
                    _buildProductCard("Stik PS", "Rp. 100.000",
                        "https://picsum.photos/id/96/4752/3168"),
                    _buildProductCard("Gitar", "Rp. 500.000",
                        "https://picsum.photos/id/145/4288/2848"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Tombol kategori
  Widget _buildCategoryButton(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 82, 81, 81),
        ),
        child: Text(label, style: TextStyle(color: Colors.white))
      ),
    );
  }

  // Card produk
  Widget _buildProductCard(String name, String price, String imageUrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 140,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(price,
                style: TextStyle(color: const Color.fromARGB(255, 82, 81, 81))),
          ),
        ],
      ),
    );
  }
}