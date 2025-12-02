import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String title;
  final String image;

  const DetailPage({super.key, required this.title, required this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue.shade300,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // STACK OVERLAY
            Stack(
              children: [
                Image.asset(
                  "assets/images/$image",
                  width: double.infinity,
                  height: 280,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  bottom: 20,
                  left: 20,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.45),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // NAMA PRODUK
                  Text(title,
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold)),

                  const SizedBox(height: 10),

                  // HARGA
                  const Text("Rp 150.000",
                      style: TextStyle(
                          color: Colors.blue,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),

                  const SizedBox(height: 18),

                  // DESKRIPSI
                  const Text(
                    "Deskripsi:\nProduk aesthetic biru muda dengan konsep minimalis dan stylish. "
                    "Nyaman digunakan untuk aktivitas harian.",
                    style: TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 20),

                  // WARNA
                  const Text("Pilihan Warna",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 10,
                    children: [
                      colorDot(Colors.blue),
                      colorDot(const Color.fromARGB(255, 3, 244, 176)),
                      colorDot(Colors.white),
                      colorDot(Colors.black),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // UKURAN
                  const Text("Pilihan Ukuran",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 10,
                    children: [
                      sizeBox("S"),
                      sizeBox("M"),
                      sizeBox("L"),
                      sizeBox("XL"),
                    ],
                  ),

                  const SizedBox(height: 30),

                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade300),
                      onPressed: () {},
                      child: const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                        child: Text("Beli Sekarang",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget colorDot(Color color) {
    return Container(
      width: 30,
      height: 30,
      decoration:
          BoxDecoration(color: color, shape: BoxShape.circle, boxShadow: [
        BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 3,
            offset: const Offset(0, 2))
      ]),
    );
  }

  Widget sizeBox(String size) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.blue.shade300)),
      child: Text(size, style: const TextStyle(fontSize: 16)),
    );
  }
}
