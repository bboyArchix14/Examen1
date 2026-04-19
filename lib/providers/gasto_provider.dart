import 'package:flutter/material.dart';
import '../models/gasto.dart';

class GastoProvider extends ChangeNotifier {
  final List<Gasto> _gastos = [];

  List<Gasto> get gastos => _gastos;

  // Cálculo del total general para la cabecera
  double get totalGeneral => _gastos.fold(0, (sum, item) => sum + item.monto);

  // Lógica para totales por categoría (Requerimiento del examen)
  double totalPorCategoria(String cat) {
    return _gastos
        .where((g) => g.categoria == cat)
        .fold(0, (sum, item) => sum + item.monto);
  }

  void agregarGasto(Gasto gasto) {
    _gastos.add(gasto);
    notifyListeners(); // Esto "avisa" a las pantallas que deben redibujarse
  }
}