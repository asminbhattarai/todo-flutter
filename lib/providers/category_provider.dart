import 'package:flutter/material.dart';

import 'package:to_do/models/category_model.dart';

import 'package:to_do/repositories/category_repository.dart';

class CategoryProvider extends ChangeNotifier {
  final CategoryRepository _repository;

  List<CategoryModel> _categories = [];
  bool _isInitialized = false;

  CategoryProvider(this._repository);

  // Getters
  List<CategoryModel> get categories => _categories;
  bool get isInitialized => _isInitialized;

  // Initialize categories
  Future<void> initialize() async {
    if (_isInitialized) return;

    await _repository.seedDefaultCategories();
    _loadCategories();
    _isInitialized = true;
  }

  // Load categories from repository
  void _loadCategories() {
    _categories = _repository.getAllCategories();
    notifyListeners();
  }

  // Add new category
  Future<void> addCategory({
    required String name,
    required Color color,
    required String icon,
  }) async {
    final category = CategoryModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      color: color,
      icon: icon,
      createdAt: DateTime.now(),
    );

    await _repository.addCategory(category);
    _loadCategories();
  }

  // Update category
  Future<void> updateCategory({
    required String id,
    required String name,
    required Color color,
    required String icon,
  }) async {
    final category = _repository.getCategoryById(id);
    if (category != null) {
      final updatedCategory = category.copyWith(
        name: name,
        color: color,
        icon: icon,
      );
      await _repository.updateCategory(updatedCategory);
      _loadCategories();
    }
  }

  // Delete category
  Future<void> deleteCategory(String id) async {
    await _repository.deleteCategory(id);
    _loadCategories();
  }

  // Get category by id
  CategoryModel? getCategoryById(String id) {
    try {
      return _repository.getCategoryById(id);
    } catch (e) {
      return null;
    }
  }
}
