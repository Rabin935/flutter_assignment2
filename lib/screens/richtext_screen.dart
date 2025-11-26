import 'package:flutter/material.dart';

class RichtextScreen extends StatefulWidget {
  const RichtextScreen({super.key});

  @override
  State<RichtextScreen> createState() => _RichtextScreenState();
}

class _RichtextScreenState extends State<RichtextScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Richtext Screen"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            Text(
              "Hello World",

              style: TextStyle(color: Colors.red, fontSize: 30),
            ),
            Text(
              "My name is Rabin Tamang",
              style: TextStyle(
                color: Colors.lightBlueAccent,
                backgroundColor: Colors.red,
              ),
            ),

            Text("Hello Bold World"),

            RichText(
              text: const TextSpan(
                text: 'Hello ',
                style: TextStyle(color: Colors.black, fontSize: 30),

                children: <TextSpan>[
                  TextSpan(
                    text: 'bold ',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                  TextSpan(
                    text: 'World! ',
                    style: TextStyle(color: Colors.black, fontSize: 30),
                  ),
                ],

                
              ),
            ),
            RichText(text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Hi ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    
                  )
                )
              ]
            ),
            ),
          ],
        ),
      ),
    );
  }
}
