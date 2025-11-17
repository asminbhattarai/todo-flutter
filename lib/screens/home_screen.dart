import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:to_do/models/todo_model.dart';

import 'package:to_do/providers/category_provider.dart';
import 'package:to_do/providers/theme_provider.dart';
import 'package:to_do/providers/todo_provider.dart';

import 'package:to_do/screens/add_edit_screen.dart';

import 'package:to_do/utils/constants.dart';

import 'package:to_do/widgets/category_chip.dart';
import 'package:to_do/widgets/empty_state.dart';
import 'package:to_do/widgets/todo_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  late ScrollController _scrollController;
  bool _showFab = true;
  TodoModel? _deletedTodo;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    final direction = _scrollController.position.userScrollDirection;
    // ScrollDirection.reverse = 0, ScrollDirection.forward = 1
    if (direction.index == 0) {
      if (_showFab) {
        setState(() => _showFab = false);
      }
    } else if (direction.index == 1) {
      if (!_showFab) {
        setState(() => _showFab = true);
      }
    }
  }

  void _navigateToAddEdit({TodoModel? todo}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AddEditScreen(todo: todo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        elevation: 0,
        centerTitle: false,
        actions: [
          // Theme toggle button
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return IconButton(
                icon: Icon(
                  themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  color: themeProvider.isDarkMode ? Colors.white : Theme.of(context).iconTheme.color,
                ),
                onPressed: () {
                  themeProvider.toggleTheme(!themeProvider.isDarkMode);
                },
              );
            },
          ),
          // Task counter
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Center(
              child: Consumer<TodoProvider>(
                builder: (context, todoProvider, _) {
                  return Text(
                    '${todoProvider.incompleteTodos}/${todoProvider.totalTodos}',
                    style: Theme.of(context).textTheme.titleMedium,
                  );
                },
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer2<TodoProvider, CategoryProvider>(
          builder: (context, todoProvider, categoryProvider, _) {
            return Column(
              children: [
              // Search bar
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search tasks...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              setState(() {});
                            },
                            child: const Icon(Icons.clear),
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
              ),
              // Filter chips
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  children: [
                    // All chip
                    GestureDetector(
                      onTap: () {
                        todoProvider.setSelectedCategory('all');
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        decoration: BoxDecoration(
                          color: todoProvider.selectedCategoryId == 'all'
                              ? AppColors.primary
                              : (Theme.of(context).brightness == Brightness.dark
                                  ? const Color(0xFF374151)
                                  : AppColors.divider),
                          borderRadius: BorderRadius.circular(AppRadius.full),
                        ),
                        child: Center(
                          child: Text(
                            'All',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color: todoProvider.selectedCategoryId == 'all'
                                      ? Colors.white
                                      : (Theme.of(context).brightness == Brightness.dark
                                          ? Colors.white
                                          : AppColors.textPrimary),
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    // Category chips
                    ...categoryProvider.categories.map((category) => Padding(
                      padding: const EdgeInsets.only(right: AppSpacing.sm),
                      child: CategoryChip(
                        category: category,
                        isSelected:
                            todoProvider.selectedCategoryId == category.id,
                        onTap: () {
                          todoProvider.setSelectedCategory(category.id);
                        },
                      ),
                    )),
                  ],
                ),
              ),
              // Status filter
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    _buildStatusButton(
                      context,
                      'All',
                      'all',
                      todoProvider,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _buildStatusButton(
                      context,
                      'Incomplete',
                      'incomplete',
                      todoProvider,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _buildStatusButton(
                      context,
                      'Completed',
                      'completed',
                      todoProvider,
                    ),
                  ],
                ),
              ),
              // Todo list
              Expanded(
                child: _searchController.text.isEmpty
                    ? _buildTodoList(context, todoProvider, categoryProvider)
                    : _buildSearchResults(
                        context, todoProvider, categoryProvider),
              ),
              // Footer
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Center(
                  child: Text(
                    'Made by Asmin',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ],
            );
          },
        ),
      ),
      floatingActionButton: _showFab
          ? Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewPadding.bottom + 16,
              ),
              child: FloatingActionButton(
                onPressed: () => _navigateToAddEdit(),
                child: const Icon(Icons.add),
              ),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildStatusButton(
    BuildContext context,
    String label,
    String filterType,
    TodoProvider todoProvider,
  ) {
    final isSelected = todoProvider.filterType == filterType;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    return Expanded(
      child: GestureDetector(
        onTap: () {
          todoProvider.setFilterType(filterType);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : (isDarkMode ? const Color(0xFF374151) : AppColors.divider),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: isSelected
                    ? Colors.white
                    : (isDarkMode ? Colors.white : AppColors.textPrimary),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTodoList(
    BuildContext context,
    TodoProvider todoProvider,
    CategoryProvider categoryProvider,
  ) {
    final todos = todoProvider.todos;

    if (todos.isEmpty) {
      String title = 'No tasks yet';
      String subtitle = 'Create a new task to get started';
      IconData icon = Icons.task_alt;

      if (todoProvider.filterType == 'incomplete') {
        title = 'All caught up!';
        subtitle = 'No incomplete tasks. Great job!';
        icon = Icons.celebration;
      } else if (todoProvider.filterType == 'completed') {
        title = 'No completed tasks yet';
        subtitle = 'Complete some tasks to see them here';
        icon = Icons.check_circle_outline;
      }

      return EmptyState(
        title: title,
        subtitle: subtitle,
        icon: icon,
        onActionPressed: () => _navigateToAddEdit(),
        actionLabel: 'Create Task',
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: todos.length,
      itemBuilder: (context, index) {
        final todo = todos[index];
        final category = categoryProvider.getCategoryById(todo.categoryId);

        return TodoItem(
          todo: todo,
          category: category,
          onTap: () => _navigateToAddEdit(todo: todo),
          onToggle: () {
            todoProvider.toggleTodoComplete(todo.id);
          },
          onDelete: () {
            _deletedTodo = todo;
            todoProvider.deleteTodo(todo.id);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Task deleted'),
                duration: const Duration(seconds: 5),
                action: SnackBarAction(
                  label: 'Undo',
                  onPressed: () async {
                    if (_deletedTodo != null) {
                      await todoProvider.addTodo(
                        title: _deletedTodo!.title,
                        description: _deletedTodo!.description,
                        dueDate: _deletedTodo!.dueDate,
                        categoryId: _deletedTodo!.categoryId,
                        priority: _deletedTodo!.getPriority(),
                      );
                      _deletedTodo = null;
                    }
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSearchResults(
    BuildContext context,
    TodoProvider todoProvider,
    CategoryProvider categoryProvider,
  ) {
    final results = todoProvider.searchTodos(_searchController.text);

    if (results.isEmpty) {
      return EmptyState(
        title: 'No results found',
        subtitle: 'Try searching with different keywords',
        icon: Icons.search_off,
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: results.length,
      itemBuilder: (context, index) {
        final todo = results[index];
        final category = categoryProvider.getCategoryById(todo.categoryId);

        return TodoItem(
          todo: todo,
          category: category,
          onTap: () => _navigateToAddEdit(todo: todo),
          onToggle: () {
            todoProvider.toggleTodoComplete(todo.id);
          },
          onDelete: () {
            todoProvider.deleteTodo(todo.id);
          },
        );
      },
    );
  }
}
