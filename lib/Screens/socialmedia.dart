import 'package:flutter/material.dart';
import 'package:portifolio/components/link.dart';

class Socialmedia extends StatelessWidget {
  const Socialmedia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Redes Sociais e alguns projetos",style: TextStyle(color: Colors.white,)),
      centerTitle: true, backgroundColor: Colors.deepOrange,),
      backgroundColor: Colors.black,
      body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 30,
        children: [
            Link(url_imagem: "https://cdn-icons-png.flaticon.com/512/25/25231.png", nome_rede: "github", link: "https://github.com/Bielsantzz"),
            Link(url_imagem: "https://cdn-icons-png.flaticon.com/512/145/145807.png", nome_rede: "Linkedin", link: "https://www.linkedin.com/in/gabriel-santos-9725a2398"),
        
        SizedBox(height: 20),

              // CONTAINER DO PROJETO
              Container(
                margin: EdgeInsets.symmetric(horizontal: 10),
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                    children: [
                    Text(
                      "Projeto: E-commerce",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Aplicativo desenvolvido em Flutter com navegação entre telas e acesso a redes sociais.",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),
        
        
        ],
      )),
    );
  }
}