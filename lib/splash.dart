import 'dart:async';

import 'package:flutter/material.dart';

import 'nav/home_main.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _State();
}

class _State extends State<Splash> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 1, milliseconds: 500), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeMain()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset('assets/images/logo.png', width: MediaQuery.of(context).size.width / 6, height: MediaQuery.of(context).size.width / 6),
      ),
    );
  }
}
