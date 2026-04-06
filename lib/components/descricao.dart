import 'package:flutter/material.dart';

class Descricao extends StatelessWidget {
    String texto;
    Color cor;
    Descricao({super.key, required this.texto, required this.cor});



  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.5,
      height: MediaQuery.of(context).size.height * 0.1,
      decoration: BoxDecoration(
        color: Colors.deepOrange,
        borderRadius: BorderRadius.circular(30)
      ),
      
      
      child: Center(
        child: Text(
          texto,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: cor,
            fontSize: 16,
            fontWeight: FontWeight.bold
          ),
          ),
      ),
    );
      
  }}