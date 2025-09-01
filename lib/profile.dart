import 'package:authen2/splash.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class eight extends StatefulWidget {
  const eight({super.key});

  @override
  State<eight> createState() => _eightState();
}

class _eightState extends State<eight> {

  var user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Profile")),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 9,
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Attendance"),
                  // tileColor: Colors.black12,
                ),
              ),
            ),
            Card(
              elevation: 9,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.text_fields_outlined),
                  title: Text("Monk Interviews reports"),

                ),
              ),
            ),
            Card(
              elevation: 9,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.paid),
                  title: Text("Payment report"),

                ),
              ),
            ),
            Card(
              elevation: 9,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.upload),
                  title: Text("All Students Project url"),

                ),
              ),
            ),
            Card(
              elevation: 9,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.maps_home_work_rounded),
                  title: Text("Leave requests"),

                ),
              ),
            ),
            Card(
              elevation: 9,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.notifications),
                  title: Text("Notifications"),

                ),
              ),
            ),
            Card(
              elevation: 9,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.feedback),
                  title: Text("Feedback"),

                ),
              ),
            ),
            Card(
              elevation: 9,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.people_alt_sharp),
                  title: Text("Refers a friends"),

                ),
              ),
            ),
            SizedBox(height: 30,),
            OutlinedButton(onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>splash()));
            }, child: Text("Logout"))
          ],
        ),
      ),
    );
  }
}
