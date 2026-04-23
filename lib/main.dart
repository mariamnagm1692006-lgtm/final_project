import 'package:final_project/screens/Home_screen.dart';
import 'package:final_project/screens/Notifilication.dart';
import 'package:final_project/screens/SignIn.dart';
import 'package:final_project/screens/SignUp.dart';
import 'package:final_project/screens/Splash_Screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp()

  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: splashScreen(),

    );
  }
}
