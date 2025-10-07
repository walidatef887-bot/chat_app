import 'package:chat_app/helper/const.dart';
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String? text;
  Function(String)? onChanged;

  CustomTextField({super.key, this.text, this.onChanged});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: ConstClass.mainColor),
        ),
        hintText: text,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ConstClass.mainColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ConstClass.mainColor),
        ),
      ),
    );
  }
}
