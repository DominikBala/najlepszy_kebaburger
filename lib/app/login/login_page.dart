import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  var errorMessage = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Zaloguj się'),
            SizedBox(height: 20),
            TextField(
              controller: widget.emailController,
              decoration: InputDecoration(hintText: 'E-mail'),
            ),
            SizedBox(height: 20),
            TextField(
              controller: widget.passwordController,
              obscureText: true,
              decoration: InputDecoration(hintText: 'Hasło'),
            ),
            SizedBox(height: 20),
            Text(errorMessage),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                try {
                  await FirebaseAuth.instance.signInWithEmailAndPassword(
                    email: widget.emailController.text,
                    password: widget.passwordController.text,
                  );
                } catch (error) {
                  setState(() {
                    errorMessage = 'Coś poszło nie tak';
                  });
                }
              },
              child: Text('Zaloguj się'),
            ),
          ],
        ),
      ),
    );
  }
}
