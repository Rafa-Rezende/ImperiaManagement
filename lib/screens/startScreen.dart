import 'package:flutter/material.dart';
import '../widgets/login_form.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 60),
                  const Icon(Icons.business_center,
                      size: 100, color: Colors.deepPurple),
                  const SizedBox(height: 20),
                  const Text(
                    'Imperia Management',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 40),
                  const LoginForm(),
                ],
              )
        )
      ),
    );
  }
}