import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'bot.dart';


class LoginCtrl{

 static Future<void> log(
 {
   required BuildContext context,
   required String email,
   required String password
}
      ) async
  {
    try{
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      Navigator.push(context, MaterialPageRoute(builder: (context)=> bot()));
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$e")));
    }
  }
}