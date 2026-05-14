import 'answer_option.dart';

class Question {
  final String title;
  final List<AnswerOption> options;

  int? selectedValue;

  Question({
    required this.title,
    required this.options,
    this.selectedValue,
  });
}