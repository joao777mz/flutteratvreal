import 'package:flutter/material.dart';
import '../widgets/card_icone.dart';

class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
      State<TelaHome> createState() => _TelaHomeState();
}


   class _TelaHomeState extends State<TelaHome> {





  String _mensagem = "Nenhum botão foi selecionado";

           void _atualizarMensagem(String opcao) {
    setState(() {



      _mensagem = "voçê cicou em: $opcao";
    });
  }

  
  
   @override

   Widget build(BuildContext context) {


       return Scaffold(



      appBar: AppBar(
        title: const Text('Meu app Ícones'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ), 
        body: SingleChildScrollView(
          child: Column(
             children: [



         
            Container(

              width: double.infinity,

                margin: const EdgeInsets.all(16),

               padding: const EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),

              ),
              child: Text(

                _mensagem,

                textAlign: TextAlign.center,
                 
                       style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,

                ),

              ),
            ),

          
            CardIcone(

              icone: Icons.person,

              titulo: "Usuário",
              descricao: "Organize suas fotos e dados.",
              textoBotao: "Acessar Perfil",
              cor: Colors.pink,
              aoClicar: () => _atualizarMensagem("Usuário"),
            ),

          
            CardIcone(
              icone: Icons.settings,
              
              descricao: "Segurança, privacidade e notificações",
              titulo: "Configurações",
              textoBotao: "Ajustes",
              cor: Colors.blue,
              aoClicar: () => _atualizarMensagem("Configurações"),
            ),

         
            CardIcone(
              icone: Icons.favorite,

              descricao: "Itens salvos recentemente.",

              textoBotao: "Favoritos",
              titulo: "Favoritos",
              
              
              cor: Colors.deepOrange,
              aoClicar: () => _atualizarMensagem("Favoritos"),

            ),

            
            CardIcone(
              icone: Icons.notifications,
              titulo: "Notificações",
              descricao: "Confira as últimas novidades e alertas.",
              textoBotao: "Ver Alertas",
              cor: Colors.green,
              aoClicar: () => _atualizarMensagem("Notificações"),
            ),

            const SizedBox(height: 20),

           
           const Padding(



  padding: EdgeInsets.only(bottom: 24.0),
  child: Text(
    "Desenvolvido por: João Paulo Garcia",
   
    style: TextStyle(
      fontSize: 14,
      fontStyle: FontStyle.italic,
      color: Color.fromARGB(255, 128, 88, 88),

    ),

  ),
),

          ],
        ),
      ),
      
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _mensagem = "Botão já clicado";
          });
        },
        tooltip: 'Resetar/Outra Ação',

        child: const Icon(Icons.star),
      ),
      
    );
  }
}
