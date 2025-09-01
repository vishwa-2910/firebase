import 'package:authen2/firebase_options.dart';
import 'package:authen2/home.dart';
import 'package:authen2/responsive.dart';
import 'package:authen2/splash.dart';
import 'package:authen2/stack.dart';
import 'package:authen2/video.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Edit.dart';
import 'image.dart';
import 'login.dart';

Future<void> main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
      ChangeNotifierProvider(
          create: (context) =>ThemePr(),

          child:  MyApp()));

}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  Widget build(BuildContext context) {
    var themePro = Provider.of<ThemePr>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themePro.darkmode ? ThemeData.dark() : ThemeData.light(),
      home: stack(),
      builder: (context, child) => ResponsiveBreakpoints.builder(
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1920, name: DESKTOP),
          const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
        child: child!,
      ),
      initialRoute: '/',

    );
  }
}


class ThemePr extends ChangeNotifier
{
  bool darkmode = true;

  ThemePr() {
    loadTheme();
  }

  void update({required bool dark}) async{
    darkmode = dark;
    notifyListeners();
    final Prefs = await SharedPreferences.getInstance();
    await Prefs.setBool('isDarkMode', darkmode);
  }

  void loadTheme()async{
    final Prefs = await SharedPreferences.getInstance();
    darkmode = Prefs.getBool('isDarkMode')?? true;
    notifyListeners();
  }

  // update({required bool dark})
  // {
  //   darkmode = dark;
  //   notifyListeners();
  // }



}