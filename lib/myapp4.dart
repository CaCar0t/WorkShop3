import 'package:flutter/material.dart';

class Myapp4 extends StatelessWidget {
  const Myapp4({super.key});

  final List<String> users = const ['ธนโชติ', 'วัชรพงษ์', 'ชุติเทพ'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Title')),
      body: SizedBox(
        height: 120,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: users.length,
          itemBuilder: (context, i) => Padding(
            padding: const EdgeInsets.all(8),
            child: SizedBox(
              width: 72,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.purple, width: 2),
                    ),
                    child: CircleAvatar(radius: 28, child: Text(users[i][0])),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    users[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
