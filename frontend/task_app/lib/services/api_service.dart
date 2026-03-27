import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost:8000";

  // 🔹 GET all tasks
  static Future<List> getTasks() async {
    final response = await http.get(Uri.parse("$baseUrl/tasks"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load tasks");
    }
  }

  // 🔹 CREATE task
  static Future<void> createTask(Map task) async {
    final response = await http.post(
      Uri.parse("$baseUrl/tasks"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(task),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to create task");
    }
  }

  // 🔹 UPDATE task
  static Future<void> updateTask(int id, Map task) async {
    final response = await http.put(
      Uri.parse("$baseUrl/tasks/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(task),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update task");
    }
  }

  // 🔹 DELETE task
  static Future<void> deleteTask(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/tasks/$id"));

    if (response.statusCode != 200) {
      throw Exception("Failed to delete task");
    }
  }
}
