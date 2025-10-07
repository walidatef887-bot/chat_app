import 'package:chat_app/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../helper/const.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class RegisterScreen extends StatelessWidget {
  String? email;
  String? password;

  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 15),
                Container(
                  width: 250,
                  height: 120,
                  child: Image.asset(
                    'assets/images/undraw_sign-up_qamz.png',
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'Chat App',
                  style: TextStyle(
                    fontSize: 32,
                    color: ConstClass.mainColor,
                    fontFamily: 'Pacifico',
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  children: [
                    Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 24,
                        color: ConstClass.mainColor,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                CustomTextField(text: 'Full Name'),
                SizedBox(height: 20),
                CustomTextField(
                  onChanged: (data) {
                    email = data;
                  },
                  text: 'Email',
                ),
                SizedBox(height: 20),
                CustomTextField(
                  onChanged: (data) {
                    password = data;
                  },
                  text: 'Password',
                ),
                SizedBox(height: 20),
                CustomTextField(text: 'Confirm Password'),
                SizedBox(height: 20),
                CustomButton(onTap: () async {
                 /* var auth = FirebaseAuth.instance;
                  UserCredential userCredential =await auth.createUserWithEmailAndPassword(
                    email: email!,
                    password: password!,

                  );
                  */
                }, title: 'Sign Up'),
                Row(
                  children: [
                    Text("Already have an account ?"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Sign In',
                        style: TextStyle(color: ConstClass.mainColor),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
