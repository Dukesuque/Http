import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:appnecesitoaprender/models/viaje.dart';

class ViajeService {
  Future<List<Viaje>> getViajes() async {
    final response = await http.get(
      Uri.parse(
        'https://raw.githubusercontent.com/FranMFB/DesarrolloWeb/refs/heads/main/db.json',
      ),
    );

    final data = jsonDecode(response.body);

    final List<dynamic> listaViajes = data['viajes'];
    return listaViajes.map((item) => Viaje.fromJson(item)).toList();
    
  }
}
