import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_page.dart';
import 'home_page.dart';

/// AuthGate: beslist of de gebruiker is ingelogd
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        //  Nog aan het laden
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        //  Niet ingelogd → naar login
        if (!snapshot.hasData) {
          return const LoginPage();
        }

        //  Wel ingelogd → naar home
        return const HomePage();
      },
    );
  }
}