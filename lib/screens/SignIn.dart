import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'Home_screen.dart';
import 'SignUp.dart';

class signin extends StatefulWidget {
  const signin({super.key});

  @override
  State<signin> createState() => _signinState();
}

class _signinState extends State<signin> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var _formKey = GlobalKey<FormState>();
  bool isVisabol = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Container(
            width: double.infinity,
            height: 700,
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Align(
                    alignment: .topLeft,
                    child: Text(
                      "Welcom Back 👋",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: .bold,
                        fontSize: 30,
                      ),
                    ),
                  ),
                  Align(
                    alignment: .topLeft,
                    child: Text(
                      "Sign to your account",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 23,
                        fontWeight: .normal,
                      ),
                    ),
                  ),
                  Align(
                    alignment: .topLeft,
                    child: Text(
                      "Email",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: .bold,
                      ),
                    ),
                  ),
                  TextFormField(
                    validator: (value) => value!.isEmpty
                        ? "Enter Your Email"
                        : value.isValidEmail()
                        ? null
                        : "Enter valid Email",
                    controller: emailController,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(width: 2, color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: Color(0xff54408C),
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: Color(0xff54408C),
                        ),
                      ),
                      hintText: "example@gmail.com",
                      labelText: "Enter your email",
                      suffixIcon: Icon(Icons.email),
                    ),
                  ),
                  Align(
                    alignment: .topLeft,
                    child: Text(
                      "Password",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: .bold,
                      ),
                    ),
                  ),

                  TextFormField(
                    validator: (value) => value!.length < 8
                        ? "Password can't be less than 8 characters"
                        : null,
                    controller: passwordController,
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(width: 2, color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: Color(0xff54408C),
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          width: 2,
                          color: Color(0xff54408C),
                        ),
                      ),
                      hintText: "*********",
                      labelText: "Enter your Password",
                      suffixIcon: IconButton(
                        onPressed: () {
                          isVisabol = !isVisabol;
                          setState(() {});
                        },
                        icon: Icon(
                          isVisabol ? Icons.visibility : Icons.visibility_off,
                        ),
                      ),

                    ),
                    obscureText: isVisabol,
                  ),
                  Align(
                    alignment: .topLeft,
                    child: TextButton(
                      onPressed: () {},
                      child: Text(
                        "Forget Password?",
                        style: TextStyle(
                          color: Color(0xff54408C),
                          fontWeight: .bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if(_formKey.currentState!.validate()){
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => home()),
                              (route) => false,
                        );

                      }

                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff54408C),
                      minimumSize: Size(double.infinity, 60),
                    ),
                    child: Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: .bold,
                        fontSize: 25,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: .bold,
                          fontSize: 20,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => signup()),
                          );
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            color: Color(0xff54408C),
                            fontWeight: .bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 25,
                    children: [
                      Expanded(
                        child: Divider(thickness: 2, color: Colors.grey),
                      ),
                      Text(
                        " Or With",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: .bold,
                          fontSize: 15,
                        ),
                      ),
                      Expanded(
                        child: Divider(thickness: 2, color: Colors.grey),
                      ),
                    ],
                  ),

                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,

                      minimumSize: Size(double.infinity, 60),
                      side: BorderSide(width: 0.5, color: Colors.grey),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/images/google.png"),
                        Text(
                          "Sign in with Google",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: .normal,
                            fontSize: 25,
                          ),
                        ),
                      ],
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,

                      minimumSize: Size(double.infinity, 60),
                      side: BorderSide(width: 0.5, color: Colors.grey),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.apple),
                        Text(
                          "Sign in with Apple",
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: .normal,
                            fontSize: 25,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension EmailValidator on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }
}
