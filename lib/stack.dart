import 'dart:io';

import 'package:authen2/splash.dart';
import 'package:authen2/theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'main.dart';


class stack extends StatefulWidget {
  const stack({super.key});

  @override
  State<stack> createState() => _stackState();
}

class _stackState extends State<stack> {

  bool dark=true;
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(source: source);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Failed to pick image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    var themePro = Provider.of<ThemePr>(context);
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 100,
          ),
          Center(
            child: SizedBox(
              height: 300,
              width: 300,
              child: Stack(
                fit: StackFit.expand,
                clipBehavior: Clip.none,

                children: [
                  Container(
                    height: 200,
                    width: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(200),
                      child: _image == null
                          ? const Text('No image selected.')
                          : Image.file(_image!,fit: BoxFit.fill,),
                    ),
                  ),
                  Positioned(
                    bottom: -20,
                    left: 80,
                      width: 280,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FloatingActionButton(
                            onPressed: () => _pickImage(ImageSource.gallery),
                            heroTag: 'galleryBtn',
                            child: const Icon(Icons.photo_library),
                          ),
                          const SizedBox(height: 10),
                          FloatingActionButton(
                            onPressed: () => _pickImage(ImageSource.camera),
                            heroTag: 'cameraBtn',
                            child: const Icon(Icons.camera_alt),
                          ),
                        ],
                  )
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: 50,
          ),
          ListTile(
              title:Text("Theme Mode"),
              trailing: Switch(
                  value: themePro.darkmode,
                  onChanged: (value)
                  {

                    themePro.update(dark: value);

                  }
              )
          ),
          OutlinedButton(onPressed: () async {
            await FirebaseAuth.instance.signOut();
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>splash()));
          }, child: Text("Logout"))
        ],
      ),
    );
  }
}



