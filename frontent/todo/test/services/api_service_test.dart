import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:todo/config/service.dart';
import 'package:todo/models/todo_model.dart';
import '../mocks/mock_http_client.dart';

void main() {
  late ApiService apiService;
  late MockClient mockClient;

  setUp(() {
    mockClient = MockClient();
    // Pass the mock client to the ApiService constructor
    apiService = ApiService(client: mockClient);
  });

  group('fetchTodos', () {
    test('returns list of todos when the API call is successful', () async {
      // Arrange
      setupSuccessResponse(mockClient);

      // Act
      final result = await apiService.fetchTodos();

      // Assert
      expect(result, isA<List<Todo>>());
      expect(result.length, 2);
      expect(result[0].id, '1');
      expect(result[0].title, 'Test Todo 1');
    });

    test('throws an exception when the API call fails', () async {
      // Arrange
      setupErrorResponse(mockClient, statusCode: 500);

      // Act & Assert
      expect(
        () => apiService.fetchTodos(),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('addTodo', () {
    test('completes when the API call is successful', () async {
      // Arrange
      setupSuccessResponse(mockClient);
      const title = 'New Todo';
      const description = 'New Description';

      // Act
      await apiService.addTodo(title, description);

      // Assert
      verify(
        mockClient.post(
          Uri.parse('http://10.0.2.2:3000/todos/'),
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        ),
      ).called(1);
      
      // Verify the exact URL was called
      verify(
        mockClient.post(
          Uri.parse('http://10.0.2.2:3000/todos/'),
          headers: {
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            'title': title,
            'description': description,
          }),
        ),
      );
      
    });

    test('throws an exception when the API call fails', () async {
      // Arrange
      setupErrorResponse(mockClient, statusCode: 400);

      // Act & Assert
      expect(
        () => apiService.addTodo('Invalid', ''),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('deleteTodo', () {
    test('completes when the API call is successful', () async {
      // Arrange
      setupSuccessResponse(mockClient);
      const todoId = '1';

      // Act
      await apiService.deleteTodo(todoId);

      // Assert
      verify(
        mockClient.delete(
          Uri(),
          headers: anyNamed('headers'),
        ),
      ).called(1);
    });

    test('throws an exception when the API call fails', () async {
      // Arrange
      setupErrorResponse(mockClient, statusCode: 404);

      // Act & Assert
      expect(
        () => apiService.deleteTodo('nonexistent_id'),
        throwsA(isA<Exception>()),
      );
    });
  });
}
