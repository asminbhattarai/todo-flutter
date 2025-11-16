import 'package:hive/hive.dart';

part 'todo_model.g.dart';

enum Priority { low, medium, high }

@HiveType(typeId: 0)
class TodoModel extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late String description;

  @HiveField(3)
  late bool isCompleted;

  @HiveField(4)
  late DateTime dueDate;

  @HiveField(5)
  late String categoryId;

  @HiveField(6)
  late int priority; // 0: low, 1: medium, 2: high

  @HiveField(7)
  late DateTime createdAt;

  @HiveField(8)
  late DateTime updatedAt;

  TodoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.dueDate,
    required this.categoryId,
    required this.priority,
    required this.createdAt,
    required this.updatedAt,
  });

  TodoModel.empty()
      : id = '',
        title = '',
        description = '',
        isCompleted = false,
        dueDate = DateTime.now(),
        categoryId = 'default',
        priority = 1,
        createdAt = DateTime.now(),
        updatedAt = DateTime.now();

  TodoModel copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? dueDate,
    String? categoryId,
    int? priority,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
      categoryId: categoryId ?? this.categoryId,
      priority: priority ?? this.priority,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Priority getPriority() {
    return Priority.values[priority];
  }

  void setPriority(Priority p) {
    priority = p.index;
  }
}
