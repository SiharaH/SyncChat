import 'package:flutter/material.dart';
import 'package:syncchat/components/my_button.dart';
import 'package:syncchat/components/my_textfield.dart';
import 'package:syncchat/services/auth/auth_service.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  //tap to show register page
  final void Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  void register( BuildContext context) {
    //get auth service
    final _auth = AuthService();

    _auth.signUpWithEmailPassword(
      emailController.text,
      passwordController.text,
    );
    // if password match => create user
    if (passwordController.text == confirmPasswordController.text) {
      try {
        _auth.signUpWithEmailPassword(
          emailController.text,
          passwordController.text,
        );
      } catch (e) {
        showDialog(context: context, 
          builder: (context) => AlertDialog(
            title: Text(e.toString()),
          ));
      }
    }else {
      showDialog(context: context, 
        builder: (context) => AlertDialog(
          title: Text("Password do not match"),
        ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //logo
            Icon(
              Icons.message,
              size: 60,
              color: Theme.of(context).colorScheme.primary,
            ),

            //Icon
            const SizedBox(height: 50),

            //welcome back message
            Text(
              "Let's create an account for you!",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            const SizedBox(height: 25),

            //email textfield
            MyTextField(
              hintText: "Email",
              controller: emailController,
            ),
            const SizedBox(height: 10),

            //password textfield
            MyTextField(
              hintText: "Password",
              controller: passwordController,
            ),

            const SizedBox(height: 25),

            // confirm password textfield
            MyTextField(
              hintText: "Confirm Password",
              controller: confirmPasswordController,
            ),
            const SizedBox(height: 25),

            //register button
            MyButton(
              text: "Register",
              onTap: () => register(context),
            ),
            const SizedBox(height: 50), 

            //already have an account?
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account?",

                  style: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Login now",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}