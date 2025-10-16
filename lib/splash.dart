import 'package:amazon/home_page.dart';
import 'package:amazon/widgets/home.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    goHome();
  }

  Future<void> goHome() async {
    await Future.delayed(Duration(seconds: 1));
    Navigator.pushReplacement(context, 
    MaterialPageRoute(builder: (context)=> Home()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Image.asset('asset/image/amazon.png')),
    );
  }
}
