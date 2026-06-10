# Apuntes examen Flutter — código real, copiar/pegar y adaptar

## 0. Crear e inicializar Firebase (consola + terminal)

1. Ir a https://console.firebase.google.com → **Crear proyecto** (el nombre da igual).
2. En la terminal del proyecto Flutter:
   ```
   dart pub global activate flutterfire_cli
   ```
3. Si al ejecutar `flutterfire` da error de "comando no reconocido", añadir esta carpeta al PATH (variables de entorno de usuario) y abrir una terminal nueva:
   ```
   C:\Users\<TU_USUARIO>\AppData\Local\Pub\Cache\bin
   ```
4. Configurar el proyecto con Firebase:
   ```
   flutterfire configure
   ```
   - Elegir el proyecto de Firebase creado en el paso 1.
   - Marcar al menos `android`.
   - Esto genera automáticamente `lib/firebase_options.dart`. **No tocarlo.**
5. Añadir a `pubspec.yaml` (ver sección 1) y ejecutar:
   ```
   flutter pub get
   ```
6. Si vas a usar **Firestore**: en la consola → **Firestore Database** → Crear base de datos.
   - Pestaña **Reglas** → pegar y publicar (modo prueba, sin restricciones):
   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /{document=**} {
         allow read, write: if true;
       }
     }
   }
   ```
   - Crear la colección y los documentos a mano (botón "Iniciar colección").
7. **Importante:** tras tocar `main.dart` para añadir Firebase, hacer **reinicio completo** de la app (no solo hot reload).

---

## 1. `pubspec.yaml`

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.6.0
  firebase_core: ^3.6.0
  cloud_firestore: ^5.4.0
```

---

## 2. `main.dart`

```dart
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:appnecesitoaprender/screens/ejercicio1.dart';
import 'package:appnecesitoaprender/screens/ejercicio2.dart';
import 'package:appnecesitoaprender/screens/ejercicio3.dart';
import 'package:appnecesitoaprender/screens/ejercicio4.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APP SALVA EXAMENES',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const MenuPantalla(),
        '/ejercicio1': (context) => const Ejercicio1(),
        '/ejercicio2': (context) => const Ejercicio2(),
        '/ejercicio3': (context) => const Ejercicio3(),
        '/ejercicio4': (context) => const Ejercicio4(),
      },
    );
  }
}

class MenuPantalla extends StatelessWidget {
  const MenuPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menú de ejercicios')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/ejercicio1'),
              child: const Text('Ejercicio 1 - JSON'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/ejercicio2'),
              child: const Text('Ejercicio 2 - JSON'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/ejercicio3'),
              child: const Text('Ejercicio 3 - Firestore'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/ejercicio4'),
              child: const Text('Ejercicio 4 - Firestore'),
            ),
          ],
        ),
      ),
    );
  }
}
```

> Si NO usas Firebase en el examen, quita las líneas `firebase_core`, `firebase_options.dart`, `Firebase.initializeApp` y deja `void main() => runApp(const MiApp());`.

---

## 3. JSON "lista de objetos" — `{"viajes": [ {...}, {...} ]}`

### `lib/models/viaje.dart`

```dart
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
```

> Cambia `destino`, `presupuesto`, `moneda`, `estimado` por los nombres reales del JSON. Si un campo no está anidado, sácalo directo de `json['campo']` sin pasar por el sub-Map.

### `lib/services/viaje_service.dart`

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:appnecesitoaprender/models/viaje.dart';

class ViajeService {
  Future<List<Viaje>> getViajes() async {
    final response = await http.get(
      Uri.parse('URL_DEL_JSON_AQUI'),
    );

    final data = jsonDecode(response.body);

    final List<dynamic> listaViajes = data['viajes']; // <- nombre de la lista en el JSON
    return listaViajes.map((item) => Viaje.fromJson(item)).toList();
  }
}
```

### `lib/screens/ejercicio1.dart`

```dart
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
      appBar: AppBar(title: const Text('TU NOMBRE AQUI')),
      body: FutureBuilder<List<Viaje>>(
        future: _viajes,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }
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
```

---

## 4. JSON "listas paralelas" — `{"destinos": [...], "alojamientos_nombre": [...], ...}`

### `lib/models/viaje2.dart`

```dart
class Viaje2 {
  final String destino;
  final String alojamiento;
  final List<String> actividades;

  Viaje2({
    required this.destino,
    required this.alojamiento,
    required this.actividades,
  });

  // Recibe el JSON completo + el índice del viaje, y saca esa posición de cada lista
  factory Viaje2.fromJson(Map<String, dynamic> json, int index) {
    final List<dynamic> actividadesViaje = json['actividades_nombres'][index];

    return Viaje2(
      destino: json['destinos'][index],
      alojamiento: json['alojamientos_nombre'][index],
      actividades: actividadesViaje.map((a) => a as String).toList(),
    );
  }
}
```

### `lib/services/viaje2_service.dart`

```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:appnecesitoaprender/models/viaje2.dart';

class Viaje2Service {
  Future<List<Viaje2>> getViajes() async {
    final response = await http.get(
      Uri.parse('URL_DEL_JSON_AQUI'),
    );

    final data = jsonDecode(response.body);

    // No hay lista "viajes": el número de viajes es el tamaño de "destinos"
    final List<dynamic> destinos = data['destinos'];

    return List.generate(
      destinos.length,
      (index) => Viaje2.fromJson(data, index),
    );
  }
}
```

### `lib/screens/ejercicio2.dart`

```dart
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
      appBar: AppBar(title: const Text('TU NOMBRE AQUI')),
      body: FutureBuilder<List<Viaje2>>(
        future: _viajes,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          }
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
```

---

## 5. Firestore — `lib/screens/ejercicio3.dart`

```dart
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Ejercicio3 extends StatelessWidget {
  const Ejercicio3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TU NOMBRE AQUI')),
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
              return Card(
                child: ListTile(
                  title: Text('${alumno['nombre']} - ${alumno['apellidos']}'),
                  subtitle: Text('Edad: ${alumno['edad']}'),
                ),
              );
            },
          );
        },
      ),
      // Botón para volver a la Pantalla 1 (lo pide el enunciado)
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: () => Navigator.pushReplacementNamed(context, '/ejercicio1'),
          child: const Text('Volver a Pantalla 1'),
        ),
      ),
    );
  }
}
```

> Cambia `'alumnos'` por el nombre real de la colección, y `nombre`/`apellidos`/`edad` por los campos reales.

---

## 6. JSON local (assets, sin internet)

`pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/datos.json
```

Código (en vez de `http.get`):
```dart
import 'package:flutter/services.dart' show rootBundle;

final String contenido = await rootBundle.loadString('assets/datos.json');
final data = jsonDecode(contenido);
```

El resto (modelo, `fromJson`, `FutureBuilder`) es igual que en las secciones 3 y 4.

---

## 7. Login con Firebase (si lo piden)

```dart
import 'package:firebase_auth/firebase_auth.dart';

try {
  final credenciales = await FirebaseAuth.instance.signInWithEmailAndPassword(
    email: email,
    password: password,
  );
} on FirebaseAuthException catch (e) {
  // e.code: 'user-not-found', 'wrong-password', etc.
}
```

- Registro: `FirebaseAuth.instance.createUserWithEmailAndPassword(email: ..., password: ...)`
- Cerrar sesión: `FirebaseAuth.instance.signOut()`
- Usuario actual: `FirebaseAuth.instance.currentUser` (null si no hay sesión)
- Recuerda añadir `firebase_auth: ^5.x.x` al `pubspec.yaml`.

---

## 8. Errores típicos a revisar

- **`hasError` SIEMPRE antes que `hasData`/`waiting`** — si no, los errores de permisos quedan ocultos (pantalla en blanco).
- **`Navigator.push`/`pushNamed`** no funciona si el `context` es el de `MiApp.build()` — usa el `context` del `build()` de cada pantalla, nunca el de `MaterialApp`.
- **`jsonDecode`**: `{}` → `Map<String, dynamic>`, `[]` → `List<dynamic>`.
- **Firestore "permission-denied"** → revisar Reglas en consola Firebase (sección 0, paso 6).
- Tras tocar `main.dart` (ej. añadir Firebase): **reinicio completo**, no solo hot reload.
- AppBar de la Pantalla 1 debe llevar **tu nombre real**, sin faltas de ortografía.
