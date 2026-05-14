import 'package:flutter/material.dart';

import '../models/question.dart';

class QuestionCard extends StatelessWidget {

  final Question question;
  final Function(int) onChanged;

  const QuestionCard({
    super.key,
    required this.question,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 4,

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              question.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            ...question.options.map((option) {

              return RadioListTile<int>(

                title: Text(option.text),

                value: option.value,

                groupValue: question.selectedValue,

                onChanged: (value) {
                  onChanged(value!);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}