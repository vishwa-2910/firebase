import 'package:authen2/bot.dart';
import 'package:authen2/home.dart';
import 'package:authen2/signinctrl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'logintxt.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController number = TextEditingController();

  bool show = false;
  bool showw = false;

  vis()
  {
    setState(() {
      email.text.isNotEmpty  && password.text.isNotEmpty ? show = true : show =false;
    });
  }


  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Signup")),
      ),

      body: Column(
        children: [
          Padding(
              padding: const EdgeInsets.all(8.0),
              child: ipl(
                ctrl: email,
                preicon: Icon(Icons.mail),
                fillcolor: Colors.white,
                filled: true,
                color: Colors.black,
                validator: (i) {
                  if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(i!)) {
                    return "Please enter your email";
                  }
                  return null;
                }, show: true,
              )
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ipl(
              ctrl: password,
              preicon: Icon(Icons.password),
              fillcolor: Colors.white,
              filled: true,
              color: Colors.black,
              validator: (r) {
                if (!RegExp(r"^(?=.*[A-Z])(?=.*[a-z])(?=.*?[0-9])(?=.*?[!@#$&*]).{8,}$").hasMatch(r!)) {
                  return "please enter your password";
                }
                return null;
              }, show: true,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: OutlinedButton(onPressed: (){
              SignCtrl.sig(context: context, email: email.text, password: password.text);
            }, child: Text("Signup")),
          )
        ],
      ),
    );
  }
}
