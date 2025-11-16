import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

import 'package:to_do/models/category_model.dart';

import 'package:to_do/utils/constants.dart';

abstract class CategoryRepository {
  Future<void> addCategory(CategoryModel category);
  Future<void> updateCategory(CategoryModel category);
  Future<void> deleteCategory(String id);
  List<CategoryModel> getAllCategories();
  CategoryModel? getCategoryById(String id);
  Future<void> seedDefaultCategories();
}

class CategoryRepositoryImpl implements CategoryRepository {
  static const String _boxName = 'categories';
  static const String _seededKey = 'categories_seeded';
  static const uuid = Uuid();

  Future<Box<CategoryModel>> _getBox() async {
    return await Hive.openBox<CategoryModel>(_boxName);
  }

  @override
  Future<void> addCategory(CategoryModel category) async {
    final box = await _getBox();
    await box.put(category.id, category);
  }

  @override
  Future<void> updateCategory(CategoryModel category) async {
    final box = await _getBox();
    await box.put(category.id, category);
  }

  @override
  Future<void> deleteCategory(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  @override
  List<CategoryModel> getAllCategories() {
    final box = Hive.box<CategoryModel>(_boxName);
    return box.values.toList();
  }

  @override
  CategoryModel? getCategoryById(String id) {
    final box = Hive.box<CategoryModel>(_boxName);
    return box.get(id);
  }

  @override
  Future<void> seedDefaultCategories() async {
    final box = await _getBox();
    final metadataBox = await Hive.openBox('metadata');

    if (metadataBox.get(_seededKey) == true) return;

    await box.clear();

    for (final cat in DefaultCategories.categories) {
      final category = CategoryModel(
        id: uuid.v4(),
        name: cat['name'] as String,
        color: cat['color'] as dynamic,
        icon: cat['icon'] as String,
        createdAt: DateTime.now(),
      );
      await box.put(category.id, category);
    }

    await metadataBox.put(_seededKey, true);
  }
}
