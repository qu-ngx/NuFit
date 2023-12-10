import 'package:nufit/components/my_textfield.dart';
import 'package:nufit/components/loginout_button.dart';
import 'package:nufit/components/square_tile.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:nufit/services/auth_service.dart';

class LoginPage extends StatefulWidget {
  final Function()? onTap;
  const LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  void signUserIn() async {
    // try sign in
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text, password: passwordController.text);
      // ignore: use_build_context_synchronously
    } on FirebaseAuthException catch (e) {
      // Pop the loading circles
      // ignore: use_build_context_synchronously
      // Catch errors with messages to users
      switch (e.code) {
        case 'user-not-found':
          errorLogInMessage(
              "There is no account with the listing information. Please try again or create a new account!");
        case 'invalid-email':
          errorLogInMessage("Invalid email. Please check email again!");
        case 'user-disabled':
          errorLogInMessage(
              "Your account is locked. Please contact the admin for more!");
        case 'wrong-password':
          errorLogInMessage("Invalid password for existed account");
      }
    }
  }

  void errorLogInMessage(String errorMessage) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
            backgroundColor: Colors.red,
            title: Center(
              child: Text(
                errorMessage,
                style: const TextStyle(color: Colors.white),
              ),
            ));
      },
    );
  }

}
