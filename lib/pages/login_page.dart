import 'package:confido/components/my_button.dart';
import 'package:confido/components/my_textfield.dart';
import 'package:confido/components/square_tile.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LogInPage extends StatefulWidget {
  LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  // text editing controllers
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  // Sign In Method
  void signUserIn() async {
    //SHOW LOADING CIRCLE
    showDialog(
      context: context,
      builder: (context) {
        return const Center(child: CircularProgressIndicator());
      },
    );
    //TRY SIGN IN
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text,
      );

      print('Login successful!');
      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      print('Firebase error: ${e.code}');
      Navigator.pop(context);

      if (e.code == 'user-not-found') {
        wrongErrorMessage('No user found for that email');
      } else if (e.code == 'wrong-password') {
        wrongErrorMessage('Wrong password');
      } else if (e.code == 'invalid-credential') {
        wrongErrorMessage('Invalid email or password');
      } else {
        wrongErrorMessage('An authentication error occurred');
      }
    }

    //POP THE LOADING CIRCLE

  }

  //WRONG ERROR MESSAGE
  void wrongErrorMessage(String errorMessage) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(title: Text(errorMessage));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 50),
              //LOGO
              const Icon(Icons.lock, size: 100),
              //WELCOME BACK, YOUVE BEEN MISSED!

              const SizedBox(height: 50),

              Text(
                "Welcome back, You have been missed! ",
                style: TextStyle(color: Colors.grey[700], fontSize: 16),
              ),

              const SizedBox(height: 25),

              //EMAIL TEXTFIELD
              MyTextField(
                controller: emailController,
                hintText: 'Email',
                obsureText: false,
              ),

              const SizedBox(height: 10),
              //PASSWORD TEXTFIELD
              MyTextField(
                controller: passwordController,
                hintText: 'Password',
                obsureText: true,
              ),

              const SizedBox(height: 10),

              //FORGOT PASSWORD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Forgot Password?",
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              //SIGN IN BUTTON
              MyButton(onTap: signUserIn, buttonText: "Sign In"),

              const SizedBox(height: 50),

              //OR CONTINUE WITH
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(thickness: 0.5, color: Colors.grey[400]),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10.0),
                      child: Text(
                        'Or continue with',
                        style: TextStyle(color: Colors.grey[700]),
                      ),
                    ),

                    Expanded(
                      child: Divider(thickness: 0.5, color: Colors.grey[400]),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 50),
              //GOOGLE + APPLE SIGN IN  BUTTONS

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  //google button
                  SquareTile(imagePath: 'lib/images/google.png'),

                  SizedBox(width: 25),
                  //Apple button
                  SquareTile(imagePath: 'lib/images/apple.png'),
                ],
              ),
              //NOT A MEMBER? REGISTER NOW
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Not a member?",
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 2),
                  const Text(
                    "Register",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
