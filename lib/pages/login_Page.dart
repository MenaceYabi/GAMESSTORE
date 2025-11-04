
// ignore_for_file: camel_case_types


import 'package:flutter/material.dart';
import 'package:game_video/widgets/my_textfield.dart';
import 'package:game_video/widgets/my_title.dart';


 class loginPage extends StatefulWidget {
    loginPage({super.key});

    final passwordController = TextEditingController();  

   void passwordValidedator() {
     String password = passwordController.text.trim();
     if (password.length < 6) {
       ("Mot de passe trop court");
     } else {
       ("Mot de passe valide");
     }
   }

   @override
   State<loginPage> createState() => _loginPageState();
 }


  class _loginPageState extends State<loginPage> {
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: const Color.fromARGB(255, 73, 72, 141),
        body: 
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: SafeArea(child: 
            Column(
              spacing: 14,
              mainAxisAlignment:  MainAxisAlignment.center,
              children: [
                //LOGO APPLICATION  
                Row(
                  children: [
                    Icon(Icons.gamepad_sharp, color: Colors.white, size: 50,),
                    Text("GAMESTRORE", style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold
                    ),
                    )
                  ],
                ),
                 Text("Decouvrez des jeux incroyables", style: TextStyle( color: Colors.white,fontSize: 20,  ),),
               
                MyTextfield(
                  hintText: "Pseudo",
                  icon: Icons.person_2_sharp,
                  controller: TextEditingController(),
                  obscureText: false,
            
                ),
            
                SizedBox(height: 20,),
            
                MyTextfield(
                  hintText: "Mot de passe",
                  icon: Icons.lock,
                  obscureText: true,
                  controller: TextEditingController(), 
               
                
                ),
              
                 Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                     TextButton(
                      onPressed: () {},
                      child: Text("Mot de passe oublie?", style: TextStyle(color: Colors.black38 
                       , fontWeight: FontWeight.bold),),
                     ),
                  ],
                 ),
               
                 InkWell(
                   child: Container(
                   padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(30)
                    ),
                     child: Center(
                       
                         child: Text("Se connecter", style: TextStyle(
                           color: const Color.fromARGB(255, 0, 0, 0),
                           fontWeight: FontWeight.bold,
                           fontSize: 18
                         ),
                         ),
                     ),
                   ),
                 ),
                
                SizedBox(height: 20,),
                 RichText(text: TextSpan(
                  style: TextStyle(
                    fontSize: 16  , color: const Color.fromARGB(255, 19, 13, 13),
                     fontWeight: FontWeight.bold,
                  ),
                    children: [
                        TextSpan(
                          text: "Vous n'avez pas de compte?",
                        ),
                        TextSpan(
                          text: " S'inscrire",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 90, 59, 59),
                          ),
                        ),
                    ]
                 ),
                 ),

           Padding(padding: EdgeInsets.symmetric(horizontal: 70),
             child: Row(
               children: [
                  //ligne divider
                  Expanded(
                    child: Divider(
                      thickness: 1,
                      color: Colors.grey,
                    ),
                  ),
                  //Text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text("Continuer avec ", style: TextStyle(
                      color: const Color.fromARGB(255, 31, 22, 22),
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                  ),
                  //ligne divide
                  Expanded(
                    child: Divider(
                      thickness: 1,
                      color: Colors.grey,
                    ),
                  ),
              
               ],
             )
           ),
            SizedBox(height: 20,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyTitle(icon:   Icons.apple_rounded,),
                SizedBox(width: 25,),
                MyTitle(icon: Icons.g_mobiledata_rounded,),
                
              ],
            ),
              ],
            ),
          ),
          ),
      );
    }
  }
