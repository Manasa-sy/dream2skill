// File Path: lib/models/quiz_question.dart
class QuizQuestion {
  final String question;
  final Map<String, String> options;
  final String part;

  QuizQuestion({required this.question, required this.options, required this.part});
}
