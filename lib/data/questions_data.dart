import '../models/question.dart';
import '../models/answer_option.dart';

final List<Question> questions = [

  Question(
    title: 'Você já sofreu ameaça física?',
    options: [
      AnswerOption(text: 'Sim, com arma', value: 10),
      AnswerOption(text: 'Sim, verbalmente', value: 5),
      AnswerOption(text: 'Não', value: 0),
    ],
  ),

  Question(
    title: 'O agressor já tentou controlar suas amizades?',
    options: [
      AnswerOption(text: 'Frequentemente', value: 8),
      AnswerOption(text: 'Às vezes', value: 4),
      AnswerOption(text: 'Nunca', value: 0),
    ],
  ),

  // NOVAS PERGUNTAS

  Question(
    title: 'O agressor já impediu você de sair de casa ou visitar familiares?',
    options: [
      AnswerOption(text: 'Frequentemente', value: 10),
      AnswerOption(text: 'Algumas vezes', value: 5),
      AnswerOption(text: 'Nunca', value: 0),
    ],
  ),

  Question(
    title: 'Você sente medo do comportamento do agressor?',
    options: [
      AnswerOption(text: 'Sempre', value: 10),
      AnswerOption(text: 'Às vezes', value: 5),
      AnswerOption(text: 'Nunca', value: 0),
    ],
  ),

  Question(
    title: 'O agressor já tentou controlar seu dinheiro ou seus bens?',
    options: [
      AnswerOption(text: 'Frequentemente', value: 10),
      AnswerOption(text: 'Algumas vezes', value: 5),
      AnswerOption(text: 'Nunca', value: 0),
    ],
  ),
];