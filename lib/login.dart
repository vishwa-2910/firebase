import 'package:authen2/bot.dart';
import 'package:authen2/googlectrl.dart';
import 'package:authen2/loginctrl.dart';
import 'package:authen2/logintxt.dart';
import 'package:authen2/signup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {



  bool show = false;
  bool showw = false;

  vis()
  {
    setState(() {
      email.text.isNotEmpty  && password.text.isNotEmpty ? show = true : show =false;
    });
  }


  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Login Page")),
      ),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ipl(
              ctrl: email,
              preicon: Icon(Icons.mail),
              color: Colors.black,
              filled: true,
              fillcolor: Colors.white,
              textt: "enter your email",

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
              color: Colors.black,
              filled: true,
              fillcolor: Colors.white,
              textt: "enter your password",
              validator: (r) {
                if (!RegExp(r"^(?=.*[A-Z])(?=.*[a-z])(?=.*?[0-9])(?=.*?[!@#$&*]).{8,}$").hasMatch(r!)) {
                  return "please enter your password";
                }
                return null;
              }, show: true,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             Padding(
               padding: const EdgeInsets.all(8.0),
               child: OutlinedButton(onPressed: (){
                 LoginCtrl.log(context: context, email: email.text, password: password.text);
               }, child: Text("Login")),
             ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: OutlinedButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> signup())
                  );
                }, child: Text("Sign Up")),
              ),
            ],
          ),
          ElevatedButton(onPressed: ()async{
           GoogleCtrl.signInWithGoogle(context);
          }, child: Text("Sign in with google")),
        ],
      ),
    );
  }
  }
// class GoogleAuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//
//   Future<User?> signInWithGoogle() async {
//     try {
//       GoogleAuthProvider authProvider = GoogleAuthProvider();
//       UserCredential userCredential = await _auth.signInWithPopup(authProvider);
//       return userCredential.user;
//     } catch (e) {
//       print("Error signing in: $e");
//       return null;
//     }
//   }
// }