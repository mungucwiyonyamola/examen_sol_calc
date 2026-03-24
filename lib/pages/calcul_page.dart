import 'package:flutter/material.dart';
import '../widgets/theme_citation.dart';

class CalculPage extends StatefulWidget {
  const CalculPage({super.key});

  @override
  State<CalculPage> createState() => _CalculPageState();
}

class _CalculPageState extends State<CalculPage> {
  final panneauCtrl = TextEditingController();
  final ampCtrl = TextEditingController();
  final batterieCtrl = TextEditingController();
  final sortieCtrl = TextEditingController();

  String charge = "2h";
  String autonomie = "2h";
  bool surcharge = false;

  void calculer() {
    try {
      double panneau = double.parse(panneauCtrl.text);
      double amp = double.parse(ampCtrl.text);
      double batterie = double.parse(batterieCtrl.text);
      double sortie = double.parse(sortieCtrl.text);

      if ((panneau / 12) > amp) {
        setState(() {
          surcharge = true;
          charge = "surcharge";
          autonomie = "surcharge";
        });
        return;
      }

      double tCharge = (batterie * 12) / panneau;
      double tAuto = (batterie * 12) / sortie;

      setState(() {
        surcharge = false;
        charge = "${tCharge.toStringAsFixed(0)}h";
        autonomie = "${tAuto.toStringAsFixed(0)}h";
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating, // 👈 important
          margin: const EdgeInsets.all(20),
          backgroundColor: const Color(0xFFFF2B08),
          content: const Text(
            "Les valeurs saisies doivent être des chiffres",
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
  }

  Widget champ(String hint, TextEditingController ctrl, {bool error = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: ctrl,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: const Color(0xFFFFEEEE),
          contentPadding: const EdgeInsets.symmetric(horizontal: 15),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: error ? Colors.red : AppTheme.primary,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide(
              color: error ? Colors.red : AppTheme.primary,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }

  Widget dottedLine() {
    return Row(
      children: List.generate(
        50,
        (index) => Expanded(
          child: Container(
            height: 1,
            color: index % 2 == 0 ? Colors.grey : Colors.transparent,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBg,
      body: Center(
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("SolarCalc", style: Theme.of(context).textTheme.titleLarge),

              const SizedBox(height: 20),

              champ("Puissance panneaux solaire (watt)", panneauCtrl),
              champ("Ampérage contrôleur", ampCtrl, error: surcharge),
              champ("Capacité batterie (AH)", batterieCtrl),
              champ("Puissance de sortie", sortieCtrl),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: Colors.white, // 👈 AJOUT IMPORTANT
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: calculer,
                  child: const Text("calculer"),
                ),
              ),
              const SizedBox(height: 25),

              dottedLine(),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Temps de charge min."),
                  Text(
                    charge,
                    style: TextStyle(
                      color: surcharge ? Colors.red : AppTheme.primary,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              dottedLine(),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Période d’autonomie"),
                  Text(
                    autonomie,
                    style: TextStyle(
                      color: surcharge ? Colors.red : AppTheme.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
