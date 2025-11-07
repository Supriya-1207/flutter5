import 'package:flutter/material.dart';
import 'fashion_input_screen.dart';
import 'fashion_result_screen.dart';

void main() {
  runApp(const ClothingStoreApp());
}

class ClothingStoreApp extends StatelessWidget {
  const ClothingStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Clothing Size Selector",
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const ClothingInputScreen(),
        '/details': (context) => const ClothingResultScreen(),
      },
    );
  }
}
