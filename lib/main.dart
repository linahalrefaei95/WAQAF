import 'package:flutter/material.dart';
import 'login_screen .dart';
import 'package:firebase_core/firebase_core.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const WaqafApp());
}

class WaqafApp extends StatelessWidget {
  const WaqafApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WAQAF',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 196, 233, 236),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 45, 52, 128),
        ),
      ),
      
      home:  LoginScreen(), 
    );
  }
}
