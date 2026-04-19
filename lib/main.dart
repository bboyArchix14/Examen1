import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <--- ESTA ES LA LÍNEA QUE TE FALTA
import 'providers/gasto_provider.dart';
import 'screens/pantalla_principal.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GastoProvider(),
      child: const MaterialApp(
        title: 'Control de Gastos',
        home: PantallaPrincipal(),
      ),
    ),
  );
}