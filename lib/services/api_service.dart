import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/question.dart';
import 'translation_service.dart';

class ApiService {
  static Future<List<Question>> fetchQuestions({
    String? category,
    String? difficulty,
  }) async {
    final url = Uri.https('opentdb.com', '/api.php', {
      'amount': '10',
      if (category != null) 'category': category,
      if (difficulty != null) 'difficulty': difficulty,
      'type': 'multiple',
    });

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> results = data['results'];

      List<Question> questions = results.map((json) => Question.fromJson(json)).toList();

      // Переводим каждый вопрос, ответ и неправильные ответы
      for (var q in questions) {
        q.translatedQuestion = await TranslationService.translateText(q.question);
        q.translatedCorrectAnswer = await TranslationService.translateText(q.correctAnswer);
        q.translatedIncorrectAnswers = await TranslationService.translateList(q.incorrectAnswers);
      }

      return questions;
    } else {
      throw Exception('Failed to load questions');
    }
  }
}