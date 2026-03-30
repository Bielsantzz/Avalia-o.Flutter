import 'package:flutter/material.dart';
import 'package:portifolio/Screens/TelaInicial.dart';

void main() {
  runApp(const Myportifolio());
}

class Myportifolio extends StatelessWidget {
  const Myportifolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Telainicial()

    );
  }
}



