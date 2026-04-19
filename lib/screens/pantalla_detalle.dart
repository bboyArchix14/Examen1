import 'package:flutter/material.dart';
import '../models/gasto.dart';

class PantallaDetalle extends StatelessWidget {
  const PantallaDetalle({super.key});

  @override
  Widget build(BuildContext context) {
    // Recibimos el objeto mediante los argumentos de la ruta
    final gasto = ModalRoute.of(context)!.settings.arguments as Gasto;

    return Scaffold(
      appBar: AppBar(title: const Text("Detalles del Gasto")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nombre: ${gasto.nombre}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Text("Monto: S/. ${gasto.monto}", style: const TextStyle(fontSize: 18, color: Colors.green)),
            Text("Categoría: ${gasto.categoria}"),
            Text("Fecha: ${gasto.fechaRegistro.toString().substring(0, 16)}"),
            const SizedBox(height: 20),
            const Text("Descripción:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(gasto.descripcion.isEmpty ? "Sin descripción adicional" : gasto.descripcion),
          ],
        ),
      ),
    );
  }
}