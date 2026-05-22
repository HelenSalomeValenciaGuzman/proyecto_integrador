import 'package:firebase_core/firebase_core.dart';

import 'package:flutter/material.dart';
import 'package:reports/firebase_options.dart';
import 'package:reports/screens/auth_wrapper.dart';
import 'package:reports/screens/home_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App Auth',
      home: const AuthWrapper(),
      routes: {
        'home_screen': (context) =>HomeScreen()
      },
    );
  }
}