import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; // <-- Add this line
import 'package:modernlogintute/pages/login_page.dart';
import 'home_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(), // Fixed typo
        builder: (context, snapshot) {
          // user is logged in
          if (snapshot.hasData) {
            return const HomePage(); // Navigate to home page
          } else {
            return LoginPage(); // Navigate to login page
          }
        },
      ),
    );
  }
}
