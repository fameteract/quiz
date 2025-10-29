import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final int score;

  ResultScreen({required this.score});

  @override
  Widget build(BuildContext context) {
    String message;
    Color color;
    if (score == 4) {
      message = 'Отлично! Все ответы верны!';
      color = Colors.green;
    } else if (score >= 2) {
      message = 'Хорошо! $score из 4';
      color = Colors.orange;
    } else {
      message = 'Попробуйте снова! $score из 4';
      color = Colors.red;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Результаты'),
        backgroundColor: Color(0xFF6200EE),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              score == 4 ? Icons.check_circle : Icons.cancel,
              size: 100,
              color: color,
            ),
            SizedBox(height: 20),
            Text(
              message,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF6200EE),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text('Вернуться в меню'),
            ),
          ],
        ),
      ),
    );
  }
}