import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:appnecesitoaprender/models/viaje2.dart';

class Viaje2Service {
  Future<List<Viaje2>> getViajes() async {
    final response = await http.get(
      Uri.parse(
        'https://raw.githubusercontent.com/FranMFB/html/refs/heads/main/db.json',
      ),
    );

    final data = jsonDecode(response.body);

    // No hay lista "viajes": el número de viajes es el tamaño de "destinos".
    final List<dynamic> destinos = data['destinos'];

    return List.generate(
      destinos.length,
      (index) => Viaje2.fromJson(data, index),
    );
  }
}
