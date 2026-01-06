import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  final _controller1 = TextEditingController();
  final _controller2 = TextEditingController();
  final _controller3 = TextEditingController();
  bool _jeDruhaStranaOdvesna = false;

  void vypocitat() {
    int? a = int.tryParse(_controller1.text);
    int? b = int.tryParse(_controller2.text);

    if (a == null || b == null) return;

    num c;
    if (_jeDruhaStranaOdvesna) {
      c = sqrt(a * a + b * b);
    } else {
      c = sqrt(b * b - a * a);
    }

    _controller3.text = "Délka 3. strany je $c";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Padding(
          padding: .all(50),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              TextField(
                controller: _controller1,
                decoration: InputDecoration(labelText: "Délka 1. odvěsny"),
              ),
              TextField(
                controller: _controller2,
                decoration: InputDecoration(
                  labelText: "Délka přepony/2. odvěsny",
                ),
              ),
              Text("Je druhá strana odvěsna"),
              Checkbox(
                value: _jeDruhaStranaOdvesna,
                onChanged: (value) {
                  setState(() {
                    _jeDruhaStranaOdvesna = value!;
                  });
                },
              ),
              TextButton(
                onPressed: () {
                  vypocitat();
                },
                child: Text("Vypočítat délku 3. strany"),
              ),
              TextField(controller: _controller3, enabled: false),
            ],
          ),
        ),
      ),
    );
  }
}
