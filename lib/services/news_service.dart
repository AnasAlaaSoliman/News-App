import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsService {
  static const String apiKey = "5d1a78808e23456bb4acbebd36c1c15b";

  static Future<List<dynamic>> getSources(String category) async {
    var url = Uri.parse(
        "https://newsapi.org/v2/top-headlines/sources?category=$category&apiKey=$apiKey");

    var response = await http.get(url);

    var data = jsonDecode(response.body);

    return data['sources'];
  }

  static Future<List<dynamic>> getArticles(String sourceId) async {
    var url = Uri.parse(
        "https://newsapi.org/v2/top-headlines?sources=$sourceId&apiKey=$apiKey");

    var response = await http.get(url);

    var data = jsonDecode(response.body);

    return data['articles'];
  }
}