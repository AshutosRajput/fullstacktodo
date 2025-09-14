class Todo {
  final String id;
  final String title;
  final String description;
  final bool completed;
  final String createdAt;
  final String updatedAt;

  Todo({
    required this.id, 
    required this.title, 
    required this.description,
    this.completed = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'],
      description: json['description'] ?? '',
      completed: json['completed'] ?? false,
      createdAt: json['createdAt'] ?? DateTime.now().toIso8601String(),
      updatedAt: json['updatedAt'] ?? DateTime.now().toIso8601String(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'completed': completed,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
