import 'package:flutter/material.dart';

class CirclePhoto extends StatelessWidget {
  final List<Map<String,String>> items;

  const CirclePhoto({super.key,required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 5,
          crossAxisSpacing: 5,
          childAspectRatio: 1
          ), 
        itemCount: items.length,
        itemBuilder: (context, index){
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 27,
                backgroundImage: AssetImage(items[index]['image']!),
              ),
               const SizedBox(
                height: 1,
               ),
               Text(
                items[index]['text']!,
                style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold),
               )
            ],
          );
        },
        ),
    );
  }
}