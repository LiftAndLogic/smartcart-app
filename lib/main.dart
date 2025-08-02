import 'package:flutter/material.dart';
import 'package:smartcart/widgets/smart_cart_screen.dart';

void main() {
  runApp(SmartCart());
}

class SmartCart extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Cart App',
      home: SmartCartScreen(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 25, 34, 192)),
      ),
    );
  }
}

