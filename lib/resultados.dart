// Importa widgets do Flutter
import 'package:flutter/material.dart';

// Classe usada para transportar dados entre telas
class Argumentos{
  final int acertos;
  final int erros;

  // Construtor
  Argumentos(this.acertos, this.erros);
}

// Tela de resultado, sem estado
class Resultado extends StatelessWidget {

  // Nome da rota
  static const routeName = '/Resultado';

  const Resultado({super.key});

  @override
  Widget build(BuildContext context) {

    // Recupera os argumentos enviados pela navegação
    final argumentos =
      ModalRoute.of(context)!.settings.arguments as Argumentos;

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Quiz',
            style: TextStyle(color: Colors.white, fontSize: 40)
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Título da tela
              Text('Resultado', style: TextStyle(fontSize: 20)),

              // Mostra acertos e erros
              Center(
                child: Text(
                  'Você acertou ${argumentos.acertos} de 10 perguntas\n'
                  'Você errou ${argumentos.erros} de 10 perguntas',
                  style: TextStyle(fontSize: 20)
                )
              ),

              Column(
                children: [
                  // Botão para ver perguntas erradas
                  ElevatedButton(
                    onPressed: (){
                      Navigator.pushNamed(context, '/RespostasErradas');
                    },
                    child: Text('Verificar perguntas que errei')
                  ),

                  const SizedBox(height: 10),

                  // Botão para jogar novamente
                  ElevatedButton(
                    onPressed: (){
                      Navigator.pushNamed(context, '/Quiz');
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
                      backgroundColor: Colors.blue
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Center(
                        child: Text(
                          'Jogar novamente',
                          style: TextStyle(fontSize: 30, color: Colors.white)
                        )
                      )
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
