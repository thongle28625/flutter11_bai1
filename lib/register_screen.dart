import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() =>
      _RegisterScreenState();
}

class _RegisterScreenState
    extends State<RegisterScreen> {

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final TextEditingController email =
  TextEditingController();

  final TextEditingController password =
  TextEditingController();

  Future<void> register() async {
    try {
      await _auth
          .createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content:
          Text("Đăng ký thành công"),
        ),
      );

      Navigator.pop(context);

    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
        const Text("Đăng ký"),
      ),
      body: Padding(
        padding:
        const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: email,
              decoration:
              const InputDecoration(
                labelText: "Email",
              ),
            ),

            TextField(
              controller: password,
              obscureText: true,
              decoration:
              const InputDecoration(
                labelText: "Password",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: register,
              child:
              const Text("Đăng ký"),
            )
          ],
        ),
      ),
    );
  }
}