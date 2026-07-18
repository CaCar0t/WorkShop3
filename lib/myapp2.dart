import "package:flutter/material.dart";

class Myapp2 extends StatelessWidget {
  const Myapp2({super.key});

  final List<Map<String, dynamic>> products = const [
    {"name": "หูฟังไร้สาย", "price": 1290},
    {"name": "คีย์บอร์ด", "price": 990},
    {"name": "เมาส์", "price": 590},
    {"name": "ลำโพง", "price": 1590},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("สินค้า")),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, i) {
          final p = products[i];

          return Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    color: Colors.purple.shade50,
                    child: const Icon(Icons.image, size: 48),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    p["name"] as String,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 8),
                  child: Text(
                    "฿${p["price"]}",
                    style: const TextStyle(color: Colors.green),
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
