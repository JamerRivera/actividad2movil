import 'package:flutter/material.dart';

// IMPORTS
import 'package:counter_appv2/presentation/screen/home_screen.dart';
import 'package:counter_appv2/presentation/screen/login_screen.dart';
import 'package:counter_appv2/presentation/screen/screen_one.dart';
import 'package:counter_appv2/presentation/screen/screen_two.dart';
import 'package:counter_appv2/presentation/screen/screen_three.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => Homescreen(),
        '/login': (context) => LoginScreen(),
        '/screen1': (context) => ScreenOne(),
        '/screen2': (context) => ScreenTwo(),
        '/screen3': (context) => ScreenThree(),
      },
    );
  }
}
