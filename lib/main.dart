import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'auth_gate.dart';
import 'home_page.dart';
import 'restaurant_page.dart';

void testFirestore() async {
  await FirebaseFirestore.instance.collection('test').add({
    'time': DateTime.now().toString(),
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Festival App',
      debugShowCheckedModeBanner: false,

      //  AuthGate beslist nu automatisch of je naar Login of Home gaat
      home: const AuthGate(),

      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const HomePage(),
        '/restaurants': (context) => const RestaurantsPage(),
      },

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
    );
  }
}