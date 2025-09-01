import 'package:authen2/home.dart';
import 'package:authen2/profile.dart';
import 'package:authen2/stack.dart';
import 'package:flutter/material.dart';

import 'Edit.dart';

class bot extends StatefulWidget {
  const bot({super.key});

  @override
  State<bot> createState() => _botState();
}

class _botState extends State<bot> {

  int _index = 0 ;

  final screen = [
    Qwerty(),
    stack(),
  ];

  void tap(index)
  {
    setState(() {
      _index = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  screen[_index],

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.black,),label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.person,color: Colors.black,),label: "profile"),
        ],
        currentIndex: _index,
        onTap: tap,
      ),
    );
  }
}
