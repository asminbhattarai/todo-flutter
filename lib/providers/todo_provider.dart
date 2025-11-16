import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import 'package:to_do/models/todo_model.dart';

import 'package:to_do/repositories/todo_repository.dart';

class TodoProvider extends ChangeNotifier {
  final TodoRepository _repository;
  static const uuid = Uuid();

  List<TodoModel> _todos = [];
  String _selectedCategoryId = 'all';
  String _filterType = 'all'; // all, completed, incomplete, overdue

  TodoProvider(this._repository) {
    _loadTodos();
  }

  // Getters
  List<TodoModel> get todos => _getFilteredTodos();
  List<TodoModel> get allTodos => _todos;
  String get selectedCategoryId => _selectedCategoryId;
  String get filterType => _filterType;

  int get totalTodos => _todos.length;
  int get completedTodos => _todos.where((t) => t.isCompleted).length;
  int get incompleteTodos => _todos.where((t) => !t.isCompleted).length;
  int get overdueTodos => _repository.getOverdueTodos().length;

  // Load todos from repository
  void _loadTodos() {
    _todos = _repository.getAllTodos();
    notifyListeners();
  }

  // Get filtered todos based on category and filter type
  List<TodoModel> _getFilteredTodos() {
    List<TodoModel> filtered = _todos;

    // Apply category filter
    if (_selectedCategoryId != 'all') {
      filtered = filtered
          .where((todo) => todo.categoryId == _selectedCategoryId)
          .toList();
    }

    // Apply status filter
    switch (_filterType) {
      case 'completed':
        filtered = filtered.where((todo) => todo.isCompleted).toList();
        break;
      case 'incomplete':
        filtered = filtered.where((todo) => !todo.isCompleted).toList();
        break;
      case 'overdue':
        final now = DateTime.now();
        filtered = filtered
            .where((todo) =>
                !todo.isCompleted &&
                todo.dueDate.isBefore(now) &&
                todo.dueDate.day != now.day)
            .toList();
        break;
      default:
        break;
    }

    return filtered;
  }

  // Add new todo
  Future<void> addTodo({
    required String title,
    required String description,
    required DateTime dueDate,
    required String categoryId,
    required Priority priority,
  }) async {
    final todo = TodoModel(
      id: uuid.v4(),
      title: title,
      description: description,
      isCompleted: false,
      dueDate: dueDate,
      categoryId: categoryId,
      priority: priority.index,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await _repository.addTodo(todo);
    _loadTodos();
  }

  // Update existing todo
  Future<void> updateTodo({
    required String id,
    required String title,
    required String description,
    required DateTime dueDate,
    required String categoryId,
    required Priority priority,
  }) async {
    final todo = _repository.getTodoById(id);
    if (todo != null) {
      final updatedTodo = todo.copyWith(
        title: title,
        description: description,
        dueDate: dueDate,
        categoryId: categoryId,
        priority: priority.index,
        updatedAt: DateTime.now(),
      );
      await _repository.updateTodo(updatedTodo);
      _loadTodos();
    }
  }

  // Delete todo
  Future<void> deleteTodo(String id) async {
    await _repository.deleteTodo(id);
    _loadTodos();
  }

  // Toggle todo completion status
  Future<void> toggleTodoComplete(String id) async {
    await _repository.toggleComplete(id);
    _loadTodos();
  }

  // Set category filter
  void setSelectedCategory(String categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  // Set filter type
  void setFilterType(String filterType) {
    _filterType = filterType;
    notifyListeners();
  }

  // Reset filters
  void resetFilters() {
    _selectedCategoryId = 'all';
    _filterType = 'all';
    notifyListeners();
  }

  // Get todos by category
  List<TodoModel> getTodosByCategory(String categoryId) {
    return _repository.getTodosByCategory(categoryId);
  }

  // Get completed todos
  List<TodoModel> getCompletedTodos() {
    return _repository.getCompletedTodos();
  }

  // Get incomplete todos
  List<TodoModel> getIncompleteTodos() {
    return _repository.getIncompleteTodos();
  }

  // Get overdue todos
  List<TodoModel> getOverdueTodos() {
    return _repository.getOverdueTodos();
  }

  // Search todos
  List<TodoModel> searchTodos(String query) {
    if (query.isEmpty) {
      return _getFilteredTodos();
    }
    return _getFilteredTodos()
        .where((todo) =>
            todo.title.toLowerCase().contains(query.toLowerCase()) ||
            todo.description.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
