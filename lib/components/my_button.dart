import 'package:flutter/material.dart';

class MyButton extends StatefulWidget{
  const MyButton ({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      
      padding: const EdgeInsets.all(25),
      margin: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(8),
        )
      child: const Center(
        child: Text(
          'Entrar',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      )
  }

}











}