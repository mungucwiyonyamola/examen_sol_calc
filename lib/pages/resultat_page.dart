import 'package:flutter/material.dart';

class ResultatPage extends StatelessWidget {
  final Map<String, dynamic> result;

  const ResultatPage({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Résultat")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Temps de charge minimum : ${result['charge']}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),

            Text(
              "Période d’autonomie : ${result['autonomie']}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            if (result['surcharge'])
              const Text(
                "⚠ SURCHARGE détectée",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
