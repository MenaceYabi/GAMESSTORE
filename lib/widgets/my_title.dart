import 'package:flutter/material.dart';

 class MyTitle extends StatelessWidget {

    const MyTitle({super.key , required this.icon});


     final IconData icon;

    @override
    Widget build(BuildContext context)
    {
       return Card(
           color: const Color.fromARGB(255, 250, 248, 248),
                     shadowColor: Colors.grey,
                     shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)
                     ),
                     child: 
                     Padding(
                       padding: const EdgeInsets.all(12.0),
                       child: Icon(Icons.apple_rounded , size: 49,),
                     ),

       );
    }
 }