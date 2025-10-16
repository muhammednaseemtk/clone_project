import 'package:flutter/material.dart';

class Menuitems extends StatelessWidget {
  final String text;
  final String text1;
  final String image;

  const Menuitems({super.key, required this.text, required this.image,required this.text1});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 3),
          Text(
            text,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3,),
           Text(
            text1,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          ClipRRect(
            child: Image.asset(image, width: 150, height: 150, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}
