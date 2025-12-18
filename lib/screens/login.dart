import 'package:flutter/material.dart';
import 'package:to_dolist_app/db/db_helper.dart';
import 'package:to_dolist_app/screens/custombutton.dart';
import 'package:to_dolist_app/screens/signup.dart';
import 'package:to_dolist_app/screens/swipping.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

@override

State<LoginPage> createState() => MyAppState();

}
bool _obscurePassword = true;
final _formKey = GlobalKey<FormState>();

final TextEditingController emailController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

class MyAppState extends State<LoginPage> {
  
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
       backgroundColor: const Color.fromARGB(255, 227, 223, 245),
      
       appBar:AppBar(
        backgroundColor: Color.fromARGB(255, 110, 48, 246),
        centerTitle: true,
        title: Text(
      'Login',
      style: TextStyle(
        color: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
        ),),
     

      body: SizedBox(
            width: double.infinity,
            
           child: Center(
             child: Form(
               key: _formKey,
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                    
                    Image.asset("images/Light Mode Login.png"),
                 SizedBox(height: 20,),
                      Padding(
                     padding: const EdgeInsets.only(left:50 ,right:50 ),
                     child: SizedBox(
                       width: double.infinity,  
                       height: 50,  
                       child: TextFormField(
                         controller: emailController,
                         keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Email required';
                          }
                          final regex =
                              RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                          if (!regex.hasMatch(value)) {
                            return 'Enter valid email';
                          }
                          return null;
                        },
               
                         style: TextStyle(
                           color: Colors.black,
                           fontSize: 16,
                         ),
                         decoration: InputDecoration(
                           floatingLabelBehavior: FloatingLabelBehavior.auto,
                           prefixIcon: Icon(Icons.email, 
                           color: const Color.fromARGB(255, 10, 7, 11),), 
                           hintText: "Enter user email",
                           hintStyle: TextStyle(color: const Color.fromARGB(255, 11, 4, 13),),
                           filled: true,
                           fillColor: const Color.fromARGB(255, 248, 247, 249),
                           border: 
                           OutlineInputBorder(
                             borderRadius: BorderRadius.circular(15),
                             borderSide: BorderSide(
                               color: const Color.fromARGB(255, 250, 227, 252), 
                               width: 2,          
                             ),
                           ),
                           enabledBorder: OutlineInputBorder(
                             borderRadius: BorderRadius.circular(25),
                             borderSide: BorderSide(color: const Color.fromARGB(255, 253, 252, 253), width: 2),
                           ),
                           focusedBorder: OutlineInputBorder(
                             borderRadius: BorderRadius.circular(25),
                             borderSide: BorderSide(color:const Color.fromARGB(255, 37, 43, 57),
                              width: 2),
                           ),
                         ),
                       ),
                     ),
                   ),
                    
                          SizedBox(height: 20,),
                   Padding(
                     padding: const EdgeInsets.only(left:50 ,right:50 ),
                     child: SizedBox(
                       width: double.infinity,  
                       height: 50,  
                       child: TextFormField(
                          obscureText: _obscurePassword, 
                           controller: passwordController,
                        
                          validator: (value) {
                            if (value == null || value.length < 6) {
                              return 'Password must be at least 6 characters';
                            }
                            return null;
                          },
                         style: TextStyle(
                           color: Colors.black,
                           fontSize: 16,
                         ),
                         decoration: InputDecoration(
                           floatingLabelBehavior: FloatingLabelBehavior.auto,
                           prefixIcon: Icon(Icons.lock, 
                           color: const Color.fromARGB(255, 15, 9, 17),),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.only(right: 15),
                              child: IconButton(
                               icon: Icon( _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                 color: Color.fromARGB(255, 14, 7, 16), ),
                               onPressed: () {
                                 setState(() {
                                   _obscurePassword = !_obscurePassword; 
                                 });
                               },
                                                            ),
                            ), 
                           hintText: "Enter password",
                           hintStyle: TextStyle(color: const Color.fromARGB(255, 10, 4, 11),),
                           filled: true,
                           fillColor: const Color.fromARGB(255, 248, 247, 249),
                           border: 
                           OutlineInputBorder(
                             borderRadius: BorderRadius.circular(15),
                             borderSide: BorderSide(
                               color: const Color.fromARGB(255, 250, 227, 252), 
                               width: 2,          
                             ),
                           ),
                           enabledBorder: OutlineInputBorder(
                             borderRadius: BorderRadius.circular(25),
                             borderSide: BorderSide(color: const Color.fromARGB(255, 253, 252, 253), width: 2),
                           ),
                           focusedBorder: OutlineInputBorder(
                             borderRadius: BorderRadius.circular(25),
                             borderSide: BorderSide(color:const Color.fromARGB(255, 37, 43, 57),
                              width: 2),
                           ),
                         ),
                       ),
                     ),
                   ),
                          SizedBox(height: 20,),
                        CustomButton(
  text: "Login",
  onTap: () async {
    if (_formKey.currentState!.validate()) {
      try {
        final user = await DataBaseUser.instance.loginUser(
          emailController.text,
          passwordController.text,
        );

        if (user != null) {
           int userId = user['id'];
            Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => SwipWithPages(userId: userId),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Email or Password incorrect")),
          );
        }
      } catch (e) {
        print("Error in login: $e");
        rethrow;
      }
    }
  },
),

             
                  SizedBox(height: 20,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Text("Don't have an account?  ",
                     style: TextStyle(
                       fontSize:15 ,
                       color:Colors.black ),
                       ),
                      GestureDetector(
                       onTap: (){
                          Navigator.push(
                             context,
                             MaterialPageRoute(builder: (context) => SignPage()),
                           );
                       },
                        child: Text("  Signup",
                         style: TextStyle(
                         fontSize:15 ,
                         fontWeight: FontWeight.bold,
                         color:Colors.black ),
                         ),
                      ),
                   ],
                 )
                 ],
               ),
             ),
           ),
         ),
   
   
    );
  }

}
