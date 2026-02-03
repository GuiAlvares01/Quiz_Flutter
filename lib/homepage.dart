// Importa os widgets do Flutter
import 'package:flutter/material.dart';

// Classe da página inicial, sem estado
class Homepage extends StatelessWidget {

  // Nome da rota usada no Navigator
  static const routeName = '/Homepage';

  // Construtor padrão
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    // Estrutura básica da tela
    return Scaffold(
      // Barra superior do app
      appBar: AppBar(
        title: Center(
          child: Text(
            'Quiz', // Título exibido no AppBar
            style: TextStyle(color: Colors.white, fontSize: 40),
          ),
        ),
        backgroundColor: Colors.blue, // Cor de fundo da AppBar
      ),
      // Corpo da tela
      body: Padding(
        padding: const EdgeInsets.all(20.0), // Espaçamento interno
        child: Center(
          child: Column(
            // Distribui os elementos verticalmente
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Exibe a imagem do logo
              Image.asset(
                './images/logo.png',
                width: 250,
                height: 250,  
              ),
              // Botão para iniciar o jogo
              ElevatedButton(
                // Ação ao clicar
                onPressed: (){
                  // Navega para a tela do quiz
                  Navigator.pushNamed(context, '/Quiz');
                },
                // Estilo do botão
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                ),
                // Texto do botão
                child: Text(
                  'Jogar',
                  style: TextStyle(
                    fontSize: 50,
                  ),
                ),
              )
            ]
          ),
        ),
      ),
    );
  }
}
