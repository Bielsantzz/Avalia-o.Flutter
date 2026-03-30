import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Link  extends StatelessWidget {
  String url_imagem;
  String nome_rede;
  String link;
   Link ({super.key, required this.url_imagem, required this.nome_rede, required this.link});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.2,
        height: MediaQuery.of(context).size.height * 0.2,
        color: Colors.white,
        child: Column(
          children: [
            Image.network(
              url_imagem,
              height: 60,
              width: 90,
              fit: BoxFit.contain,
              ),
            SizedBox(height: 10),
            Text(nome_rede),
          ],
        ),
      ),
      // Função que ao clicar tera ações assincronas
      onTap: () async {
        // Crio uma variavel que converte o link para decifrar o qie vem dps do / (barra)
        Uri urlconvertido = Uri.parse(link);
        //testo antes a url, depois abre a url no navegador
        if(await canLaunchUrl(urlconvertido)){
          await launchUrl(urlconvertido);
        }
      }
    );
  }
}