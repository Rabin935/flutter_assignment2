import 'package:flutter/material.dart';

class SimpleinterestScreen extends StatefulWidget {
  const SimpleinterestScreen({super.key});

  @override
  State<SimpleinterestScreen> createState() => _SimpleinterestScreenState();
}

class _SimpleinterestScreenState extends State<SimpleinterestScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple Interest"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(children: [

        ],
      ),
      ),
    );
  }
}
