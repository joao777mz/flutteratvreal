import 'package:flutter/material.dart';
import 'pages/tela_home.dart';

void main() {
  runApp(const MeuAppDeIcones());
}

class MeuAppDeIcones extends StatelessWidget {
  const MeuAppDeIcones({super.key});

  
  
  
  
  
      @override
      
      
       Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu app de Ícones',
      debugShowCheckedModeBanner: false,
    
    
      theme: ThemeData(


        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),

        scaffoldBackgroundColor: const Color.fromARGB(255, 129, 96, 96),
        useMaterial3: true,
        
      ),
      home: const TelaHome(),
    );
  }
}
