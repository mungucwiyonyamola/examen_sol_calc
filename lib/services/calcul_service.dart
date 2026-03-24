class CalculService {
  static Map<String, dynamic> calculer({
    required double panneau,
    required double amp,
    required double batterie,
    required double sortie,
  }) {
    // Vérifier surcharge
    if ((panneau / 12) > amp) {
      return {
        "charge": "surcharge",
        "autonomie": "surcharge",
        "surcharge": true,
      };
    }

    double charge = (batterie * 12) / panneau;
    double auto = (batterie * 12) / sortie;

    return {
      "charge": "${charge.toStringAsFixed(0)} h",
      "autonomie": "${auto.toStringAsFixed(0)} h",
      "surcharge": false,
    };
  }
}
