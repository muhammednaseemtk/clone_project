import 'package:flutter/material.dart';

class AppbarDemo extends StatelessWidget implements PreferredSizeWidget {
  const AppbarDemo({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60); // AppBar height

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.orangeAccent,
      title: SizedBox(
        height: 50,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search or ask a question',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Padding(
                        padding: EdgeInsets.all(3.0),
                        child: Icon(Icons.camera_alt_outlined),
                      ),
                      Padding(
                        padding: EdgeInsets.all(3.0),
                        child: Icon(Icons.mic_none_outlined),
                      ),
                    ],
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.qr_code_scanner_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
