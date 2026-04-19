import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Manejo de Botones',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Manejo de Botones'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _opcionBtn = 'Ningún botón';

  void _queBoton(String btn) {
    setState(() {
      switch (btn) {
        case 'fab':
          {
            _opcionBtn = "FloatingActionButton";
          }
          break;
        case 'raised':
          {
            _opcionBtn = 'RaisedButton';
          }
          break;
        case 'flat':
          {
            _opcionBtn = 'FlatButton';
          }
          break;
        case 'Text':
          {
            _opcionBtn = 'TextButton';
          }
          break;
        case 'icon':
          {
            _opcionBtn = 'IconButton';
          }
          break;
        case 'iconCircle':
          {
            _opcionBtn = 'IconCircle';
          }
          break;
      }
    });
  }

  void _fabOnPressed() {
    _queBoton('fab');
  }

  void _raisedButtonOnPressed() {
    _queBoton('raised');
  }

  void _flatButtonOnPressed() {
    _queBoton('flat');
  }

  void _textButtonOnPressed() {
    _queBoton('Text');
  }

  void _iconButtonOnPressed() {
    _queBoton('icon');
  }

  void _iconButtonCircleOnPressed() {
    _queBoton('iconCircle');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'El botón pulsado es: ',
            ),
            Text(
              _opcionBtn,
              style: const TextStyle(
                  color: Colors.red, fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const Padding(padding: EdgeInsets.all(30)),
            //Boton ElevatedButton---------------------------------------
            ElevatedButton(
              onPressed: _raisedButtonOnPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                elevation: 8,
              ),
              child: const Text(
                'ElevatedButton',
                style: TextStyle(color: Colors.white),
              ),
            ),
            //Boton InkWell---------------------------------------
            Material(
              child: InkWell(
                onTap: _flatButtonOnPressed,
                child: Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: Colors.blueGrey,
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  child: const Text(
                    'FlatButton',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            //Boton TextButton---------------------------------------
            TextButton(
              onPressed: _textButtonOnPressed,
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all<Color>(Colors.green),
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0)),
                ),
              ),
              child: const Text(
                'TextButton',
                style: TextStyle(color: Colors.white),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.workspace_premium_rounded),
              onPressed: _iconButtonOnPressed,
              color: Color.fromARGB(255, 5, 8, 134),
              iconSize: 50,
            ),
            Ink(
              decoration: const ShapeDecoration(
                shape: CircleBorder(),
                color: Colors.yellow,
              ),
              child: IconButton(
                icon: Icon(Icons.wifi_tethering_outlined),
                onPressed: _iconButtonCircleOnPressed,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _fabOnPressed,
        tooltip: 'Increment',
        backgroundColor: Colors.red,
        child: const Icon(Icons.add),
      ),
    );
  }
}
