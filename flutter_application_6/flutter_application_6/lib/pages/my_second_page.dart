import 'package:flutter/material.dart';

class MySecondPage extends StatelessWidget {
  const MySecondPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              "Pantalla n° 2",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 40,
                color: Colors.red,
              ),
            ),
            const Padding(padding: EdgeInsets.only(bottom: 20)),
            const Text("Pulsar un botón para pasar a otra pantalla"),
            const Padding(padding: EdgeInsets.only(bottom: 20)),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Colors.red),
                foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/route1');
              },
              child: const Text('Pantalla n° 1'),
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Colors.red),
                foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/route3');
              },
              child: const Text('Pantalla n° 3'),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.green[100],
    );
  }
}
