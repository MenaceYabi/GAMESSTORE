 import 'package:flutter/material.dart';

 class MyTextfield extends StatelessWidget {

   const MyTextfield({
     super.key,
     required this.hintText,
     required this.icon,
     required this.controller, 
     required  this.obscureText,
   });

    final String hintText;
    final IconData icon;
    final TextEditingController controller;
    final bool obscureText;

   @override
   Widget build(BuildContext context) {
     return TextField(
       controller: controller,
        obscureText: obscureText,
       decoration: InputDecoration(
         fillColor: Colors.grey.shade200,
         filled: true,
         hintText: hintText,
         icon: Icon(icon, color: const Color.fromARGB(255, 240, 236, 236),),
         focusedBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(30),
           borderSide: BorderSide.none
         ),
         enabledBorder: OutlineInputBorder(
           borderRadius: BorderRadius.circular(30),
           borderSide: BorderSide.none
         )
       ),
     );
   }
 }