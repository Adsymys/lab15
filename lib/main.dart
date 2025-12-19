import 'package:flutter/material.dart';
import 'calculator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final String group = "CS-31";
  final String name = "Vlad";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '$group: $name\'s last Flutter App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(title: '$group: $name\'s last Flutter App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Calculator calculator = Calculator();
  double x = 0;
  double y = 0;

  void _increment() {
    setState(() {
      x += 1; // крок лічильника
      y = calculator.calculate(x);
    });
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
            Text('Current x: $x', style: TextStyle(fontSize: 20)),
            Text('Result y: $y', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        tooltip: 'Increment',
        child: Icon(Icons.electric_car),
      ),
    );
  }
}
