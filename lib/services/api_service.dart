import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static Future<List?> fetchPosts(String endpoint, int page, int perPage) async {
    try {
      final response = await http.get(Uri.parse(
          "$endpoint&per_page=$perPage&page=$page&_embed"));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return null;
      }
    } catch (e) {
      print("API error: $e");
      return null;
    }
  }
}
