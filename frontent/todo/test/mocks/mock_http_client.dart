import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';


class MockClient extends Mock implements http.Client {}

final mockTodo = {
  '_id': '1',
  'title': 'Test Todo',
  'description': 'Test Description',
};

final mockTodoList = [
  {'_id': '1', 'title': 'Test Todo 1', 'description': 'Description 1'},
  {'_id': '2', 'title': 'Test Todo 2', 'description': 'Description 2'},
];

final mockErrorResponse = {
  'error': 'Something went wrong',
};

void setupSuccessResponse(MockClient client, {String? id}) {
  when(client.get(
    Uri(),
    headers: anyNamed('headers'),
  )).thenAnswer((_) async => http.Response(jsonEncode(mockTodoList), 200));

  when(client.post(
    Uri(),
    headers: anyNamed('headers'),
    body: anyNamed('body'),
  )).thenAnswer((_) async => http.Response(jsonEncode(mockTodo), 201));

  when(client.delete(
    Uri(),
    headers: anyNamed('headers'),
  )).thenAnswer((_) async => http.Response('', 204));
}

void setupErrorResponse(MockClient client, {int statusCode = 400}) {
  when(client.get(
    Uri(),
    headers: anyNamed('headers'),
  )).thenAnswer((_) async => http.Response(jsonEncode(mockErrorResponse), statusCode));

  when(client.post(
    Uri(),
    headers: anyNamed('headers'),
    body: anyNamed('body'),
  )).thenAnswer((_) async => http.Response(jsonEncode(mockErrorResponse), statusCode));

  when(client.delete(
    Uri(),
    headers: anyNamed('headers'),
  )).thenAnswer((_) async => http.Response(jsonEncode(mockErrorResponse), statusCode));
}
