import 'package:flutter/material.dart';

class ImageViewScreen extends StatefulWidget {
  const ImageViewScreen({super.key});

  @override
  State<ImageViewScreen> createState() => _ImageViewScreenState();
}

class _ImageViewScreenState extends State<ImageViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image View Screen"),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 400,
                  width: 400,
                  child: Image.network(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTABbXr4i-QODqhy7tofHYmTYh05rYPktzacw&s.jpg',
                  ),
                ),
                SizedBox(
                  height: 400,
                  width: 400,
                  child: Image.network(
                    'https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/396e9/MainBefore.jpg',
                  ),
                ),
                SizedBox(
                  height: 400,
                  width: 400,
                  child: Image.network(
                    'https://img.freepik.com/free-photo/woman-beach-with-her-baby-enjoying-sunset_52683-144131.jpg?size=626&ext=jpg',
                  ),
                ),
                SizedBox(
                  height: 400,
                  width: 400,
                  child: Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/e/e8/Tigre.jpg',
                  ),
                ),
                SizedBox(
                  height: 400,
                  width: 400,
                  child: Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/e/e8/Tigre.jpg',
                  ),
                ),
                SizedBox(
                  height: 400,
                  width: 400,
                  child: Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/e/e8/Tigre.jpg',
                  ),
                ),
                SizedBox(
                  height: 400,
                  width: 400,
                  child: Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/e/e8/Tigre.jpg',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
