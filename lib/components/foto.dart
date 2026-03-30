import 'package:flutter/material.dart';

class Foto extends StatelessWidget {
  final String urlimagem;

  const Foto({super.key, required this.urlimagem});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Container(
        width: 350,
        height: 350,
        child: ClipOval(
          child: Image.asset(
            urlimagem,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}