import 'package:flutter/material.dart';
import '../models/question.dart';
import '../services/api_service.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String category;
  final String difficulty;

  QuizScreen({required this.category, required this.difficulty});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late Future<List<Question>> _futureQuestions;
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _selected = false;

  @override
  void initState() {
    super.initState();
    _futureQuestions = ApiService.fetchQuestions(
      category: widget.category,
      difficulty: widget.difficulty,
    );
  }

  void _selectAnswer(String answer, Question q) {
    if (_selected) return;
    _selected = true;

    // Сравниваем с оригинальным правильным ответом
    if (answer == q.correctAnswer) {
      _score++;
    }

    Future.delayed(Duration(seconds: 1), () {
      if (_currentQuestionIndex < 9) {
        setState(() {
          _currentQuestionIndex++;
          _selected = false;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(score: _score),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Викторина'),
        backgroundColor: Color(0xFF6200EE),
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Question>>(
        future: _futureQuestions,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final questions = snapshot.data!;
            if (questions.isEmpty) {
              return Center(child: Text('Нет доступных вопросов.'));
            }
            final q = questions[_currentQuestionIndex];

            // Используем переведённые данные
            final allOptions = [q.translatedCorrectAnswer, ...q.translatedIncorrectAnswers]..shuffle();

            return Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Вопрос ${_currentQuestionIndex + 1}/10',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFFE6E6FA),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      q.translatedQuestion, // отображаем переведённый вопрос
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 20),
                  ...allOptions.map(
                        (option) => Padding(
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: ElevatedButton(
                        onPressed: _selected ? null : () => _selectAnswer(
                          // Передаём оригинальный ответ для проверки
                            q.translatedCorrectAnswer == option ? q.correctAnswer : q.incorrectAnswers[allOptions.indexOf(option) - 1],
                            q
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _selected && option == q.translatedCorrectAnswer
                              ? Colors.green
                              : _selected && option != q.translatedCorrectAnswer
                              ? Colors.red
                              : Colors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(option), // отображаем переведённый вариант
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Ошибка: ${snapshot.error}'));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}