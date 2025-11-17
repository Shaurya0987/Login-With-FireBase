import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> logout(BuildContext context) async {
    // Sign out from Google
    final googleSignIn = GoogleSignIn();
    await googleSignIn.signOut();

    // Sign out from Firebase
    await FirebaseAuth.instance.signOut();

    // Navigate to login screen
    Navigator.pushReplacementNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          )
        ],
      ),
      body: const Center(
        child: Text(
          "You are logged in!",
          style: TextStyle(fontSize: 32),
        ),
      ),
    );
  }
}
