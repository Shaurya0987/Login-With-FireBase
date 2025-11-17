import 'package:firebaselogin/auth_service.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final googleAuth = GoogleAuthService();

    return Scaffold(
      appBar: AppBar(title: const Text("Social Login")),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.login),
          label: const Text("Continue with Google"),
          onPressed: () async {
            try {
              final user = await googleAuth.signInWithGoogle(context: context);

              if (user != null) {
                Navigator.pushReplacementNamed(context, '/home');
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Google login canceled")),
                );
              }
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error: $e")),
              );
            }
          },
        ),
      ),
    );
  }
}
