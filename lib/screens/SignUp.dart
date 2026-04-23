import 'package:final_project/screens/SignIn.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  bool isVisabol = true;
  var _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Container(
            width: double.infinity,
            height: 900,
            child: Form(
              key: _formKey,
              child: Column(

                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                Align(alignment: .topLeft,child: Icon(Icons.arrow_back,size: 40,)),
                Align(alignment: .topLeft,child: Text("Sign Up",style: TextStyle(color: Colors.black,fontWeight: .bold,fontSize: 30),)),
                Align(alignment:.topLeft,child: Text("Create account and choose favorite menu",style: TextStyle(color: Colors.grey,fontSize: 20,fontWeight: .normal),)),
                Align(alignment: .topLeft,child: Text("Name",style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: .bold),)),
                TextFormField(
                  validator: (value) => value!.length < 20
                      ? "Password can't be less than 8 characters"
                      : null,
                  controller: nameController,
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
                    hintText: "example",
                    labelText: "Enter your Name",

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
                  controller: emailController,
                  validator: (value) => value!.isEmpty
                      ? "Enter Your Email"
                      : value.isValidEmail()
                      ? null
                      : "Enter valid Email",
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
                ElevatedButton(
                  onPressed: () {
                    if(_formKey.currentState!.validate()){
                      Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => signin()));

                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff54408C),
                    minimumSize: Size(double.infinity, 60),
                  ),
                  child: Text(
                    "Register",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: .bold,
                      fontSize: 25,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Have an account? ",
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: .bold,
                        fontSize: 20,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => signin()));
                      },
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          color: Color(0xff54408C),
                          fontWeight: .bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 100,),
                Text(
                  "By clicking Register, you agree to our  ",
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: .bold,
                    fontSize: 20,
                  ),
                ),

                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Terms and Data Policy.",
                    style: TextStyle(
                      color: Color(0xff54408C),
                      fontWeight: .bold,
                      fontSize: 20,
                    ),
                  ),
                ),


              ],),
            ),
          ),

        ),
      ),

    );
  }
}
