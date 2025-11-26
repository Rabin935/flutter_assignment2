import 'package:flutter/material.dart';

class ArithmeticScrren2 extends StatefulWidget {
  const ArithmeticScrren2({super.key});

  @override
  State<ArithmeticScrren2> createState() => _ArithmeticScrren2State();
}

class _ArithmeticScrren2State extends State<ArithmeticScrren2> {
  String operation = "add";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Radio buuton")),
      body: Container(
        padding: EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Choose your answer: ", style: TextStyle(fontSize: 30)),

            ListTile(
              title: const Text("Add"),
              leading: RadioGroup(
                groupValue: operation,
                onChanged: (value) {
                  setState(() {
                    operation = value!;
                  });
                },
                child: Radio(value: "add"),
              ),
            ),

            ListTile(
              title: const Text("Substract"),
              leading: RadioGroup(
                groupValue: operation,
                onChanged: (value) {
                  setState(() {
                    operation = value!;
                  });
                },
                child: Radio(value: "substract"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
