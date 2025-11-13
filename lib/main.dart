// --- main.dart ---
import 'package:flutter/material.dart';
import 'package:lagi/home_page.dart';
import 'package:lagi/splashcreen.dart';
import 'package:lagi/WeatherPage.dart'; 
import 'package:lagi/ContactPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/homepage': (context) => const HomePage(),
        '/weather': (context) => const WeatherPage(),
        '/contact': (context) => const ContactPage() 
      },
    );
  }
}