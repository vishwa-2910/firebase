import 'dart:async';

import 'package:authen2/bot.dart';
import 'package:authen2/home.dart';
import 'package:authen2/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class splash extends StatefulWidget {
  const splash({super.key});

  @override
  State<splash> createState() => _splashState();
}

class _splashState extends State<splash> {

  var user = FirebaseAuth.instance.currentUser;
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2),() {
      if(user !=null){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>bot()));
      }else{
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator(),),
    );
  }
}



