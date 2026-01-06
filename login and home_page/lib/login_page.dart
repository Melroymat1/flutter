import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';
import 'textview.dart';   // << IMPORT REUSABLE WIDGETS

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  bool hide = true;
  bool remember = false;
  String email = "";
  String password = "";
  bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(email);
  }
  void login() async {
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Email cannot be empty")),
      );
      return;
    }
    if (!isValidEmail(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter a valid email")),
      );
      return;
    }
    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password cannot be empty")),
      );
      return;
    }
    if (email == "monster@gmail.com" && password == "monster") {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("login", true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Successful")),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
      );
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Wrong email or password")),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: SizedBox(
          width: 400,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  headingText("Welcome Back"),
                  const SizedBox(height: 10),
                  const Text("Please sign in to your account"),
                  const SizedBox(height: 30),
                  customTextField(
                    label: "Email",
                    icon: Icons.person,
                    onChanged: (v) => email = v,
                  ),
                  const SizedBox(height: 15),
                  customTextField(
                    label: "Password",
                    icon: Icons.lock,
                    obscure: hide,
                    suffix: IconButton(
                      icon: Icon(
                        hide ? Icons.visibility : Icons.visibility_off,
                      ),
                      onPressed: () =>
                          setState(() => hide = !hide),
                    ),
                    onChanged: (v) => password = v,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: remember,
                            onChanged: (v) =>
                                setState(() => remember = v!),
                          ),
                          const Text("Remember Me"),
                        ],
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text("Forgot Password"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  primaryButton("Sign in", login),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
