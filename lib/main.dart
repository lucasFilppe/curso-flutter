// 1. IMPORTAÇÃO
// Trazemos o pacote 'material', que contém as ferramentas visuais padrão do Google.
// É como abrir uma caixa de ferramentas antes de começar a trabalhar.
import 'package:flutter/material.dart';

// 2. FUNÇÃO PRINCIPAL
// O 'main' é a porta de entrada do aplicativo. O Dart sempre procura por essa função primeiro.
void main() {
  
  // O 'runApp' é uma função do Flutter que pega o nosso widget inicial e o desenha na tela.
  runApp(
    // Passamos o 'AppWidget' e definimos o título obrigatório.
    // Usamos 'const' aqui para otimizar a memória, já que este widget vai ser desenhado apenas uma vez.
    const AppWidget(title: 'Meu App')
  );

}

// 3. ESTRUTURA DO WIDGET
// Criamos nosso widget chamado 'AppWidget' que herda as características de um 'StatelessWidget'.
// 'Stateless' significa 'Sem Estado': a interface dele é estática e não muda de dentro para fora depois de renderizada.
class AppWidget extends StatelessWidget {
  
  // Declaramos uma variável 'title' do tipo texto (String).
  // A palavra 'final' significa que, após receber um valor na criação do widget, esse valor não pode mais ser alterado.
  final String title;
  
  // 4. CONSTRUTOR
  // É aqui que inicializamos a classe.
  // 'super.key' repassa a chave de identificação única para o sistema do Flutter.
  // 'required this.title' obriga quem for usar este widget a fornecer um texto, respeitando a regra de Null Safety.
  const AppWidget({super.key, required this.title});

  // 5. CONSTRUÇÃO VISUAL (O MÉTODO BUILD)
  // A anotação '@override' indica que estamos reescrevendo (sobrescrevendo) um método da classe original StatelessWidget.
  // O método 'build' é obrigatório. É ele que diz ao Flutter o que deve aparecer na tela.
  @override
  Widget build(BuildContext context) {
    
    // Retornamos a nossa estrutura de interface. O Flutter funciona colocando um "filho" (child) dentro do outro.
    return Container( 
      // O 'Container' atua como uma caixa de layout vazia que serve como base.
      
      child: Center( 
        // O 'Center' pega o elemento que estiver dentro dele e o centraliza exatamente no meio da tela.
        
        child: Text( 
          // O 'Text' é o widget responsável por desenhar palavras.
          "Fluterando", 
          
          // 'textDirection' é necessário aqui porque nosso app ainda é muito básico e não tem a configuração padrão de leitura.
          // 'ltr' significa Left to Right (leitura da esquerda para a direita).
          textDirection: TextDirection.ltr,
          
          // 'style' recebe um widget 'TextStyle' para modificarmos a aparência do texto (cor azul e tamanho 50).
          style: const TextStyle(color: Colors.blue, fontSize: 50),
        ),
      ),
    );
  }
}

