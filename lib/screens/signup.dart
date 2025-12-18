// ignore: file_names
import 'package:flutter/material.dart';
import 'package:to_dolist_app/db/db_helper.dart';
import 'package:to_dolist_app/screens/custombutton.dart';
import 'package:to_dolist_app/screens/swipping.dart';

class SignPage extends StatefulWidget {
  const SignPage({super.key});

  @override
  State<SignPage> createState() => _SignPageState();
}

class _SignPageState extends State<SignPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 223, 245),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 110, 48, 246),
        centerTitle: true,
        title: const Text(
          'Sign up',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView( 
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("images/Light Mode Login.png"),
                const SizedBox(height: 15),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: TextFormField(
                    controller: usernameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Username required';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.person),
                      hintText: "Enter user name",
                      filled: true,
                      fillColor: const Color.fromARGB(255, 248, 247, 249),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: TextFormField(
                    controller: emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) return 'Email required';
                      final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                      if (!regex.hasMatch(value)) return 'Enter valid email';
                      return null;
                    },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.email),
                      hintText: "Enter user email",
                      filled: true,
                      fillColor: const Color.fromARGB(255, 248, 247, 249),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 15),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: TextFormField(
                    controller: passwordController,
                    obscureText: _obscurePassword,
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return 'Min 6 characters';
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword ? Icons.visibility_off : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                      hintText: "Enter password",
                      filled: true,
                      fillColor: const Color.fromARGB(255, 248, 247, 249),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // SignUp Button
                CustomButton(
                  text: "Sign up",
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      // تحقق من الإيميل قبل الإدخال
                      bool exists = await DataBaseUser.instance
                          .isEmailExists(emailController.text);
                      if (exists) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Email already registered")),
                        );
                        return;
                      }

                      // إضافة المستخدم وجلب الـ id مباشرة
                      int userId = await DataBaseUser.instance.insertUser(
                        usernameController.text,
                        emailController.text,
                        passwordController.text,
                      );

                      // تنظيف الحقول بعد التسجيل
                      usernameController.clear();
                      emailController.clear();
                      passwordController.clear();

                      // الانتقال إلى الصفحة الرئيسية مع userId
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SwipWithPages(userId: userId),
                        ),
                      );
                    }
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
