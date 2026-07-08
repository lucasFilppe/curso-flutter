import 'package:flutter/material.dart';
// ==========================================
// INÍCIO DA AULA DE ESTADO
// ==========================================

// 5. A CLASSE STATEFUL WIDGET
// Esta classe é apenas a "casca". O trabalho dela é criar o estado onde as coisas realmente acontecem.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() {
    // Retorna a classe de estado que vamos construir logo abaixo
    return HomePageState();
  }
}

// 6. A CLASSE DE ESTADO (AQUI COMEÇAVA O SEU CORTE: "class Hoem")
// É aqui que a lógica acontece e as variáveis podem ser alteradas.
class HomePageState extends State<HomePage> {
  
  // Criamos uma variável que pode mudar com o tempo
  int contador = 0;

  @override
  Widget build(BuildContext context) {
    // Usamos o Scaffold para dar a estrutura de tela padrão do aplicativo
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aula de Estado'),
        backgroundColor: Colors.red, // Usa a cor que você definiu no tema
      ),
      
      body: Center(
        child: Text(
          // Mostramos a palavra 'Flutterando' junto com o valor da nossa variável
          'Flutterando: $contador', 
          style: const TextStyle(fontSize: 30),
        ),
      ),
      
      // Criamos um botão flutuante padrão do Material Design
      floatingActionButton: FloatingActionButton(
        // O que acontece ao clicar no botão:
        onPressed: () {
          // O setState é o coração do StatefulWidget. 
          // Ele avisa o Flutter para redesenhar a tela com o novo valor da variável.
          setState(() {
            contador++; // Soma 1 ao contador
          });
        },
        child: const Icon(Icons.add), // Ícone de "+" no botão
      ),
    );
  }
}