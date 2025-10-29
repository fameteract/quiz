class Question {
  final String category;
  final String type;
  final String difficulty;
  final String question; // оригинальный вопрос на английском
  String translatedQuestion; // переведённый вопрос на русский
  final String correctAnswer; // оригинальный ответ
  String translatedCorrectAnswer; // переведённый ответ
  final List<String> incorrectAnswers; // оригинальные неправильные ответы
  List<String> translatedIncorrectAnswers; // переведённые неправильные ответы

  Question({
    required this.category,
    required this.type,
    required this.difficulty,
    required this.question,
    required this.translatedQuestion,
    required this.correctAnswer,
    required this.translatedCorrectAnswer,
    required this.incorrectAnswers,
    required this.translatedIncorrectAnswers,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      category: json['category'],
      type: json['type'],
      difficulty: json['difficulty'],
      question: json['question'],
      correctAnswer: json['correct_answer'],
      incorrectAnswers: List<String>.from(json['incorrect_answers']),
      translatedQuestion: '', // будет заполнено позже
      translatedCorrectAnswer: '', // будет заполнено позже
      translatedIncorrectAnswers: [], // будет заполнено позже
    );
  }
}