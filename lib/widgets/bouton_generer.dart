import 'package:flutter/material.dart';

class BoutonGenerer extends StatelessWidget {
  final VoidCallback onPressed;

  const BoutonGenerer({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        child: const Text("calculer"),
      ),
    );
  }
}
