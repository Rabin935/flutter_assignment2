import 'package:assignment2/common/mysnackbar.dart';
import 'package:flutter/material.dart';

class FlexibleExpandableScreen extends StatelessWidget {
  const FlexibleExpandableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: GestureDetector(
                onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                    content: Text('Hello world'),
                  ),
                ),

                child: Container(
                  height: 400,
                  width: double.infinity,
                  color: Colors.blue.shade200,
                  alignment: Alignment.center,
                  child: Text(
                    "Container 1",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            Flexible(
              flex: 2,
              fit: FlexFit.tight,
              child: GestureDetector(
                onDoubleTap: () {
                  showMySnackBar(context: context, message: "Rabin");
                },
                child: Container(
                  // height: 600,
                  width: double.infinity,
                  color: Colors.yellow,
                  alignment: Alignment.center,
                  child: Text(
                    "Container 2",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
