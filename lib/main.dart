import 'package:flutter/material.dart';
import 'pages/calcul_page.dart';
import 'widgets/theme_citation.dart';

void main() {
  runApp(const SolarApp());
}

class SolarApp extends StatelessWidget {
  const SolarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const CalculPage(), // 👈 ICI LA CORRECTION
    );
  }
}
