import 'package:flutter/material.dart';

class ContainerScreen extends StatefulWidget {
  const ContainerScreen({super.key});

  @override
  State<ContainerScreen> createState() => _ContainerScreenState();
}

class _ContainerScreenState extends State<ContainerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Container screen"),
        backgroundColor: Colors.blue,
      ),

      // body: SafeArea(
      //   child: Center(
      //     child: Container(
      //       height: 200,
      //       width: 200,
      //       alignment: Alignment.center,
      //       child: const Text("This is container page"),
      //       decoration: BoxDecoration(
      //         shape: BoxShape.circle,
      //         color: Colors.amber,
      //         border: Border.all(
      //           color: Colors.black,
      //           width: 2),
      //       ),
      //     ),
      //   ),
      // ),
      body: SafeArea(
        child: Container(
          alignment: Alignment.centerRight,
          child: Text("Hello", style: TextStyle(fontSize: 30)),
        ),
      ),
    );
  }
}
