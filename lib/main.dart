import 'package:flutter/material.dart';
import 'package:flutter_pf2/screens/Home_Page.dart';

void main() {
  runApp(MyApp());
  
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi App',
      home: HomePage()
    );
  }
}
