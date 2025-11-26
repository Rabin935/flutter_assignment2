import 'package:flutter/material.dart';

class FlutterLayoutScreen extends StatelessWidget {
  const FlutterLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Layout Screen")),

      body: Padding(
        padding: const EdgeInsets.all(8.0),

        child: Container(
          height: 90,
          width: 200,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 1),
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
          child: Row(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Icon(Icons.call),
                  ),
                  Container(child: Text("CALL")),
                ],
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Icon(Icons.route),
                  ),
                  Container(child: Text("ROUTE")),
                ],
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Icon(Icons.share),
                  ),
                  Container(child: Text("SHARE")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
