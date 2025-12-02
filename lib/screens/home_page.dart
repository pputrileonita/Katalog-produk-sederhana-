import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/product_card.dart';
import 'detail_page.dart';
import 'grid_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
     final isTablet = screenWidth > 600;

    final List<Map<String, String>> products = [
      {"image": "item1.jpg", "name": "work sage green"},
      {"image": "item2.jpg", "name": "work sky blue"},
      {"image": "item3.jpg", "name": "work monocrome"},
      {"image": "item4.jpg", "name": "work earth tone"},
      {"image": "item5.jpg", "name": "pretty sabrina"},
      {"image": "item6.jpg", "name": "elegan woman"},
      {"image": "item7.jpg", "name": "marble croptop"},
      {"image": "item8.jpg", "name": "wedenesday top"},
      {"image": "item9.jpg", "name": "barbie top"},
      {"image": "item10.jpg", "name": "navy simple girl"},
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppHeader(title: "Leo Store Catalog"),

              const SizedBox(height: 20),

              const Text(
                "Rekomendasi Hari Ini",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              // Horizontal Scroll - DIBENARKAN (Kotak)
              SizedBox(
                height: 200, // cukup untuk card persegi 160px
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: products.length,
                  itemBuilder: (context, i) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: ProductCard(
                        image: products[i]["image"]!,
                        title: products[i]["name"]!,
                        width: 160,    // ✔ ukurannya jadi persegi
                        height: 160,   // ✔ sama
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailPage(
                                title: products[i]["name"]!,
                                image: products[i]["image"]!,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              // Banner Promo (Tetap Ada)
              Stack(
                children: [
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: AssetImage("assets/images/promoo.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 20,
                    left: 20,
                    child: Text(
                      "Promo Hari Ini!",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 6,
                            color: Colors.black54,
                            offset: Offset(1, 1),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade300,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const GridPage()),
                    );
                  },
                  child: const Text(
                    "Lihat Semua Produk",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
