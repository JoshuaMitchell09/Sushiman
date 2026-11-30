// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

/// Actividad Perusall EA-PER-01 (SC-703) - Reto 1.
/// Componente reutilizable para calcular el área de un cuadrado, un
/// círculo, un rectángulo o un triángulo. Usa las Custom Functions
/// calcularAreaCuadrado, calcularAreaCirculo, calcularAreaRectangulo y
/// calcularAreaTriangulo, y los colores del tema de Sushiman.
class CalculadoraAreas extends StatefulWidget {
  const CalculadoraAreas({
    super.key,
    this.width,
    this.height,
    this.unidad,
  });

  final double? width;
  final double? height;

  /// Unidad de longitud inicial (por ejemplo "cm" o "m"). Por defecto "cm".
  final String? unidad;

  @override
  State<CalculadoraAreas> createState() => _CalculadoraAreasState();
}

enum _Figura { cuadrado, circulo, rectangulo, triangulo }

class _Campo {
  const _Campo(this.id, this.etiqueta);
  final String id;
  final String etiqueta;
}

class _CalculadoraAreasState extends State<CalculadoraAreas> {
  static const List<String> _unidades = ['cm', 'm', 'mm', 'u'];

  // Solo dígitos, con un separador decimal opcional (punto o coma) y un
  // signo menos opcional, para poder avisar de forma clara si es negativo.
  static final RegExp _formatoNumero = RegExp(r'^-?(\d+([.,]\d*)?|[.,]\d+)$');

  _Figura _figura = _Figura.cuadrado;
  late String _unidad;

  final Map<String, TextEditingController> _controladores = {
    'lado': TextEditingController(),
    'radio': TextEditingController(),
    'base': TextEditingController(),
    'altura': TextEditingController(),
  };
  final Map<String, String?> _errores = {};

  double? _resultado;
  String? _formula;

  @override
  void initState() {
    super.initState();
    final inicial = widget.unidad?.trim();
    _unidad = (inicial == null || inicial.isEmpty) ? 'cm' : inicial;
  }

  @override
  void dispose() {
    for (final c in _controladores.values) {
      c.dispose();
    }
    super.dispose();
  }

  String _nombre(_Figura f) {
    switch (f) {
      case _Figura.cuadrado:
        return 'Cuadrado';
      case _Figura.circulo:
        return 'Círculo';
      case _Figura.rectangulo:
        return 'Rectángulo';
      case _Figura.triangulo:
        return 'Triángulo';
    }
  }

  IconData _icono(_Figura f) {
    switch (f) {
      case _Figura.cuadrado:
        return Icons.crop_square_rounded;
      case _Figura.circulo:
        return Icons.circle_outlined;
      case _Figura.rectangulo:
        return Icons.crop_landscape_rounded;
      case _Figura.triangulo:
        return Icons.change_history_rounded;
    }
  }

  String _formulaGeneral(_Figura f) {
    switch (f) {
      case _Figura.cuadrado:
        return 'A = lado × lado';
      case _Figura.circulo:
        return 'A = π × radio²';
      case _Figura.rectangulo:
        return 'A = base × altura';
      case _Figura.triangulo:
        return 'A = (base × altura) / 2';
    }
  }

  List<_Campo> _campos(_Figura f) {
    switch (f) {
      case _Figura.cuadrado:
        return const [_Campo('lado', 'Lado')];
      case _Figura.circulo:
        return const [_Campo('radio', 'Radio')];
      case _Figura.rectangulo:
      case _Figura.triangulo:
        return const [_Campo('base', 'Base'), _Campo('altura', 'Altura')];
    }
  }

  /// Valida un campo. Retorna el número o null (y guarda el mensaje de error).
  double? _leer(_Campo campo) {
    final texto = _controladores[campo.id]!.text.trim();
    if (texto.isEmpty) {
      _errores[campo.id] = '${campo.etiqueta}: este campo es obligatorio.';
      return null;
    }
    if (!_formatoNumero.hasMatch(texto)) {
      _errores[campo.id] = '${campo.etiqueta}: ingresá solo números.';
      return null;
    }
    final valor = double.tryParse(texto.replaceAll(',', '.'));
    if (valor == null || !valor.isFinite) {
      _errores[campo.id] = '${campo.etiqueta}: ingresá un número válido.';
      return null;
    }
    if (valor < 0) {
      _errores[campo.id] = '${campo.etiqueta}: no puede ser negativo.';
      return null;
    }
    if (valor == 0) {
      _errores[campo.id] = '${campo.etiqueta}: debe ser mayor que cero.';
      return null;
    }
    _errores[campo.id] = null;
    return valor;
  }

  String _f2(double v) => v.toStringAsFixed(2);

  void _calcular() {
    FocusScope.of(context).unfocus();
    final campos = _campos(_figura);
    final valores = <String, double?>{};
    for (final campo in campos) {
      valores[campo.id] = _leer(campo);
    }

    double? area;
    String? detalle;
    if (valores.values.every((v) => v != null)) {
      switch (_figura) {
        case _Figura.cuadrado:
          final l = valores['lado']!;
          area = calcularAreaCuadrado(l);
          detalle = 'A = ${_f2(l)} × ${_f2(l)}';
          break;
        case _Figura.circulo:
          final r = valores['radio']!;
          area = calcularAreaCirculo(r);
          detalle = 'A = π × ${_f2(r)}²';
          break;
        case _Figura.rectangulo:
          final b = valores['base']!;
          final h = valores['altura']!;
          area = calcularAreaRectangulo(b, h);
          detalle = 'A = ${_f2(b)} × ${_f2(h)}';
          break;
        case _Figura.triangulo:
          final b = valores['base']!;
          final h = valores['altura']!;
          area = calcularAreaTriangulo(b, h);
          detalle = 'A = (${_f2(b)} × ${_f2(h)}) / 2';
          break;
      }
    }

    setState(() {
      _resultado = area;
      _formula = area == null
          ? null
          : '${_formulaGeneral(_figura)}\n$detalle = ${_f2(area)} $_unidad²';
    });
  }

  void _limpiar({bool limpiarCampos = true}) {
    setState(() {
      if (limpiarCampos) {
        for (final c in _controladores.values) {
          c.clear();
        }
      }
      _errores.clear();
      _resultado = null;
      _formula = null;
    });
  }

  void _cambiarFigura(_Figura f) {
    if (f == _figura) return;
    _limpiar();
    setState(() => _figura = f);
  }

  @override
  Widget build(BuildContext context) {
    final tema = FlutterFlowTheme.of(context);

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: tema.secondaryBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            blurRadius: 12,
            color: Color(0x14000000),
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: tema.primary.withAlpha(31),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.calculate_rounded,
                      color: tema.primary, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Calculadora de áreas',
                    style: tema.headlineSmall.copyWith(
                      color: tema.primaryText,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text('Figura geométrica',
                style: tema.labelLarge.copyWith(
                  color: tema.secondaryText,
                  letterSpacing: 0,
                )),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _Figura.values.map((f) {
                final seleccionada = f == _figura;
                return ChoiceChip(
                  key: ValueKey('figura_${f.name}'),
                  avatar: Icon(
                    _icono(f),
                    size: 18,
                    color: seleccionada ? Colors.white : tema.primary,
                  ),
                  label: Text(_nombre(f)),
                  selected: seleccionada,
                  showCheckmark: false,
                  onSelected: (_) => _cambiarFigura(f),
                  selectedColor: tema.primary,
                  backgroundColor: tema.primaryBackground,
                  side: BorderSide(
                      color: seleccionada ? tema.primary : tema.alternate),
                  labelStyle: TextStyle(
                    color: seleccionada ? Colors.white : tema.primaryText,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _formulaGeneral(_figura),
                    style: tema.bodyMedium.copyWith(
                      color: tema.secondaryText,
                      fontStyle: FontStyle.italic,
                      letterSpacing: 0,
                    ),
                  ),
                ),
                DropdownButton<String>(
                  value: _unidades.contains(_unidad) ? _unidad : null,
                  hint: Text(_unidad),
                  underline: const SizedBox.shrink(),
                  items: _unidades
                      .map((u) => DropdownMenuItem(
                          value: u, child: Text('Unidad: $u')))
                      .toList(),
                  onChanged: (u) {
                    if (u == null) return;
                    setState(() {
                      _unidad = u;
                      _resultado = null;
                      _formula = null;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._campos(_figura).map((campo) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextField(
                    key: ValueKey('campo_${campo.id}'),
                    controller: _controladores[campo.id],
                    keyboardType: const TextInputType.numberWithOptions(
                        decimal: true, signed: true),
                    textInputAction: TextInputAction.next,
                    onChanged: (_) {
                      if (_errores[campo.id] != null) {
                        setState(() => _errores[campo.id] = null);
                      }
                    },
                    onSubmitted: (_) => _calcular(),
                    decoration: InputDecoration(
                      labelText: '${campo.etiqueta} ($_unidad)',
                      hintText: 'Ej.: 4 o 2.5',
                      errorText: _errores[campo.id],
                      errorMaxLines: 2,
                      filled: true,
                      fillColor: tema.primaryBackground,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: tema.alternate),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: tema.primary, width: 2),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: tema.error),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: tema.error, width: 2),
                      ),
                    ),
                  ),
                )),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    key: const ValueKey('boton_calcular'),
                    onPressed: _calcular,
                    icon: const Icon(Icons.calculate_outlined),
                    label: const Text('Calcular'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: tema.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    key: const ValueKey('boton_limpiar'),
                    onPressed: () => _limpiar(),
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Limpiar'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: tema.primary,
                      side: BorderSide(color: tema.primary),
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _resultado == null
                  ? Text(
                      'Ingresá las medidas y presioná Calcular.',
                      key: const ValueKey('sin_resultado'),
                      textAlign: TextAlign.center,
                      style: tema.bodyMedium.copyWith(
                        color: tema.secondaryText,
                        letterSpacing: 0,
                      ),
                    )
                  : Container(
                      key: const ValueKey('con_resultado'),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: tema.primary.withAlpha(20),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: tema.primary.withAlpha(89)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Área del ${_nombre(_figura).toLowerCase()}',
                              style: tema.labelLarge.copyWith(
                                color: tema.secondaryText,
                                letterSpacing: 0,
                              )),
                          const SizedBox(height: 4),
                          Text(
                            '${_f2(_resultado!)} $_unidad²',
                            style: tema.headlineSmall.copyWith(
                              color: tema.primary,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text('Fórmula utilizada:',
                              style: tema.labelLarge.copyWith(
                                color: tema.secondaryText,
                                letterSpacing: 0,
                              )),
                          Text(
                            _formula ?? '',
                            style: tema.bodyMedium.copyWith(
                              color: tema.primaryText,
                              letterSpacing: 0,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
