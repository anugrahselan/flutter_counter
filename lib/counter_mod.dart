import 'package:flutter/material.dart';

class CounterMod extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CounterPage());
  }
}

class CounterPage extends StatefulWidget {
  @override
  _CounterPageState createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void increment() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }
  
   void Minus() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter--;
    });
  }

  void Reset() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter = 0;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter & setState()"),
        backgroundColor: Colors.blue
        ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Counter", style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            Text(
              '$_counter', 
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold)
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: increment,
              icon: Icon(Icons.add),
              label: Text('Add'),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: Minus,
              icon: Icon(Icons.remove),
              label: Text('Minus'),
            ),
            SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: Reset,
              icon: Icon(Icons.refresh),
              label: Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}