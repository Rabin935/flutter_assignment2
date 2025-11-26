import 'package:flutter/material.dart';

class PalindromeNumberScreen extends StatefulWidget {
  const PalindromeNumberScreen({super.key});

  @override
  State<PalindromeNumberScreen> createState() => _PalindromeNumberScreenState();
}

class _PalindromeNumberScreenState extends State<PalindromeNumberScreen> {
  String result = "Not Checked";
  final TextEditingController _numberController = TextEditingController();
//global key
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Palindrome Number Screen"),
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
                  hintText: "E.g : 121",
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
                      int reverse = 0;

                      while (temp > 0) {
                        int digit = temp % 10;
                        reverse = (reverse * 10) + digit;
                        temp ~/= 10;
                      }

                      setState(() {
                        if (reverse == number) {
                          result = "$number is a Palindrome Number";
                        } else {
                          result = "$number is NOT a Palindrome Number";
                        }
                      });
                    }
                  },
                  child: Text("Check Palindrome", style: TextStyle(fontSize: 20)),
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