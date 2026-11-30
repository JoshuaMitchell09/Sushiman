import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';

// Actividad Perusall EA-PER-01 (SC-703) - Reto 1: calculadora de áreas.
// Cada función recibe las dimensiones como double? y retorna null cuando
// el dato falta, es negativo, es cero o no es un número finito. Así la
// lógica queda separada del widget y se puede reutilizar desde cualquier
// pantalla o acción de FlutterFlow.

double? calcularAreaCuadrado(double? lado) {
  /// MODIFY CODE ONLY BELOW THIS LINE

  // Área del cuadrado: A = lado × lado
  if (lado == null || !lado.isFinite || lado <= 0) {
    return null;
  }
  return lado * lado;

  /// MODIFY CODE ONLY ABOVE THIS LINE
}

double? calcularAreaCirculo(double? radio) {
  /// MODIFY CODE ONLY BELOW THIS LINE

  // Área del círculo: A = π × radio²
  if (radio == null || !radio.isFinite || radio <= 0) {
    return null;
  }
  return math.pi * radio * radio;

  /// MODIFY CODE ONLY ABOVE THIS LINE
}

double? calcularAreaRectangulo(
  double? base,
  double? altura,
) {
  /// MODIFY CODE ONLY BELOW THIS LINE

  // Área del rectángulo: A = base × altura
  if (base == null || altura == null) {
    return null;
  }
  if (!base.isFinite || !altura.isFinite || base <= 0 || altura <= 0) {
    return null;
  }
  return base * altura;

  /// MODIFY CODE ONLY ABOVE THIS LINE
}

double? calcularAreaTriangulo(
  double? base,
  double? altura,
) {
  /// MODIFY CODE ONLY BELOW THIS LINE

  // Área del triángulo: A = (base × altura) / 2
  if (base == null || altura == null) {
    return null;
  }
  if (!base.isFinite || !altura.isFinite || base <= 0 || altura <= 0) {
    return null;
  }
  return (base * altura) / 2;

  /// MODIFY CODE ONLY ABOVE THIS LINE
}
