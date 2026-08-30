import 'dart:async';
import 'dart:io' show Platform;

import 'package:battery_plus/battery_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// Sesión 2 · Laboratorio
/// Muestra en una sola pantalla los conceptos de:
///  - Densidad de pantalla y píxeles lógicos (MediaQuery)
///  - Datos de hardware/SO (device_info_plus)
///  - Batería como recurso escaso (battery_plus)
///  - Sensores de movimiento con permisos (sensors_plus + permission_handler)
class HardwareScreen extends StatefulWidget {
  const HardwareScreen({super.key});

  @override
  State<HardwareScreen> createState() => _HardwareScreenState();
}

class _HardwareScreenState extends State<HardwareScreen> {
  // ---------- Batería ----------
  final Battery _battery = Battery();
  int? _batteryLevel;
  BatteryState _batteryState = BatteryState.unknown;
  StreamSubscription<BatteryState>? _batterySub;

  // ---------- Info de dispositivo ----------
  String _deviceSummary = 'Cargando…';

  // ---------- Sensores ----------
  StreamSubscription<AccelerometerEvent>? _accelSub;
  StreamSubscription<GyroscopeEvent>? _gyroSub;
  AccelerometerEvent? _accel;
  GyroscopeEvent? _gyro;
  bool _sensoresActivos = false;
  String _permisoEstado = 'No solicitado';

  @override
  void initState() {
    super.initState();
    _cargarBateria();
    _cargarDeviceInfo();
  }

  Future<void> _cargarBateria() async {
    final nivel = await _battery.batteryLevel;
    setState(() => _batteryLevel = nivel);
    _batterySub = _battery.onBatteryStateChanged.listen((state) {
      setState(() => _batteryState = state);
    });
  }

  Future<void> _cargarDeviceInfo() async {
    final plugin = DeviceInfoPlugin();
    try {
      if (kIsWeb) {
        final info = await plugin.webBrowserInfo;
        setState(() => _deviceSummary =
            'Navegador: ${info.browserName.name}\nPlataforma: ${info.platform ?? "desconocida"}');
      } else if (Platform.isAndroid) {
        final info = await plugin.androidInfo;
        setState(() => _deviceSummary =
            'Modelo: ${info.model}\nFabricante: ${info.manufacturer}\n'
            'Android SDK: ${info.version.sdkInt}\n'
            'Es físico: ${info.isPhysicalDevice ? "sí" : "emulador"}');
      } else if (Platform.isIOS) {
        final info = await plugin.iosInfo;
        setState(() => _deviceSummary =
            'Modelo: ${info.utsname.machine}\niOS: ${info.systemVersion}\n'
            'Es físico: ${info.isPhysicalDevice ? "sí" : "simulador"}');
      } else {
        setState(() => _deviceSummary = 'Plataforma de escritorio: ${Platform.operatingSystem}');
      }
    } catch (e) {
      setState(() => _deviceSummary = 'No se pudo leer device_info: $e');
    }
  }

  Future<void> _toggleSensores() async {
    if (_sensoresActivos) {
      await _accelSub?.cancel();
      await _gyroSub?.cancel();
      setState(() {
        _sensoresActivos = false;
        _accel = null;
        _gyro = null;
      });
      return;
    }

    // Patrón de permisos: en Android 10+ se requiere ACTIVITY_RECOGNITION
    // para varios sensores de movimiento/actividad.
    if (!kIsWeb && Platform.isAndroid) {
      final status = await Permission.activityRecognition.request();
      setState(() => _permisoEstado = status.isGranted ? 'Concedido' : 'Denegado');
      if (!status.isGranted) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Permiso de actividad física denegado')),
        );
        return;
      }
    } else {
      setState(() => _permisoEstado = 'No aplica en esta plataforma');
    }

    _accelSub = accelerometerEventStream().listen((e) {
      setState(() => _accel = e);
    });
    _gyroSub = gyroscopeEventStream().listen((e) {
      setState(() => _gyro = e);
    });
    setState(() => _sensoresActivos = true);
  }

  @override
  void dispose() {
    _batterySub?.cancel();
    _accelSub?.cancel();
    _gyroSub?.cancel();
    super.dispose();
  }

  String _claseAncho(double width) {
    if (width < 600) return 'Compacto (< 600dp)';
    if (width < 840) return 'Medio (600–840dp)';
    return 'Expandido (> 840dp)';
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Hardware y sensores')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Seccion(
            titulo: 'Pantalla y píxeles lógicos',
            icono: Icons.aspect_ratio,
            hijos: [
              Text('Ancho lógico: ${mq.size.width.toStringAsFixed(0)} dp'),
              Text('Alto lógico: ${mq.size.height.toStringAsFixed(0)} dp'),
              Text('Densidad (devicePixelRatio): ${mq.devicePixelRatio}'),
              Text('Clase de tamaño (Material 3): ${_claseAncho(mq.size.width)}'),
              Text('Orientación: ${mq.orientation.name}'),
            ],
          ),
          const SizedBox(height: 12),
          _Seccion(
            titulo: 'Dispositivo',
            icono: Icons.smartphone,
            hijos: [Text(_deviceSummary)],
          ),
          const SizedBox(height: 12),
          _Seccion(
            titulo: 'Batería (recurso escaso)',
            icono: Icons.battery_charging_full,
            hijos: [
              Text('Nivel: ${_batteryLevel != null ? "$_batteryLevel%" : "…"}'),
              Text('Estado: ${_batteryState.name}'),
              TextButton.icon(
                onPressed: _cargarBateria,
                icon: const Icon(Icons.refresh),
                label: const Text('Actualizar'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _Seccion(
            titulo: 'Sensores de movimiento',
            icono: Icons.sensors,
            hijos: [
              Text('Permiso: $_permisoEstado'),
              const SizedBox(height: 8),
              Text(_accel == null
                  ? 'Acelerómetro: sin datos'
                  : 'Acelerómetro (m/s²): x=${_accel!.x.toStringAsFixed(2)} '
                      'y=${_accel!.y.toStringAsFixed(2)} z=${_accel!.z.toStringAsFixed(2)}'),
              Text(_gyro == null
                  ? 'Giroscopio: sin datos'
                  : 'Giroscopio (rad/s): x=${_gyro!.x.toStringAsFixed(2)} '
                      'y=${_gyro!.y.toStringAsFixed(2)} z=${_gyro!.z.toStringAsFixed(2)}'),
              const SizedBox(height: 8),
              FilledButton.icon(
                onPressed: _toggleSensores,
                icon: Icon(_sensoresActivos ? Icons.stop : Icons.play_arrow),
                label: Text(_sensoresActivos ? 'Detener lectura' : 'Iniciar lectura'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Seccion extends StatelessWidget {
  final String titulo;
  final IconData icono;
  final List<Widget> hijos;

  const _Seccion({required this.titulo, required this.icono, required this.hijos});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icono, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(titulo, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            ...hijos,
          ],
        ),
      ),
    );
  }
}
