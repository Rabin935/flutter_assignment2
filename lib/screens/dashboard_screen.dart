import 'package:assignment2/screens/Arithmetic_screen.dart';
import 'package:assignment2/screens/armstrong_screen.dart';

import 'package:assignment2/screens/circle_screen.dart';
import 'package:assignment2/screens/palindrome_screen.dart';
import 'package:assignment2/screens/richtext_screen.dart';

import 'package:assignment2/screens/simpleinterest_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard Screen"),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(6),
        child: Column(
          children: [
            // Arithmetic Screen
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ArithmeticScreen()),
                  );
                },
                child: Text("Arithmetic", style: TextStyle(fontSize: 20)),
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // To navigate between pages
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SimpleinterestScreen(),
                    ),
                  );
                },
                child: Text("Simple Interest", style: TextStyle(fontSize: 20)),
              ),
            ),

            // Area of circle screen
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // To navigate between pages
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AreaOfCircle()),
                  );
                },
                child: Text("Circle", style: TextStyle(fontSize: 20)),
              ),
            ),

            // Armstrong number Screen
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // To navigate between pages
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ArmstrongNumberScreen(),
                    ),
                  );
                },
                child: Text("Armstrong Number", style: TextStyle(fontSize: 20)),
              ),
            ),

            // polygram number screen
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PalindromeNumberScreen(),
                    ),
                  );
                },
                child: Text("Polygram", style: TextStyle(fontSize: 20)),
              ),
            ),

            // Richtext screen
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RichtextScreen(),
                    ),
                  );
                },
                child: Text("Richtext Screen", style: TextStyle(fontSize: 20)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
