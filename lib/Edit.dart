import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Qwerty extends StatefulWidget {
  const Qwerty({super.key});

  @override
  State<Qwerty> createState() => _QwertyState();
}

class _QwertyState extends State<Qwerty> {

  var user = FirebaseAuth.instance.currentUser;
  List <String> a  = [];

  TextEditingController name = TextEditingController();
  TextEditingController password = TextEditingController();

  add()
  {
    String text1 = name.text;
    String text2 = password.text;

    a.add("$text1\n$text2");

    setState(() {

    });
    _saveItems();
  }


  route(String data)
  {
    Navigator.push(context, MaterialPageRoute(builder: (context)=>qwe(data: data))).
    then((editValue){
      setState(() {
        a[a.indexWhere((element)=>element==data)]=editValue;
      });
    });
  }

  void initState(){
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async{
    final SharedPreferences Prefs = await SharedPreferences.getInstance();
    setState(() {
      a= Prefs.getStringList('myListViewData') ?? [];
    });
  }

  Future<void> _saveItems() async{
    final SharedPreferences Prefs =await SharedPreferences.getInstance();
    await Prefs.setStringList('myListViewData', a);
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
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: name,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.person),
                filled: true,
                fillColor: Colors.white,
                hintText: "Enter your Name",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: password,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.password),
                filled: true,
                fillColor: Colors.white,
                hintText: "Enter your Password",
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 40,),
          ElevatedButton(onPressed: add, child: Text("Click")),


          Expanded(
            child: ListView.builder(
                itemCount: a.length,
                itemBuilder: (BuildContext,index){
                  return Container(
                    color: Colors.grey,
                    child: ListTile(
                      onTap: ()
                      {
                        route(a[index]);
                      },
                      title: Text(a[index]),
                      trailing: InkWell(
                        onTap: () {
                          setState(() {
                            a.removeAt(index);
                          });
                        },
                          child: Icon(Icons.delete)),
                    ),

                  );

                }),
          )

        ],
      ),
    );
  }
}



class qwe extends StatefulWidget {
  String data;
  qwe({super.key,required this.data});

  @override
  State<qwe> createState() => _qweState();
}

class _qweState extends State<qwe> {

  TextEditingController name = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  void initState() {

    List lis = widget.data.split("\n");

    name = TextEditingController(text: lis[0]);
    password = TextEditingController(text: lis[1]);

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(controller: name,

            ),
          ),
          TextFormField(controller: password,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){

              String editValue = "${name.text}\n${password.text}";

              Navigator.pop(context,editValue);

            }, child: Text("update")),
          ),
        ],
      ),
    );
  }
}
