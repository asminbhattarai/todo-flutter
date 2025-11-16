import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'package:to_do/config/theme.dart';

import 'package:to_do/models/category_model.dart';
import 'package:to_do/models/todo_model.dart';

import 'package:to_do/providers/category_provider.dart';
import 'package:to_do/providers/theme_provider.dart';
import 'package:to_do/providers/todo_provider.dart';

import 'package:to_do/repositories/category_repository.dart';
import 'package:to_do/repositories/todo_repository.dart';

import 'package:to_do/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register adapters
  Hive.registerAdapter(TodoModelAdapter());
  Hive.registerAdapter(CategoryModelAdapter());

  // Open boxes
  await Hive.openBox<TodoModel>('todos');
  await Hive.openBox<CategoryModel>('categories');
  await Hive.openBox('metadata');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<TodoRepository>(
          create: (_) => TodoRepositoryImpl(),
        ),
        Provider<CategoryRepository>(
          create: (_) => CategoryRepositoryImpl(),
        ),
        ChangeNotifierProvider(
          create: (context) => TodoProvider(context.read<TodoRepository>()),
        ),
        ChangeNotifierProvider(
          create: (context) {
            final categoryProvider =
                CategoryProvider(context.read<CategoryRepository>());
            categoryProvider.initialize();
            return categoryProvider;
          },
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'To-Do',
            theme: AppTheme.lightTheme(),
            darkTheme: AppTheme.darkTheme(),
            themeMode: themeProvider.themeMode,
            home: const HomeScreen(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
