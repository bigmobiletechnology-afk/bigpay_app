import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/iphone_models.dart';
import '../tablas/tabla_condiciones.dart';
import '../utils/motor_evaluacion.dart';
import '../utils/formato_precio.dart';

class EvaluacionPage extends StatefulWidget {
  const EvaluacionPage({super.key});

  @override
  State<EvaluacionPage> createState() => _EvaluacionPageState();
}

class _EvaluacionPageState extends State<EvaluacionPage> {

  String? modeloSeleccionado;

  Map<String, String> seleccion = {};
  Map<String, double> factores = {};

  double precioCatalogo = 0;
  double ofertaBigPay = 0;
  double factorTotal = 0;

  @override
  void initState() {
    super.initState();

    tablaCondiciones.forEach((categoria, opciones) {
      final primeraCondicion = opciones.keys.first;

      seleccion[categoria] = primeraCondicion;
      factores[categoria] = opciones[primeraCondicion]!;
    });

    seleccion["MARGEN DE GANANCIA"] = "GAMA ALTA";
    factores["MARGEN DE GANANCIA"] =
        tablaCondiciones["MARGEN DE GANANCIA"]?["GAMA ALTA"] ?? 0.89;
  }

  void reiniciarEvaluacion() {
    setState(() {

      modeloSeleccionado = null;
      precioCatalogo = 0;
      ofertaBigPay = 0;
      factorTotal = 0;

      seleccion.clear();
      factores.clear();

      tablaCondiciones.forEach((categoria, opciones) {

        final primeraCondicion = opciones.keys.first;

        seleccion[categoria] = primeraCondicion;
        factores[categoria] = opciones[primeraCondicion]!;
      });
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.darkGreen,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.payments, color: Colors.white),
            SizedBox(width: 10),
            Text(
              "BigPay",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(

          child: Column(
            children: [

              /// BUSCAR MODELO

              Autocomplete<String>(
                onSelected: (String selection) {
                  setState(() {
                    modeloSeleccionado = selection;
                  });
                },

                optionsBuilder: (TextEditingValue textEditingValue) {

                  if (textEditingValue.text.isEmpty) {
                    return const Iterable<String>.empty();
                  }

                  return iphoneModels.where((model) =>
                      model.toLowerCase().contains(
                          textEditingValue.text.toLowerCase()));
                },

                fieldViewBuilder:
                    (context, controller, focusNode, onEditingComplete) {

                  return SizedBox(
                    height: 60,
                    child: TextField(
                      controller: controller,
                      focusNode: focusNode,
                      decoration: const InputDecoration(
                        labelText: "Buscar modelo de iPhone",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              /// PRECIO CATALOGO

              TextField(
                decoration: const InputDecoration(
                  labelText: "Precio catálogo",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  precioCatalogo = double.tryParse(value) ?? 0;
                  setState(() {});
                },
              ),

              const SizedBox(height: 20),

              /// CONDICIONES

              ...tablaCondiciones.keys.map((categoria) {

                var opciones = tablaCondiciones[categoria]!;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),

                  child: DropdownButtonFormField<String>(

                    isExpanded: true,

                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),

                    value: seleccion[categoria],

                    items: opciones.keys.map((condicion) {

                      return DropdownMenuItem(
                        value: condicion,
                        child: Text(condicion),
                      );

                    }).toList(),

                    onChanged: (value) {

                      setState(() {

                        seleccion[categoria] = value!;
                        factores[categoria] = opciones[value]!;

                      });

                    },
                  ),
                );

              }),

              const SizedBox(height: 20),

              /// BOTON CALCULAR

              ElevatedButton(

                onPressed: () {

                  setState(() {

                    factorTotal = calcularFactorEvaluacion(factores);
                    ofertaBigPay = precioCatalogo * factorTotal;

                  });

                },

                child: const Text("CALCULAR OFERTA"),
              ),

              const SizedBox(height: 20),

              /// RESULTADO

              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(25),

                  child: Column(
                    children: [

                      const Text(
                        "OFERTA BIGPAY",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        formatoPrecio.format(ofertaBigPay),
                        style: const TextStyle(
                          fontSize: 42,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        clasificarEstado(factorTotal),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              /// BOTON REINICIAR

              ElevatedButton(

                onPressed: reiniciarEvaluacion,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                ),

                child: const Text("REINICIAR EVALUACIÓN"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}