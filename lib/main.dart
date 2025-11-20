import 'package:flutter/material.dart';
import 'package:project_akhir/homePage.dart';
import 'package:project_akhir/profile.dart';
import 'package:project_akhir/news.dart';
import 'package:project_akhir/notifications.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_akhir/splashscreen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:project_akhir/navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
