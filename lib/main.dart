// import 'dart:io';

import 'package:app/views/screens/authentication/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // this to await for all the widget are initizalized e.e. rready or notl
  // Use the native configuration (google-services.json / GoogleService-Info.plist).
  // Calling `Firebase.initializeApp()` without manual options lets the
  // platform-side Firebase SDK load the configuration automatically.
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginScreen(),
    );
  }
}
