
import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import 'detalle_screen.dart';

class ListaScreen extends StatefulWidget {

  @override
  _ListaScreenState createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {

  List personas = [];

  void cargarPersonas() async {

    final data = await DatabaseHelper.instance.getPersonas();

    setState(() {
      personas = data;
    });
  }

  @override
  void initState() {
    super.initState();
    cargarPersonas();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Lista de Personas")),

      body: ListView.builder(
        itemCount: personas.length,

        itemBuilder: (context, index) {

          final p = personas[index];

          return ListTile(

            title: Text("${p['nombre']} ${p['apellido']}"),
            subtitle: Text("Cédula: ${p['cedula']}"),

            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetalleScreen(persona: p),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
