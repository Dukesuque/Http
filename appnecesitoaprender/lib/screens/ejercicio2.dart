import 'package:flutter/material.dart';
import 'package:appnecesitoaprender/models/viaje2.dart';
import 'package:appnecesitoaprender/services/viaje2_service.dart';

class Ejercicio2 extends StatefulWidget {
  const Ejercicio2({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _Ejercicio2State createState() => _Ejercicio2State();
}

class _Ejercicio2State extends State<Ejercicio2> {
  late Future<List<Viaje2>> _viajes;

  @override
  void initState() {
    super.initState();
    _viajes = Viaje2Service().getViajes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 2 - JSON')),
      body: FutureBuilder<List<Viaje2>>(
        future: _viajes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Container();
          }
          final viajes = snapshot.data!;
          return ListView.builder(
            itemCount: viajes.length,
            itemBuilder: (context, index) {
              final viaje = viajes[index];
              return Card(
                child: ListTile(
                  title: Text('Destino: ${viaje.destino}'),
                  subtitle: Text(
                    'Alojamiento: ${viaje.alojamiento}\nActividades: ${viaje.actividades.join(", ")}',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
