import 'package:flutter/material.dart';

class YouThird extends StatelessWidget {
  final String text;
  const YouThird({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
         child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            OutlinedButton(onPressed: (){},style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.grey),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8)
              )
            ),
         child: Text(text,style: TextStyle(color: Colors.black87),)
         )
          ],
          ),
       );;
  }
}