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
      theme: ThemeData(
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.pinkAccent,
          foregroundColor: Colors.black54

        ),
        scaffoldBackgroundColor: Colors.blueGrey,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purpleAccent),
      ),
      home: const MyHomePage(title: 'Crypto currencies app'),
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

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }
void _decrementCounter(){
    setState(() {
      _counter--;
    });
}
void _doubleIncrementCounter(){
    setState(() {
      _counter += 2;
    });
}
void _doubleDecrementCounter(){
    setState(() {
      _counter -= 2;
    });
}
void _resetCounter(){
    setState(() {
      _counter = 0;
    });
}
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(

        child: Column(

          mainAxisAlignment: .center,
          children: [
            Text(
              '$_counter',
                style: TextStyle(fontWeight: FontWeight.w300, fontSize: 24, color: Colors.white),
            ),
          ],
        ),
      ),
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      persistentFooterButtons: [
        FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Decrement',
            child: const Icon(Icons.remove,)
        ),
        FloatingActionButton(
          onPressed: _incrementCounter,
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ),
        FloatingActionButton(
            onPressed: _doubleIncrementCounter,
            tooltip: 'Double Increment',
          child: const Icon(Icons.exposure_plus_2_outlined),
        ),
        FloatingActionButton(
          onPressed: _doubleDecrementCounter,
          tooltip: 'Double Decrement',
          child: const Icon(Icons.exposure_minus_2),
        ),
        FloatingActionButton(
            onPressed: _resetCounter,
          tooltip: 'Reset counter',
          child: const Icon(Icons.settings_backup_restore_sharp),
        ),

      ],
    );
  }
}
