import 'dart:developer';

import 'package:firebase_auth1/controller/auth_controller.dart';
import 'package:firebase_auth1/view/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';

class Register extends StatelessWidget {
  Register({super.key});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController comfirmController = TextEditingController();
  AuthController auth = AuthController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 80),
              child: Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.deepOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Create an account so you can explore your all the\n existing jobs",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 100),
            Container(
              width: 350,
              height: 60,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 218, 212, 212),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.deepOrangeAccent, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Email",
                    prefixIcon: Icon(Icons.email),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: 350,
              height: 60,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 218, 212, 212),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.deepOrangeAccent, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: "Password",
                    prefixIcon: Icon(Icons.remove_red_eye),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: 350,
              height: 60,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 218, 212, 212),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.deepOrangeAccent, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: comfirmController,
                  decoration: InputDecoration(
                    hintText: "Comfirm Password",
                    prefixIcon: Icon(Icons.no_encryption_gmailerrorred_sharp),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 30),
                  child: Text(
                    "Forgot Your Password?",
                    style: TextStyle(color: Colors.deepOrangeAccent),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                fixedSize: Size(350, 60),
                foregroundColor: Colors.white,
                backgroundColor: Colors.deepOrangeAccent,
              ),
              onPressed: () {
                if (passwordController.text == comfirmController.text) {
                  auth.register(
                    emailController.text.trim(),
                    passwordController.text.trim(),
                  );
                }
                Navigator.pop(context);
              },
              child: Text("Register", style: TextStyle(fontSize: 25)),
            ),
            SizedBox(height: 30),
            Text("Already have an Account?", style: TextStyle(fontSize: 15)),
            SizedBox(height: 100),
            Padding(
              padding: const EdgeInsets.only(left: 30, right: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(child: Divider(color: Colors.black)),
                  Text('  Or  '),
                  Expanded(child: Divider(color: Colors.black)),
                ],
              ),
            ),
            Text(
              "Or Continue With",
              style: TextStyle(fontSize: 15, color: Colors.deepOrangeAccent),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    "assets/image/google.png",
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    "assets/image/facebook.png",
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    "assets/image/github.png",
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
