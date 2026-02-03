// Importa os componentes visuais básicos do Flutter
import 'package:flutter/material.dart';

// Importa a tela inicial (Homepage)
import 'homepage.dart';

// Importa a tela do quiz
import 'quiz.dart';

// Importa a tela de resultados
import 'resultados.dart';

// Importa a tela de respostas erradas
import 'respostas_erradas.dart';

// Função principal do aplicativo
void main(){
  // Inicializa o app e injeta o widget raiz
  runApp(MyApp());
}

// Classe principal do app, que não possui estado
class MyApp extends StatelessWidget {
  // Construtor com chave opcional
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Retorna a configuração principal do aplicativo
    return MaterialApp(
      // Define a rota inicial ao abrir o app
      initialRoute: '/Homepage',

      // Define todas as rotas disponíveis no aplicativo
      routes: {
        // Rota da página inicial
        Homepage.routeName: (context) => Homepage(),

        // Rota da tela de quiz
        Quiz.routeName: (context) => Quiz(),

        // Rota da tela de resultado
        Resultado.routeName: (context) => Resultado(),

        // Rota da tela de respostas erradas
        RespostasErradas.routeName: (context) => RespostasErradas()
      },
    );
  }
}
