import 'package:flutter/material.dart';

class theme extends StatefulWidget {

   const theme({super.key,required String them});

  @override
  State<theme> createState() => _themeState();
}

class _themeState extends State<theme> {

  bool dark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Switch(value: dark, onChanged: (value)
            {
              setState(() {
                dark = value;
              });
            })

          ],
        ),
      ),
      theme: dark ? ThemeData.dark() : ThemeData.light(),
    );
  }
}
