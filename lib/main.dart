import 'package:flutter/material.dart';
import 'screen/EX167.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ซ่อนแถบ DEBUG
      home: Scaffold(
        appBar: AppBar(
          title: const Text("CET App IP:185"),
          backgroundColor: Colors.orange,
          centerTitle: true,
        ),
        body: const EX167(),
      ),
    );
  }
}
