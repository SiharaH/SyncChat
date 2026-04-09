import 'package:flutter/material.dart';
import 'package:syncchat/components/my_textfield.dart';
import 'package:syncchat/components/my_button.dart';

class LoginPage extends StatelessWidget {

  // email & pw text controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  //tap to show register page
  final void Function()? onTap;
  LoginPage({super.key, required this.onTap});

  //login method
  void login() {
    //login logic
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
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
              "Welcome back!",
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

            //login button
            MyButton(
              text: "Log In",
              onTap: login,
            ),
            const SizedBox(height: 50), 

            //register now
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Not a member?",
                  style: TextStyle(color: Theme.of(context).colorScheme.primary),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Register now",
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
