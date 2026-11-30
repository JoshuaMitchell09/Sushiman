# Actividad Perusall EA-PER-01 — Reto 1: Calculadora de áreas

**Estudiante:** Joshua Mitchell Navarro
**Curso:** SC-703 Programación para Dispositivos Móviles (Universidad Fidélitas)
**Proyecto FlutterFlow:** Sushiman
**Rama de trabajo:** `perusall-calculadora-areas`

> Este documento corresponde solo a la actividad de Perusall. La Práctica de clase 3
> tiene su propia documentación en `docs/PRACTICA_CLASE3.md` y no se modificó.

## 1. Reto asignado

Reto n.º 1: *"Componente para calcular las áreas de cuadrado, círculo, rectángulo y
triángulo"*.

## 2. Qué se implementó

| Elemento | Tipo en FlutterFlow | Archivo |
|---|---|---|
| `calcularAreaCuadrado(double? lado)` | Custom Function | `lib/flutter_flow/custom_functions.dart` |
| `calcularAreaCirculo(double? radio)` | Custom Function | `lib/flutter_flow/custom_functions.dart` |
| `calcularAreaRectangulo(double? base, double? altura)` | Custom Function | `lib/flutter_flow/custom_functions.dart` |
| `calcularAreaTriangulo(double? base, double? altura)` | Custom Function | `lib/flutter_flow/custom_functions.dart` |
| `CalculadoraAreas` (parámetros `width`, `height`) | Custom Widget | `lib/custom_code/widgets/calculadora_areas.dart` |

Las cuatro funciones retornan `double?`: devuelven `null` si el dato falta, no es un
número finito, es negativo o es cero. El widget solo se encarga de la interfaz y de
los mensajes; el cálculo vive en las Custom Functions, así se pueden reutilizar en
otras pantallas o acciones.

No se agregó ninguna dependencia nueva (solo `dart:math` y Material).

## 3. Fórmulas

| Figura | Datos | Fórmula |
|---|---|---|
| Cuadrado | lado | A = lado × lado |
| Círculo | radio | A = π × radio² |
| Rectángulo | base, altura | A = base × altura |
| Triángulo | base, altura | A = (base × altura) / 2 |

π se toma de `math.pi` (3.141592653589793).

## 4. Interfaz

- Título **Calculadora de áreas**.
- Selector de figura con 4 chips (Cuadrado, Círculo, Rectángulo, Triángulo).
- Campos numéricos que cambian según la figura (lado / radio / base y altura).
- Selector de unidad (cm, m, mm, u); el resultado se muestra en unidades cuadradas
  (por ejemplo `16.00 cm²`).
- Botón **Calcular** y botón **Limpiar**.
- Tarjeta de resultado con el área (2 decimales) y la **fórmula utilizada**, con
  los valores sustituidos.
- Colores del tema de Sushiman (`primary`, `secondaryBackground`, `alternate`,
  `error`…), por lo que respeta el modo claro u oscuro del proyecto.
- Contenido con scroll, botones y chips que se acomodan al ancho del celular.

## 5. Validaciones

| Caso | Comportamiento |
|---|---|
| Campo vacío | "‹Campo›: este campo es obligatorio." |
| Letras u otros caracteres (`abc`, `4a`, `1e3`) | "‹Campo›: ingresá solo números." |
| Número negativo | "‹Campo›: no puede ser negativo." |
| Cero | "‹Campo›: debe ser mayor que cero." |
| Decimales | Se aceptan con punto o con coma (`2.5` o `2,5`). |
| Cambio de figura | Se limpian los campos, los errores y el resultado. |
| Cambio de unidad | Se borra el resultado para no mostrar una unidad equivocada. |
| Limpiar | Borra campos, errores y resultado. |

## 6. Instalación en FlutterFlow

1. Abrir el proyecto **Sushiman** → **Custom Code**.
2. Crear las 4 **Custom Functions** con tipo de retorno `Double` (nullable) y
   argumentos `Double` (nullable): `lado`; `radio`; `base` y `altura`; `base` y
   `altura`. Pegar el cuerpo de cada función desde
   `lib/flutter_flow/custom_functions.dart` (entre las marcas
   `MODIFY CODE ONLY BELOW/ABOVE THIS LINE`).
3. Crear el **Custom Widget** `CalculadoraAreas` (parámetros Width y Height) y
   pegar el código que va después de `// DO NOT REMOVE OR MODIFY THE CODE ABOVE!`
   en `lib/custom_code/widgets/calculadora_areas.dart`.
4. Guardar y compilar el widget (**Preview widget → Compile**).
5. En la página donde se quiera usar: Widget Palette → **Custom Code Widgets** →
   `CalculadoraAreas`. Poner Width en *infinity* y Height según el espacio
   disponible (o dentro de un `Expanded`).

## 7. Uso

1. Elegir la figura.
2. (Opcional) Elegir la unidad.
3. Escribir las medidas y presionar **Calcular** (o Enter en el teclado).
4. Leer el área y la fórmula. **Limpiar** deja el formulario en blanco.

## 8. Pruebas

Ver la sección "Resultados de pruebas" (se completa con lo ejecutado realmente).

## 9. Registro de cambios en GitHub

Ver la sección "Commits" al final.
