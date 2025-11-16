import 'package:hive/hive.dart';

import 'package:to_do/models/todo_model.dart';

abstract class TodoRepository {
  Future<void> addTodo(TodoModel todo);
  Future<void> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
  Future<void> toggleComplete(String id);
  List<TodoModel> getAllTodos();
  TodoModel? getTodoById(String id);
  List<TodoModel> getTodosByCategory(String categoryId);
  List<TodoModel> getCompletedTodos();
  List<TodoModel> getIncompleteTodos();
  List<TodoModel> getOverdueTodos();
}

class TodoRepositoryImpl implements TodoRepository {
  static const String _boxName = 'todos';

  Future<Box<TodoModel>> _getBox() async {
    return await Hive.openBox<TodoModel>(_boxName);
  }

  @override
  Future<void> addTodo(TodoModel todo) async {
    final box = await _getBox();
    await box.put(todo.id, todo);
  }

  @override
  Future<void> updateTodo(TodoModel todo) async {
    final box = await _getBox();
    await box.put(todo.id, todo);
  }

  @override
  Future<void> deleteTodo(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  @override
  Future<void> toggleComplete(String id) async {
    final box = await _getBox();
    final todo = box.get(id);
    if (todo != null) {
      todo.isCompleted = !todo.isCompleted;
      todo.updatedAt = DateTime.now();
      await todo.save();
    }
  }

  @override
  List<TodoModel> getAllTodos() {
    final box = Hive.box<TodoModel>(_boxName);
    final todos = box.values.toList();
    todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return todos;
  }

  @override
  TodoModel? getTodoById(String id) {
    final box = Hive.box<TodoModel>(_boxName);
    return box.get(id);
  }

  @override
  List<TodoModel> getTodosByCategory(String categoryId) {
    final box = Hive.box<TodoModel>(_boxName);
    final todos = box.values
        .where((todo) => todo.categoryId == categoryId)
        .toList();
    todos.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return todos;
  }

  @override
  List<TodoModel> getCompletedTodos() {
    final box = Hive.box<TodoModel>(_boxName);
    final todos = box.values
        .where((todo) => todo.isCompleted)
        .toList();
    todos.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return todos;
  }

  @override
  List<TodoModel> getIncompleteTodos() {
    final box = Hive.box<TodoModel>(_boxName);
    final todos = box.values
        .where((todo) => !todo.isCompleted)
        .toList();
    todos.sort((a, b) => b.dueDate.compareTo(a.dueDate));
    return todos;
  }

  @override
  List<TodoModel> getOverdueTodos() {
    final box = Hive.box<TodoModel>(_boxName);
    final now = DateTime.now();
    final todos = box.values
        .where((todo) =>
            !todo.isCompleted &&
            todo.dueDate.isBefore(now) &&
            todo.dueDate.day != now.day)
        .toList();
    todos.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return todos;
  }
}
