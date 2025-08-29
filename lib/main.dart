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
      home: MyFirstWeek(),);
  }
}
class MyFirstWeek extends StatelessWidget {
  // const MyFirstWeek({super.key});
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('First Week'),
    centerTitle: true,
    backgroundColor: Colors.pinkAccent,),
    body: Center(
      child: Column(
        children: [
          SizedBox(height: 70,),
          Text('Welcome', style: TextStyle(fontSize: 30),),
          SizedBox(height: 20,),
          Text('To', style: TextStyle(fontSize: 30),),
          SizedBox(height: 20,),
          Text('Vanier', style: TextStyle(fontSize: 30),),
          ElevatedButton(onPressed: ()=>{
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Authenticated')))
          }, child: Text('Login', style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),)),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: ()=>{
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Incorrect Password')))

          }, child: Text('Password!', style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic),)),
          SizedBox(height: 20,),
          Row(
            children: [

              ElevatedButton(onPressed: () =>{++counter} , child: Text('+', style: TextStyle(fontSize: 20),)),
              SizedBox(width: 10,),
              Text(counter.toString()),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: ()=>{--counter}, child: Text('-', style: TextStyle(fontSize: 20))),
            ],
          )
        ],
      ),
    ),);

  }
}

//Steteless widget cannot have changing elementsas it is not listening for changes in order to have an application that responds
// to user changes we need statefull changes

