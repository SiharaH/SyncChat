import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:syncchat/services/auth/login_or_register.dart';
import 'package:syncchat/pages/home_page.dart';


class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(stream: FirebaseAuth.instance.authStateChanges(), builder: (context, snapshot) {
        if (snapshot.hasData) {
          return const HomePage(); // Replace with your main app content
        } else {
          return const LoginOrRegister(); // Replace with your login page
        }
      })
    );
  }
}