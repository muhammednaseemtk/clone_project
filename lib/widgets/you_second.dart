import 'package:flutter/material.dart';

class YouSecond extends StatelessWidget {
  final String text;
  final String text1;
  final String text2;

  const YouSecond({super.key,required this.text,required this.text1,required this.text2});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(11),
      child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text,
                style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 5,),
              Text(
                text1,
                style: TextStyle(fontSize: 15,color: Colors.black54),
              ),
              SizedBox(height: 7,),
              Align(
                alignment: Alignment.center,
                child: OutlinedButton(
                onPressed: (){}, 
                style: OutlinedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  side: BorderSide(color: Colors.grey),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)
                  )
                ),
                child: Text(text2,style: TextStyle(color: Colors.black,fontSize: 15),)
                ))
            ],
          ),
    );
  }
}