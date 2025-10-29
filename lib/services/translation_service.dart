import 'package:translator/translator.dart';

class TranslationService {
  // Создаём экземпляр переводчика
  static final _translator = GoogleTranslator();

  static Future<String> translateText(String text) async {
    try {
      // Выполняем перевод
      var result = await _translator.translate(text, to: 'ru');
      return result.text;
    } catch (e) {
      print('Ошибка перевода текста "$text": $e');
      return text;
    }
  }

  static Future<List<String>> translateList(List<String> texts) async {
    List<String> translated = [];
    for (String text in texts) {
      translated.add(await translateText(text));
    }
    return translated;
  }
}