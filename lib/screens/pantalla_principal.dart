import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/gasto_provider.dart';
import 'pantalla_registro.dart';
import 'pantalla_detalle.dart';

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    // Escuchamos los cambios del provider
    final provider = context.watch<GastoProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Control de Gastos UPeU")),
      body: Column(
        children: [
          // Resumen de Totales
          Card(
            margin: const EdgeInsets.all(12),
            color: Colors.blue.shade100,
            child: ListTile(
              title: const Text("Gasto Total Acumulado", textAlign: TextAlign.center),
              subtitle: Text("S/. ${provider.totalGeneral.toStringAsFixed(2)}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue)),
            ),
          ),
          // Lista de Gastos
          Expanded(
            child: provider.gastos.isEmpty
                ? const Center(child: Text("No hay gastos registrados todavía."))
                : ListView.builder(
              itemCount: provider.gastos.length,
              itemBuilder: (ctx, i) {
                final g = provider.gastos[i];
                return ListTile(
                  leading: const Icon(Icons.payment),
                  title: Text(g.nombre),
                  subtitle: Text(g.categoria),
                  trailing: Text("S/. ${g.monto}"),
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const PantallaDetalle(),
                          settings: RouteSettings(arguments: g) // Paso de argumentos
                      )
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PantallaRegistro())),
      ),
    );
  }
}