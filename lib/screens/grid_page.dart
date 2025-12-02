import 'package:flutter/material.dart';
import '../widgets/product_card.dart';
import 'detail_page.dart';

class GridPage extends StatelessWidget {
  const GridPage({super.key});

  @override
  Widget build(BuildContext context) {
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
      appBar: AppBar(
        title: const Text("Semua Produk"),
        backgroundColor: Colors.blue.shade300,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,           
            mainAxisSpacing: 5,
            crossAxisSpacing: 16,
            childAspectRatio: 1,         
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ProductCard(
              image: products[index]["image"]!,
              title: products[index]["name"]!,
              width: 160,
              height: 160,               // 
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(
                      title: products[index]["name"]!,
                      image: products[index]["image"]!,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
