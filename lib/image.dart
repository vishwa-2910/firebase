import 'dart:io';
import 'package:authen2/theme.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import 'main.dart';

class ImagePickerPage extends StatefulWidget {
  const ImagePickerPage({super.key});

  @override
  State<ImagePickerPage> createState() => _ImagePickerPageState();
}

class _ImagePickerPageState extends State<ImagePickerPage> {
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
      appBar: AppBar(title: const Text('Image Picker')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 50.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: _image == null
                          ? const Text('No image selected.')
                  : Image.file(_image!,),
            ),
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
        ],
      ),
      floatingActionButton: Column(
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
      ),
    );
  }
}
