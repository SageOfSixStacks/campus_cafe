import 'package:campus_cafe/screens/order_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CampusCafe());
}

class CampusCafe extends StatelessWidget {
  const CampusCafe({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Campuse Cafe",
      home: OrderPage(),
    );
  }
}
