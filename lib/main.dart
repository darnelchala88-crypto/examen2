
import 'package:flutter/material.dart';
import 'screens/registro_screen.dart';
import 'screens/lista_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Registro Personas',
      home: Home(),
    );
  }
}

class Home extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: Text("App Personas")),

      body: Center(

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            ElevatedButton(
              child: Text("Registrar Persona"),
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RegistroScreen(),
                  ),
                );
              },
            ),

            SizedBox(height:20),

            ElevatedButton(
              child: Text("Ver Lista"),
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ListaScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
