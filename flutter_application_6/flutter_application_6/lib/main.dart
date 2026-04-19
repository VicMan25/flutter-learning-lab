import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_6/pages/my_first_page.dart';
import 'package:flutter_application_6/pages/my_second_page.dart';

class MyThirdPage extends StatelessWidget {
  const MyThirdPage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              "Pantalla n° 3",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 40,
                color: Colors.blue,
              ),
            ),
            const Padding(padding: EdgeInsets.only(bottom: 20)),
            const Text("Pulsar este botón para pasar a la pantalla siguiente"),
            const Padding(padding: EdgeInsets.only(bottom: 20)),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Colors.teal),
                foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/route1');
              },
              child: const Text('Pantalla n° 1'),
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Colors.teal),
                foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/route2');
              },
              child: const Text('Pantalla n° 2'),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.blue[100],
    );
  }
}

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyFirstPage(title: 'Flutter Demo Home Page'),
      routes: <String, WidgetBuilder>{
        '/route1': (BuildContext context) => MyFirstPage(title: 'Página 1'),
        '/route2': (BuildContext context) => MySecondPage(title: 'Página 2'),
        '/route3': (BuildContext context) => MyThirdPage(title: 'Página 3'),
      },
    );
  }
}
