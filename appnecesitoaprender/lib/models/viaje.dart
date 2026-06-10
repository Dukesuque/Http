class Viaje {
  final String destino;
  final String moneda;
  final int presupuesto;

  Viaje({
    required this.destino,
    required this.moneda,
    required this.presupuesto,
  });

  factory Viaje.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> presupuesto = json['presupuesto'];

    return Viaje(
      destino: json['destino'],
      moneda: presupuesto['moneda'],
      presupuesto: presupuesto['estimado'],
    );
  }
}
