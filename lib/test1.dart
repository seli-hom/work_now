import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Counter(),);
  }
}

class Counter extends StatefulWidget {
  const Counter({super.key});


  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Count Bar'),
      centerTitle: true,
      backgroundColor: Colors.pinkAccent,),
      body: Center(
        child:Row(
          child: Center(
            child: Column(

              children: [
                Text('Counter Bar')

                ElevatedButton(onPressed: () {setState(() {
                  ++counter;
                }); } , child: Text('+', style: TextStyle(fontSize: 20),)),
                SizedBox(width: 10,),
                Text('$counter'),
                SizedBox(width: 10,),
                ElevatedButton(onPressed: () {setState(() {
                  --counter;
                });}, child: Text('-', style: TextStyle(fontSize: 20))),
              ],
            )
        ),
      ),
      ),
    );

  }
}
