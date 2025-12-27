import 'dart:convert';
import 'package:http/http.dart' as http;

class DictionaryService {
  static Future<Map<String, dynamic>?> getWordMeaning(String word) async {
    try {
      final response = await http.get(
        Uri.parse('https://api.dictionaryapi.dev/api/v2/entries/en/$word'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is List && data.isNotEmpty) {
          final entry = data[0];
          final meanings = entry['meanings'] as List?;
          if (meanings != null && meanings.isNotEmpty) {
            final definitions = meanings[0]['definitions'] as List?;
            if (definitions != null && definitions.isNotEmpty) {
              return {
                'word': entry['word'] ?? word,
                'definition': definitions[0]['definition'] ?? 'No definition found',
                'partOfSpeech': meanings[0]['partOfSpeech'] ?? '',
              };
            }
          }
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}

