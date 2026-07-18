import 'package:flutter/material.dart';

class Myapp3 extends StatefulWidget {
  const Myapp3({super.key});

  @override
  State<Myapp3> createState() => _Myapp3State();
}

class _Myapp3State extends State<Myapp3> {
  final List<String> todos = [
    'อ่านหนังสือ',
    'ทำการบ้าน',
    'ซื้อของ',
    'ออกกำลังกาย',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายการสิ่งที่ต้องทำ')),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: todos.length,
        itemBuilder: (context, i) {
          final todo = todos[i];

          return Dismissible(
            key: ValueKey(todo),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) {
              setState(() => todos.removeAt(i));
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('ลบ "$todo" แล้ว')));
            },
            child: ListTile(title: Text(todo)),
          );
        },
      ),
    );
  }
}
