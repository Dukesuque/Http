import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Ejercicio3 extends StatelessWidget {
  const Ejercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ejercircio 3")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('alumnos').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }
          if (!snapshot.hasData) {
            return Container();
          }
          final docs = snapshot.data!.docs;
          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final alumno = docs[index];
              return ListTile(
                title: Text('${alumno['nombre']} ${" - "}${alumno['apellidos']}'),
                subtitle: Text('Edad: ${alumno['edad']}'),
              );
            },
          );
        },
      ),
    );
  }
}
