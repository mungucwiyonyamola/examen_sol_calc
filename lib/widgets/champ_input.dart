import 'package:flutter/material.dart';

class ChampInput extends StatelessWidget {
  final String hint;
  final TextEditingController controller;

  const ChampInput({super.key, required this.hint, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}
