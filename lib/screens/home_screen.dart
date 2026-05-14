import 'package:flutter/material.dart';

import '../components/questions_card.dart';
import '../data/questions_data.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int calculateTotal() {

    int total = 0;

    for (var question in questions) {

      total += question.selectedValue ?? 0;
    }

    return total;
  }

  String getRiskLevel(int total) {

    if (total <= 10) {
      return 'Baixo Risco';
    }

    if (total <= 20) {
      return 'Médio Risco';
    }

    return 'Alto Risco';
  }

  bool allAnswered() {

    return questions.every(
          (question) => question.selectedValue != null,
    );
  }

  void finishQuestionnaire() {

    int total = calculateTotal();

    String level = getRiskLevel(total);

    showDialog(
      context: context,

      builder: (_) {

        return AlertDialog(

          title: const Text('Resultado'),

          content: Text(
            'Pontuação total: $total\n\nNível identificado: $level',
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Fechar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Questionário de Avaliação'),
      ),

      body: Column(

        children: [

          Expanded(

            child: ListView.builder(

              itemCount: questions.length,

              itemBuilder: (context, index) {

                return QuestionCard(

                  question: questions[index],

                  onChanged: (value) {

                    setState(() {

                      questions[index].selectedValue = value;
                    });
                  },
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),

            child: SizedBox(
              width: double.infinity,

              child: ElevatedButton(

                onPressed: allAnswered()
                    ? finishQuestionnaire
                    : null,

                child: const Text(
                  'Finalizar Questionário',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}