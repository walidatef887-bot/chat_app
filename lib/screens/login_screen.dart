import 'package:chat_app/helper/const.dart';
import 'package:chat_app/screens/register_screen.dart';
import 'package:chat_app/widgets/custom_button.dart';
import 'package:chat_app/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 20,),
                Container(
                  width: 250,
                  height: 120,
                  child: Image.asset(
                    'assets/images/undraw_online-ad_t56y.png',
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 15,),
                Text(
                  'Chat App',
                  style: TextStyle(fontSize: 32, color: ConstClass.mainColor,fontFamily: 'Pacifico'),
                ),
                SizedBox(height: 40,),
                Row(
                  children: [
                    Text(
                      'Login',
                      style: TextStyle(fontSize: 24, color: ConstClass.mainColor),
                    ),
                  ],
                ),
                SizedBox(height: 20,),
                CustomTextField(text: 'Email'),
                SizedBox(height: 20,),
                CustomTextField(text: 'Password'),
                SizedBox(height: 20,),

                CustomButton(title: 'LOGIN'),
                Row(children: [
                  Text("Don't have an account ?"),
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterScreen()));
                  }, child: Text('Register Now',style: TextStyle(color: ConstClass.mainColor),))
                ],)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
