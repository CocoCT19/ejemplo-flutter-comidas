import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<Map<String, dynamic>> getRecipes() async {
    final res = await http.get(Uri.parse("https://dummyjson.com/recipes"));
    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Error Capa 8");
    }
  }

  static Future<List> getSearch(String Buscar) async {
    final res = await http.get(
      Uri.parse("https://dummyjson.com/recipes/search?q=$Buscar"),
    );
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['recipes'];
    } else {
      throw Exception("Error Capa 8");
    }
  }
}
