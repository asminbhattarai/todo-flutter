import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'category_model.g.dart';

@HiveType(typeId: 1)
class CategoryModel extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String name;

  @HiveField(2)
  late int colorValue; // Store color as int

  @HiveField(3)
  late String icon;

  @HiveField(4)
  late DateTime createdAt;

  CategoryModel({
    required this.id,
    required this.name,
    required Color color,
    required this.icon,
    required this.createdAt,
  }) {
    colorValue = color.toARGB32();
  }

  CategoryModel.empty()
      : id = '',
        name = '',
        colorValue = Colors.blue.toARGB32(),
        icon = '📋',
        createdAt = DateTime.now();

  Color getColor() => Color(colorValue);

  void setColor(Color color) {
    colorValue = color.toARGB32();
  }

  CategoryModel copyWith({
    String? id,
    String? name,
    Color? color,
    String? icon,
    DateTime? createdAt,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? getColor(),
      icon: icon ?? this.icon,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
