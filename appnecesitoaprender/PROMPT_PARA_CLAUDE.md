Soy un estudiante de 2DAM haciendo un examen práctico de Flutter (HTTP+JSON y/o Firebase Firestore), con tiempo limitado. Te paso mi proyecto Flutter actual como contexto. NO empieces desde cero ni cambies la arquitectura: sigue exactamente mis convenciones, que son estas:

## Estructura de carpetas
- `lib/main.dart`: `MiApp` (MaterialApp con rutas) + `MenuPantalla`. Usa `routes: {...}` con nombres tipo `/ejercicioN`.
- `lib/models/`: una clase por archivo, nombre en minúsculas (ej. `viaje.dart` → clase `Viaje`).
- `lib/services/`: una clase `<Modelo>Service` por archivo (ej. `viaje_service.dart` → `ViajeService`), con un método `Future<List<...>> getViajes()` (o nombre similar) que hace `http.get` + `jsonDecode`.
- `lib/screens/`: una pantalla por archivo, `EjercicioN` (ej. `ejercicio1.dart` → `Ejercicio1`).

## Patrón JSON "lista de objetos" (`{"clave": [ {...}, {...} ]}`)
- Modelo: clase con campos `final`, constructor `required this.x`, y `factory NombreModelo.fromJson(Map<String, dynamic> json)`. Si un campo está anidado (es otro Map), primero se extrae a una variable `final Map<String, dynamic> sub = json['sub'];` y luego se leen sus claves.
- Service: `http.get(Uri.parse(url))` → `jsonDecode(response.body)` → `data['clave']` como `List<dynamic>` → `.map((item) => Modelo.fromJson(item)).toList()`.
- Pantalla: `StatefulWidget`, campo `late Future<List<Modelo>> _datos;`, en `initState()` se asigna llamando al service, y en `build()` un `FutureBuilder<List<Modelo>>` con:
  ```dart
  if (snapshot.hasError) { return Text('Error: ${snapshot.error}'); }
  if (snapshot.connectionState == ConnectionState.waiting) { return Container(); }
  ```
  y luego `ListView.builder` con `Card(child: ListTile(title: ..., subtitle: ...))` por elemento.

## Patrón JSON "listas paralelas" (`{"campo1": [...], "campo2": [...], ...}`, sin lista de objetos)
- Modelo: `factory NombreModelo.fromJson(Map<String, dynamic> json, int index)` — recibe el JSON COMPLETO + un índice, y saca `json['campo'][index]` de cada lista relevante.
- Service: coge cualquier lista del JSON para saber la longitud (`final List<dynamic> base = data['algunaLista'];`) y usa `List.generate(base.length, (i) => Modelo.fromJson(data, i))`.
- Pantalla: igual que el patrón anterior.

## Patrón Firestore (sin modelo, directo)
- `StreamBuilder<QuerySnapshot>` con `stream: FirebaseFirestore.instance.collection('NOMBRE').snapshots()`.
- Mismo orden de checks: `hasError` → `!hasData` → `Container()` → `ListView.builder` con `docs[index]['campo']`.
- Si lo pide el enunciado, botón abajo (`bottomNavigationBar`) con `Navigator.pushReplacementNamed(context, '/ejercicioX')` para volver a la Pantalla 1.

## Estilo general
- Simplicidad: `Container()` para el estado "cargando" (no `CircularProgressIndicator` salvo que se pida).
- `Card` + `ListTile` (title/subtitle) como widget de cada elemento, no estructuras más complejas salvo que el enunciado lo requiera.
- Nombres descriptivos, comentarios breves solo donde aporten (el examen penaliza la falta total de comentarios).
- AppBar de la Pantalla 1 con mi nombre real, sin faltas.
- `main.dart` con Firebase: `WidgetsFlutterBinding.ensureInitialized()` + `await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)` antes de `runApp`.

## Lo que necesito ahora
[Aquí describe el ejercicio nuevo: enunciado completo, URL del JSON o nombre/campos de la colección Firestore, y qué pantalla/archivo es]

Genera directamente el código (modelo + service + pantalla, lo que corresponda) siguiendo TODO lo anterior, listo para copiar y pegar, cambiando solo lo mínimo necesario para este enunciado.
