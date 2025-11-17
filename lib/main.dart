import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const InventoryGameApp());
}

class InventoryGameApp extends StatelessWidget {
  const InventoryGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Generic Inventory Game',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}
