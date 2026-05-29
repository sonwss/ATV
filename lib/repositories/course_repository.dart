import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/course.dart';

class CourseRepository {
  static const String _key = 'courses';

  // Carrega a lista do armazenamento local
  Future<List<Course>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_key);
    if (jsonString == null) return [];

    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((item) => Course.fromJson(item)).toList();
  }

  // Salva a lista inteira no armazenamento local
  Future<void> save(List<Course> courses) async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString =
        jsonEncode(courses.map((c) => c.toJson()).toList());
    await prefs.setString(_key, jsonString);
  }

  // Remove todos os registros
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}