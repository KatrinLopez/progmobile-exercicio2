import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Controllers
  final TextEditingController distanciaController = TextEditingController();
  final TextEditingController precioController = TextEditingController();
  final TextEditingController consumoController = TextEditingController();
  final TextEditingController velocidadController = TextEditingController();

  double costo = 0;
  double tiempo = 0;

  void calcular() {
    double distancia = double.parse(distanciaController.text);
    double precio = double.parse(precioController.text);
    double consumo = double.parse(consumoController.text);
    double velocidad = double.parse(velocidadController.text);

    setState(() {
      costo = (distancia / consumo) * precio;
      tiempo = distancia / velocidad;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculadora de viaje"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: distanciaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Distancia (km)"),
            ),
            TextField(
              controller: precioController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Precio (R\$/L)"),
            ),
            TextField(
              controller: consumoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Consumo (km/L)"),
            ),
            TextField(
              controller: velocidadController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Velocidad (km/h)"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: calcular,
              child: Text("Calcular"),
            ),
            SizedBox(height: 20),
            Text("Costo: R\$ ${costo.toStringAsFixed(2)}"),
            Text("Tiempo: ${tiempo.toStringAsFixed(2)} h"),
          ],
        ),
      ),
    );
  }
}