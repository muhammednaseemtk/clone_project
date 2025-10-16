import 'package:flutter/material.dart';

class YouFirst extends StatelessWidget {
  final String text;
  final VoidCallback? ontap;

  const YouFirst({super.key, required this.text, this.ontap});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: ontap, 
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 22),
        side: BorderSide(color: Colors.grey),
       
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
