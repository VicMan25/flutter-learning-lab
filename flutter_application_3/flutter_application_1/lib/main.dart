import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Aprendiendo a Manejar Widgets'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.access_alarm_sharp),
                  SizedBox(width: 20),
                  Icon(Icons.library_books),
                  SizedBox(width: 20),
                  Icon(Icons.accessible_outlined),
                  SizedBox(width: 20),
                  Icon(Icons.vaping_rooms),
                  SizedBox(width: 20),
                ],
              ),
              const SizedBox(height: 20),
              const Text('Victor Manuel Velasquez Benavides'),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/man.png', width: 150, height: 150),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/dib1.png',
                      width: 150, height: 150),
                  Image.asset('assets/images/dib2.png',
                      width: 150, height: 150),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/dib3.png',
                      width: 110, height: 110),
                  Image.asset('assets/images/dib4.png',
                      width: 120, height: 120),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
