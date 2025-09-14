import 'package:flutter_test/flutter_test.dart';
import 'package:todo/models/todo_model.dart';

void main() {
  group('Todo Model Tests', () {
    test('fromJson creates Todo with correct values', () {
      // Arrange
      final json = {
        '_id': '1',
        'title': 'Test Todo',
        'description': 'Test Description',
      };

      // Act
      final todo = Todo.fromJson(json);

      // Assert
      expect(todo.id, '1');
      expect(todo.title, 'Test Todo');
      expect(todo.description, 'Test Description');
    });

    test('fromJson handles empty description', () {
      // Arrange
      final json = {
        '_id': '2',
        'title': 'Test Todo 2',
      };

      // Act
      final todo = Todo.fromJson(json);

      // Assert
      expect(todo.id, '2');
      expect(todo.title, 'Test Todo 2');
      expect(todo.description, '');
    });
  });
}
