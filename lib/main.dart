import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key,});


  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('User Profile'),

      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 15),
            height: 200,
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('images/logo.png'),
                  ),
                 SizedBox(height: 12,),
                 Text('Ahmed Saleh',
                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white ),
                 ),
                  SizedBox(height: 2,),
                  Text('Software Developer',
                    style: TextStyle(fontSize: 15, color: Colors.white ),
                  )
                ],
              ),
            ),
          ),

          TextField(
            decoration: InputDecoration(
              // labelText: 'Email',
              hintText: 'Ahmed@gmail.com',
              label: Text('Email :')
            ),
          ),
          TextField(
            decoration: InputDecoration(
              // labelText: 'Email',
                hintText: '770861365',
                label: Text('Phone :')
            ),
          )
        ],
      )

    );
  }
}
