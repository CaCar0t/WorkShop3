import 'package:flutter/material.dart';
import 'package:workshop2/myapp1.dart';
import 'package:workshop2/myapp2.dart';
import 'package:workshop2/myapp3.dart';
import 'package:workshop2/myapp4.dart';
import 'package:workshop2/myapp5.dart';

void main() {
  runApp(const Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo List',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      // home: const Myapp1(),
      // home: const Myapp2(),
      // home: const Myapp3(),
      // home: const Myapp4(),
      home: const Myapp5(),
    );
  }
}
