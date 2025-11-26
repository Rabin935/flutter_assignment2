import 'package:flutter/material.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  // Global key
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();

  // int first = 0;
  // int second = 0;
  int result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Arithmetic screen"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Form(
          key: _formkey,
          child: Column(
            // multi child
            children: [
              TextFormField(
                // validation
                keyboardType: TextInputType.number,

                controller: firstController,
                // onChanged: (value) {
                //   first = int.tryParse(value) ?? 0;
                // },
                decoration: InputDecoration(
                  labelText: "Enter first no",
                  hintText: "e.g: 2",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red),
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red ),
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter number';
                  }
                  return null;
                },
              ),

              SizedBox(height: 8),
              TextFormField(
                keyboardType: TextInputType.number,

                controller: secondController,
                // onChanged: (value) {
                //   second = int.tryParse(value) ?? 0;
                // },
                decoration: InputDecoration(
                  labelText: "Enter second no",
                  hintText: "e.g: 3",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter number';
                  }
                  return null;
                },
              ),
              SizedBox(height: 8),

              // Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formkey.currentState!.validate()) {
                      // valid
                      int firstNo = int.parse(firstController.text);
                      int secondNo = int.parse(secondController.text);

                      setState(() {
                        result = firstNo + secondNo;
                        // result =
                        //     (int.tryParse(firstController.text) ?? 0) +
                        //     (int.tryParse(secondController.text) ?? 0);
                      });
                    }
                  },
                  child: Text("Sum", style: TextStyle(fontSize: 20)),
                ),
              ),

              // Minus
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      result =
                          (int.tryParse(firstController.text) ?? 0) -
                          (int.tryParse(secondController.text) ?? 0);
                    });
                  },
                  child: Text("Substract", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 8),
              Text("Result is : $result", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
