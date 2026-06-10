import 'package:flutter/material.dart';
import 'package:appnecesitoaprender/models/viaje.dart';
import 'package:appnecesitoaprender/services/viaje_service.dart';

class Ejercicio1 extends StatefulWidget {
  const Ejercicio1({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _Ejercicio1State createState() => _Ejercicio1State();
}

class _Ejercicio1State extends State<Ejercicio1> {
  late Future<List<Viaje>> _viajes;

  @override
  void initState() {
    super.initState();
    _viajes = ViajeService().getViajes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ejericio 1 - JSON')),
      body: FutureBuilder<List<Viaje>>(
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
                  subtitle: Text('Presupuesto: ${viaje.presupuesto} ${viaje.moneda}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
