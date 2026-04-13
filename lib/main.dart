import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin/datatypes/node_types.dart';
import 'package:ar_flutter_plugin/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_location_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:vector_math/vector_math_64.dart' as vector;

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SensorARApp(),
  ));
}

class SensorARApp extends StatefulWidget {
  const SensorARApp({super.key});

  @override
  State<SensorARApp> createState() => _SensorARAppState();
}

class _SensorARAppState extends State<SensorARApp> {
  // Controladores de AR
  ARSessionManager? arSessionManager;
  ARObjectManager? arObjectManager;

  // Datos del Sensor (Se actualizarán cada 5 segundos)
  double temperatura = 24.5;
  double humedad = 60.0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    // REQUERIMIENTO: Consultar datos cada 5 segundos
    timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      obtenerDatosDeAPI();
    });
  }

  @override
  void dispose() {
    timer?.cancel(); // Detener el timer al cerrar la app
    arSessionManager?.dispose();
    super.dispose();
  }

  // Simulación de petición HTTP a API REST
  void obtenerDatosDeAPI() {
    setState(() {
      // Aquí simulamos que los datos cambian ligeramente
      temperatura = 20.0 + (DateTime.now().second % 15);
      humedad = 50.0 + (DateTime.now().second % 10);
    });
    print("Datos actualizados: T: $temperatura, H: $humedad");
  }

  void onARViewCreated(
      ARSessionManager arSessionManager,
      ARObjectManager arObjectManager,
      ARAnchorManager arAnchorManager,
      ARLocationManager arLocationManager) {
    this.arSessionManager = arSessionManager;
    this.arObjectManager = arObjectManager;

    this.arSessionManager!.onInitialize(
          showFeaturePoints: false,
          showPlanes: true, // Esto ayuda a detectar el suelo/mesas
          customPlaneTexturePath: "assets/triangle.png",
          showWorldOrigin: false,
        );
    this.arObjectManager!.onInitialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Sensores AR'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Stack(
        children: [
          // 1. Capa de Fondo: Cámara AR
          ARView(onARViewCreated: onARViewCreated),
          
          // 2. Capa Superior: Panel de información (UI Flotante)
          Center(
            child: Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.7),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.cyanAccent, width: 2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "MONITOREO EN TIEMPO REAL",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  const Divider(color: Colors.cyanAccent),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSensorData("TEMP", "${temperatura.toStringAsFixed(1)}°C", Icons.thermostat, Colors.orange),
                      _buildSensorData("HUM", "${humedad.toStringAsFixed(1)}%", Icons.water_drop, Colors.blue),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: obtenerDatosDeAPI, // Botón para actualización manual
                    icon: const Icon(Icons.refresh),
                    label: const Text("ACTUALIZAR AHORA"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan),
                  ),
                  const Text(
                    "Próxima actualización en 5s...",
                    style: TextStyle(color: Colors.white54, fontSize: 10),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget auxiliar para mostrar cada sensor
  Widget _buildSensorData(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 40),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
