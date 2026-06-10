class Viaje2 {
  final String destino;
  final String alojamiento;
  final List<String> actividades;

  Viaje2({
    required this.destino,
    required this.alojamiento,
    required this.actividades,
  });

  // Aquí no recibimos "un viaje", recibimos el JSON entero + el índice,
  // y sacamos la posición "index" de cada lista paralela.
  factory Viaje2.fromJson(Map<String, dynamic> json, int index) {
    final List<dynamic> actividadesViaje = json['actividades_nombres'][index];

    return Viaje2(
      destino: json['destinos'][index],
      alojamiento: json['alojamientos_nombre'][index],
      actividades: actividadesViaje.map((a) => a as String).toList(),
    );
  }
}
