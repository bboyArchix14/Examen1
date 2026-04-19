import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/gasto.dart';
import '../providers/gasto_provider.dart';

class PantallaRegistro extends StatefulWidget {
  const PantallaRegistro({super.key});

  @override
  State<PantallaRegistro> createState() => _PantallaRegistroState();
}

class _PantallaRegistroState extends State<PantallaRegistro> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _montoCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String? _categoriaSeleccionada;

  final List<String> _categorias = ["Alimentacion", "Transporte", "Entretenimiento", "Salud", "Otros"];

  void _enviarFormulario() {
    if (_formKey.currentState!.validate()) {
      final nuevoGasto = Gasto(
        nombre: _nombreCtrl.text,
        monto: double.parse(_montoCtrl.text),
        categoria: _categoriaSeleccionada!,
        descripcion: _descCtrl.text,
      );

      // Usamos read para ejecutar la acción de agregar
      context.read<GastoProvider>().agregarGasto(nuevoGasto);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registrar Gasto")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(labelText: "Nombre del Gasto"),
                validator: (value) => (value == null || value.length < 3) ? "Mínimo 3 caracteres" : null,
              ),
              TextFormField(
                controller: _montoCtrl,
                decoration: const InputDecoration(labelText: "Monto (S/.)"),
                keyboardType: TextInputType.number,
                validator: (value) {
                  final n = double.tryParse(value ?? '');
                  return (n == null || n <= 0) ? "Ingrese un monto mayor a 0" : null;
                },
              ),
              DropdownButtonFormField<String>(
                value: _categoriaSeleccionada,
                items: _categorias.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _categoriaSeleccionada = val),
                decoration: const InputDecoration(labelText: "Categoría"),
                validator: (val) => val == null ? "Seleccione una categoría" : null,
              ),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(labelText: "Descripción (Opcional)"),
                maxLength: 100,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _enviarFormulario, child: const Text("Guardar")),
            ],
          ),
        ),
      ),
    );
  }
}