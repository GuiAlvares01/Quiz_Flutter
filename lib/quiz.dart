// Importa widgets do Flutter
import 'package:flutter/material.dart';

// Importa a tela de resultados
import 'package:quiz/resultados.dart';

// Importa a lista de perguntas do quiz
import 'quiz_perguntas.dart';

// Importa a lista de respostas erradas
import 'respostas_erradas.dart';

// Widget com estado, pois o quiz muda ao longo do tempo
class Quiz extends StatefulWidget {

  // Nome da rota do quiz
  static const routeName = '/Quiz';

  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

// Classe que controla o estado do quiz
class _QuizState extends State<Quiz> {

  // Número da pergunta atual
  int perguntaNumero = 1;

  // Contador de acertos
  int acertos = 0;

  // Contador de erros
  int erros = 0;

  @override
  Widget build(BuildContext context) {

    // Embaralha as respostas de cada pergunta
    quiz.forEach((element) {
      int alternativaCorrea = element['alternativa_correta'];
      List respostas = element['resposta'];

      // Guarda a resposta correta original
      String respostaCorreta = element['resposta'][alternativaCorrea - 1];

      // Embaralha as respostas
      respostas.shuffle();

      // Recalcula o índice da resposta correta
      int i = 1;
      respostas.forEach((element){
        if(element == respostaCorreta){
          alternativaCorrea = i;
        }
        i++;
      });

      // Atualiza a alternativa correta
      element['alternativa_correta'] = alternativaCorrea;
    });

    // Função chamada quando o usuário responde
    void respondeu(int respostaNumero){
      if(!mounted) return;

      setState(() {
        // Verifica se a resposta está correta
        if(quiz[perguntaNumero - 1]['alternativa_correta'] == respostaNumero){
          acertos++;
        } else{
          // Salva a pergunta errada
          respostasErradas.add({
            'pergunta': quiz[perguntaNumero - 1]['pergunta']
          });
          erros++;
        }
      });

      // Se for a última pergunta, vai para o resultado
      if(perguntaNumero == 10){
        Navigator.pushNamed(
          context,
          '/Resultado',
          arguments: Argumentos(acertos, erros)
        );
      } else{
        // Avança para a próxima pergunta
        perguntaNumero++;
      }
    }

    // Interface do quiz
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Exibe o número da pergunta
            Align(
              alignment: Alignment.topRight,
              child: Text('Pergunta $perguntaNumero de 10'),
            ),
            // Exibe o texto da pergunta
            Text(
              quiz[perguntaNumero - 1]['pergunta'],
              style: TextStyle(fontSize: 20),
            ),

            // Botões das alternativas (1 a 4)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){ respondeu(1); },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                ),
                child: Text(
                  quiz[perguntaNumero - 1]['resposta'][0],
                  style: TextStyle(fontSize: 20, color: Colors.white)
                )
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){ respondeu(2); },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                ),
                child: Text(
                  quiz[perguntaNumero - 1]['resposta'][1],
                  style: TextStyle(fontSize: 20, color: Colors.white)
                )
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){ respondeu(3); },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                ),
                child: Text(
                  quiz[perguntaNumero - 1]['resposta'][2],
                  style: TextStyle(fontSize: 20, color: Colors.white)
                )
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){ respondeu(4); },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.fromLTRB(100, 20, 100, 20),
                ),
                child: Text(
                  quiz[perguntaNumero - 1]['resposta'][3],
                  style: TextStyle(fontSize: 20, color: Colors.white)
                )
              ),
            ),
          ],
        ),
      ),
    );
  }
}
