import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {

  final String text;
  final VoidCallback onTap;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 50,
      child: ElevatedButton(
        /////////////////////////////
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor:Color.fromARGB(255, 110, 48, 246),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
            side: const BorderSide(
              color: Color.fromARGB(255, 247, 245, 247),
              width: 2,
            ),
          ),
        ),
        ///////////////////////////
        child: Text(
          text,
          style: const TextStyle(
            color: Color.fromARGB(255, 247, 246, 246),
            fontSize: 17,
          ),
        ),
      ),
    );
  }
}
