// Importa widgets do Flutter
import 'package:flutter/material.dart';

// Importa perguntas do quiz
import 'package:quiz/quiz_perguntas.dart';

// Importa a tela do quiz
import 'quiz.dart';

// Lista global que armazena perguntas erradas
List<Map<String, Object>> respostasErradas = [];

// Tela de respostas erradas
class RespostasErradas extends StatelessWidget {

  // Nome da rota
  static const routeName = '/RespostasErradas';

  const RespostasErradas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Respotas erradas',
          style: TextStyle(fontSize: 40, color: Colors.white)
        ),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                // Ajusta o tamanho da lista
                shrinkWrap: true,

                // Quantidade de itens baseada nos erros
                itemCount: respostasErradas.length,

                // Constrói cada item da lista
                itemBuilder: (context, index){
                  return ListTile(
                    title: Center(
                      child: ElevatedButton(
                        onPressed: (){},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue
                        ),
                        child: Text(
                          // Exibe a pergunta errada
                          respostasErradas[index]['pergunta'] as String,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white)
                        )
                      ),
                    )
                  );
                }
              ),
            )
          ],
        ),
      ),
    );
  }
}
