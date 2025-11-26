import 'package:flutter/material.dart';
import 'dart:math';

class ArmstrongNumberScreen extends StatefulWidget {
  const ArmstrongNumberScreen({super.key});

  @override
  State<ArmstrongNumberScreen> createState() => _ArmstrongNumberScreenState();
}

class _ArmstrongNumberScreenState extends State<ArmstrongNumberScreen> {
  String result = "Not Checked";

  final TextEditingController _numberController = TextEditingController();

  //global key
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Armstrong Number Screen"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _numberController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter a number",
                  hintText: "E.g : 153",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a number";
                  }
                  return null;
                },
              ),
              SizedBox(height: 8),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      int number = int.parse(_numberController.text);
                      int temp = number;
                      int digits = number.toString().length;
                      double sum = 0;

                      while (temp > 0) {
                        int digit = temp % 10;
                        sum += pow(digit, digits);
                        temp ~/= 10;
                      }

                      setState(() {
                        if (sum == number) {
                          result = "$number is an Armstrong Number";
                        } else {
                          result = "$number is NOT an Armstrong Number";
                        }
                      });
                    }
                  },
                  child: Text(
                    "Check Armstrong",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),

              SizedBox(height: 8),
              Text("Result : $result", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
