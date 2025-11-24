import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/categories_model.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1/';

  static Future<List<Categories>> getCategories() async {
    final uri = Uri.parse('$baseUrl/categories.php');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['categories'] ?? [];
      return list.map((e) => Categories.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil kategori');
    }
  }
}
