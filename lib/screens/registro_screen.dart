
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/persona.dart';

class RegistroScreen extends StatefulWidget {

  @override
  _RegistroScreenState createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {

  final nombre = TextEditingController();
  final apellido = TextEditingController();
  final cedula = TextEditingController();
  final edad = TextEditingController();
  final ciudad = TextEditingController();

  void guardarPersona() async {

    Persona persona = Persona(
      nombre: nombre.text,
      apellido: apellido.text,
      cedula: cedula.text,
      edad: int.parse(edad.text),
      ciudad: ciudad.text,
    );

    await DatabaseHelper.instance.insertPersona(persona);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Registro guardado")));
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Registro de Persona")),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              controller: nombre,
              decoration: InputDecoration(labelText: "Nombre"),
            ),

            TextField(
              controller: apellido,
              decoration: InputDecoration(labelText: "Apellido"),
            ),

            TextField(
              controller: cedula,
              decoration: InputDecoration(labelText: "Cédula"),
            ),

            TextField(
              controller: edad,
              decoration: InputDecoration(labelText: "Edad"),
            ),

            TextField(
              controller: ciudad,
              decoration: InputDecoration(labelText: "Ciudad"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: guardarPersona,
              child: Text("Guardar"),
            )
          ],
        ),
      ),
    );
  }
}
