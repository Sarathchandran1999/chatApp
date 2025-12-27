import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<String> fetchReply() async {
    try {
      final res = await http
          .get(Uri.parse('https://api.quotable.io/random'))
          .timeout(const Duration(seconds: 10));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return data['content'] ?? 'Thanks!';
      }
    } catch (e) {
      print(e);
    }
    return 'Thanks!';
  }
}
