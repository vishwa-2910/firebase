import 'package:authen2/splash.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'Edit.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {

  var user = FirebaseAuth.instance.currentUser;

  TextEditingController ctrl=TextEditingController();
  TextEditingController ctrl1=TextEditingController();
  TextEditingController ctrl2=TextEditingController();
  TextEditingController ctrl3=TextEditingController();
  TextEditingController ctrl4=TextEditingController();

  List num=[];

  add()
  {
    String text1 = ctrl.text;
    String text2 = ctrl2.text;

    num.add("$text1\n$text2");

    setState(() {

    });
  }


  route(String data)
  {
    Navigator.push(context, MaterialPageRoute(builder: (context)=>qwe(data: data))).
    then((editValue){
      setState(() {
        num[num.indexWhere((element)=>element==data)]=editValue;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Page"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(user!.email.toString()),
          ),
          SizedBox(height: 10,),
          TextFormField(
            controller: ctrl2,
            decoration: InputDecoration(
              icon: Icon(Icons.person),
              hintText: "Enter your name",
              border: OutlineInputBorder(),
            ),
          ),
          TextFormField(
            controller: ctrl,
            decoration: InputDecoration(
              icon: Icon(Icons.password),
              hintText: "Enter your Password",
              border: OutlineInputBorder(),
            ),
          ),
          ElevatedButton(onPressed: (){
            setState(() {
              num.add(ctrl.text);
            });
          }, child: Text("click")),


          SizedBox(
            height: 400,
            child: ListView.builder(
              scrollDirection: Axis.vertical,
              itemCount: num.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: ()
                    {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              second(data: num[index]),
                        ),
                      );
                    },
                    child: Container(
                      height: 40,
                      color: Colors.red,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            child: Text(num[index]),
                            onTap: () {

                            },
                          ),
                          InkWell(
                              onTap: (){
                                showDialog(
                                    context: context,
                                    builder: (context)
                                    {
                                      return AlertDialog(
                                        title: add(),
                                        actions: [
                                          OutlinedButton(onPressed: (){


                                            Navigator.pop(context);
                                          }, child: Text("update"))
                                        ],
                                      );
                                    }
                                );
                              },
                              child: Icon(Icons.edit)),
                          InkWell(
                              onTap: () {
                                setState(() {
                                  num.removeAt(index);
                                });
                              },
                              child: Icon(Icons.delete)),

                        ],
                      ),
                    ),
                  ),
                );

              },
            ),
          ),
        ],
      ),
    );
  }
}

class second extends StatefulWidget {
  String data;
  second({super.key,required this.data});

  @override
  State<second> createState() => _secondState();
}

class _secondState extends State<second> {
  @override
  Widget build(BuildContext context) {
    return Text("${widget.data}");
  }
}

