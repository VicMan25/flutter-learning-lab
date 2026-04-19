import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Angry Birds',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Angry Birds'),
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
  int _counter = 0;
  Icon _corazon = const Icon(
    Icons.favorite_border,
    color: Colors.white,
  );
  bool _likeBool = false;
  AssetImage _image1 = AssetImage('assets/images/dib1.png');
  AssetImage _image2 = AssetImage('assets/images/dib2.png');

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Drawer(
        child: Column(
          children: <Widget>[
            DrawerHeader(
              child: Text(
                'Menú de navegación',
                style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 25),
              ),
            ),
            Text('Enlace 1'),
            Text('Enlace 2'),
            Text('Enlace 3'),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text(widget.title),
        actions: <Widget>[
          IconButton(icon: _corazon, onPressed: _likeThis),
        ],
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              '---------------',
            ),
            Text(
              'Angry Birds',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset(
                  _image1.assetName,
                  width: 100,
                ),
                Image.asset(
                  _image2.assetName,
                  width: 100,
                ),
              ],
            ) // Row
          ], // <Widget>[]
        ), // Column
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _likeThis,
        backgroundColor: Colors.black,
        child: _corazon,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.blue,
        child: Container(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              IconButton(
                icon: Icon(
                  Icons.add_location,
                  color: Colors.white,
                ),
                onPressed: null,
              ),
              IconButton(
                icon: Icon(
                  Icons.forward,
                  color: Colors.white,
                ),
                onPressed: null,
              ),
            ],
          ),
        ),
        shape: CircularNotchedRectangle(),
      ),
    );
  }

  void _likeThis() {
    setState(() {
      if (_likeBool) {
        _corazon = const Icon(
          Icons.favorite,
          color: Colors.white,
        );
        _likeBool = false;
        _image1 = AssetImage('assets/images/dib5.png');
        _image2 = AssetImage('assets/images/dib2.png');
      } else {
        _corazon = const Icon(
          Icons.favorite,
          color: Colors.yellow,
        );
        _likeBool = true;
        _image1 = AssetImage('assets/images/dib3.png');
        _image2 = AssetImage('assets/images/dib4.png');
      }
    });
  }
}
