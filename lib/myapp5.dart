import 'package:flutter/material.dart';

class Myapp5 extends StatelessWidget {
  const Myapp5({super.key});

  final List<Map<String, String>> faqs = const [
    {"q": "1+1 เท่ากับเท่าไหร่", "a": "เท่ากับ 2"},
    {"q": "2+2 เท่ากับเท่าไหร่", "a": "เท่ากับ 4"},
    {"q": "4+4 เท่ากับเท่าไหร่", "a": "เท่ากับ 8"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Title')),
      body: ListView(
        children: faqs.map((f) {
          return Card(
            child: ExpansionTile(
              leading: const Icon(Icons.help_outline),
              title: Text(
                f['q']!,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(f['a']!),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
