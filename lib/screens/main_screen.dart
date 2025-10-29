import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  String? selectedCategory;
  String? selectedDifficulty;

  // Словарь: API ID -> Русское название
  final Map<String, String> categories = {
    '9': 'Общие знания',
    '17': 'Наука и природа',
    '21': 'Спорт',
    '27': 'Животные',
    '23': 'История',
    '22': 'География',
    '11': 'Фильмы',
    '12': 'Музыка',
    '10': 'Литература',
    '25': 'Искусство',
  };

  final Map<String, String> difficulties = {
    'easy': 'Лёгкий',
    'medium': 'Средний',
    'hard': 'Сложный',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Викторина'),
        backgroundColor: Color(0xFF6200EE),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: InputDecoration(labelText: 'Выберите тему'),
              items: categories.entries.map((entry) {
                return DropdownMenuItem(
                  value: entry.key, // API ID, например '9'
                  child: Text(entry.value), // Русское название, например 'Общие знания'
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value;
                });
              },
            ),
            SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedDifficulty,
              decoration: InputDecoration(labelText: 'Выберите сложность'),
              items: difficulties.entries.map((entry) {
                return DropdownMenuItem(
                  value: entry.key, // API значение: 'easy', 'medium', 'hard'
                  child: Text(entry.value), // Русское название
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedDifficulty = value;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: selectedCategory != null && selectedDifficulty != null
                  ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuizScreen(
                      category: selectedCategory!,
                      difficulty: selectedDifficulty!,
                    ),
                  ),
                );
              }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF6200EE),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text('Начать викторину'),
            ),
          ],
        ),
      ),
    );
  }
}