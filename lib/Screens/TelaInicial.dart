import 'package:flutter/material.dart';
import 'package:portifolio/Screens/socialmedia.dart';
import 'package:portifolio/components/descricao.dart';
import 'package:portifolio/components/foto.dart';

class Telainicial extends StatefulWidget {
  const Telainicial({super.key});

  @override
  State<Telainicial> createState() => _TelainicialState();
}

class _TelainicialState extends State<Telainicial> {
  bool curtido = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          "Meu Portifólio",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),

      body: Center(
        child: Column(
          children: [
            Foto(urlimagem: 'assets/minhafoto.jpg'),
            SizedBox(height: 25),

            Descricao(
              texto: "Biel Santos - DS19 \nSou estudante no Senai Roberto Mange \nAprendiz em soluções digitais",
              cor: Colors.white,
            ),

            SizedBox(height: 30),

            Descricao(
              texto: "Este portifólio tem como propósito aplicar meus conhecimentos nas aulas de Mobile. "
                  "Abaixo estão algumas das minhas redes sociais caso queiram entrar em contato",
              cor: Colors.white,
            ),
              SizedBox(height: 30),

            
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Socialmedia()),
                );
              },
              child: Text(
                "Ver Redes Sociais",
                style: TextStyle(color: Colors.white),
              ),
            ),

            SizedBox(height: 20),

          
            IconButton(onPressed: () {
                setState(() {
                  curtido = !curtido;
                });
              },
              icon: Icon(curtido ? Icons.favorite : Icons.favorite_border,
                color: curtido ? Colors.red : Colors.white,
                size: 40,
                
              ),
            ),
            
          
          ],
        ),
      ),
    );
  }
}