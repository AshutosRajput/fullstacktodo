import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import 'dart:io';
import '../models/todo_model.dart';

class ApiService {

  static String get baseUrl {
    return 'http://10.0.2.2:3000/todos/';
  }
  
  final http.Client client;

  ApiService({http.Client? client}) : client = client ?? http.Client();

  Future<List<Todo>> fetchTodos() async {
    try {
      developer.log('Fetching todos from: $baseUrl');
      final response = await client.get(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
      );
      
      developer.log('Response status: ${response.statusCode}');
      developer.log('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Todo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load todos. Status code: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      developer.log('Error fetching todos', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  Future<void> addTodo(String title, String description) async {
    try {
      final response = await client.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': title,
          'description': description,
          'completed': false,
          'createdAt': DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode != 201) {
        throw Exception('Failed to add todo. Status code: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      rethrow;
    }
  }

  Future<void> deleteTodo(String id) async {
    try {
      final url = '${baseUrl}$id';
      developer.log(' Deleting todo at: $url');
      
      final response = await client.delete(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      developer.log(' Delete response: ${response.statusCode}');
      
      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete todo. Status: ${response.statusCode}');
      }
    } on SocketException {
      rethrow;
    } catch (e, stackTrace) {
      developer.log(' Error deleting todo', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  Future<void> updateTodo(Todo todo) async {
    final url = '${baseUrl}${todo.id}';
    developer.log('Attempting to update todo at URL: $url');
    developer.log('Payload: ${jsonEncode({
      'title': todo.title,
      'description': todo.description,
      'completed': todo.completed,
      'updatedAt': DateTime.now().toIso8601String(),
    })}');

    try {
      final response = await client.put(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'title': todo.title,
          'description': todo.description,
          'completed': todo.completed,
          'updatedAt': DateTime.now().toIso8601String(),
        }),
      );

      developer.log('Response Status: ${response.statusCode}');
      developer.log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        developer.log('Todo updated successfully!');
      } else if (response.statusCode == 404) {
        developer.log('Todo not found! Check if the ID exists in MongoDB.');
        throw Exception('Todo not found. Status: 404');
      } else {
        throw Exception('Failed to update todo. Status: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      developer.log('Error updating todo', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }
}
