import 'package:flutter/material.dart';
import 'package:hello_world/home_page.dart';

class AppWidget extends StatelessWidget {
  final String title;

  const AppWidget({super.key, required this.title});

  // 4. CONSTRUÇÃO VISUAL RAIZ
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Definimos o tema do app (como a cor primária vermelha que você colocou)
      theme: ThemeData(primaryColor: Colors.red),
      
      // ATENÇÃO AQUI: Mudamos o 'home'. 
      // Em vez de passar um Container fixo, agora passamos a nossa HomePage.
      home: const HomePage(), 
    );
  }
}

