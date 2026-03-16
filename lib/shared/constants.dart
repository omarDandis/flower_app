import 'package:flutter/material.dart';

const decorationTextFeild = InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide.none,),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color.fromARGB(255, 227, 227, 227),
            width: 2.0,
          ),),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Color.fromARGB(255, 180, 180, 180),
            width: 2.0,
          ),
        ),
        filled: true,
        contentPadding: EdgeInsets.all(8.0),
      );