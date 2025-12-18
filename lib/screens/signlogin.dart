import 'package:flutter/material.dart';
import 'package:to_dolist_app/screens/custombutton.dart';
import 'package:to_dolist_app/screens/login.dart';
import 'package:to_dolist_app/screens/signup.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});
@override
State<StartPage> createState() => MyAppState();

}

class MyAppState extends State<StartPage> {

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
       backgroundColor: const Color.fromARGB(255, 227, 223, 245),
      
     

      body: 
         SizedBox(
            width: double.infinity,
            
           child: Center(
             child: Expanded(
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                    Image.asset("images/Light Mode Login.png"),
                   SizedBox(height: 20,),
            Text(
              "Get started by signing up!",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color.fromARGB(255, 28, 32, 241),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
             SizedBox(height: 20),
            Text(
              'login or sign up to start using/managing App ',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Color.fromARGB(255, 9, 14, 24),
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            Text(
              'you might get extra steps,if its your first time',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Color.fromARGB(255, 9, 14, 24),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
        
                      CustomButton(
                        text: "Sign up",
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignPage(),
                            ),
                          );
                        },
                      ),
               
                   SizedBox(height: 15,),
                 CustomButton(
                   text: "Login",
                   onTap: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (context) => LoginPage(),
                       ),
                     );
                   },
                 ),
               
               
                 ],
               ),
             ),
           ),
         ),

    );
  }

}
