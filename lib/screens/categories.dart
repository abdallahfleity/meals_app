import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/models/category.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgetss/category_grid_item.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key, required this.availableMeals});

  final List<Meal> availableMeals;

  @override
  State<CategoriesScreen> createState() {
    return _CategoriesScreenState();
  }
}

class _CategoriesScreenState extends State<CategoriesScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _initializeAnimations();
    _animationController.forward();
  }

  void _initializeAnimations() {
    _animations = [];
    final categoryCount = availableCategories.length;

    for (int i = 0; i < categoryCount; i++) {
      final double startTime = (i * 0.08).clamp(0.0, 0.6);
      final double endTime = (startTime + 0.8).clamp(0.2, 1.0);

      _animations.add(
        Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Interval(
              startTime,
              endTime,
              curve: Curves.easeOutQuart,
            ),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectCategory(BuildContext context, Category category) {
    final filteredMeals = widget.availableMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) =>
            MealsScreen(title: category.title, meals: filteredMeals),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3 / 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
      ),
      itemCount: availableCategories.length,
      itemBuilder: (context, index) {
        final category = availableCategories[index];
        final animation = _animations[index];

        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            final slideOffset = Offset(0, 50 * (1 - animation.value));

            return Transform.translate(
              offset: slideOffset,
              child: Transform.scale(
                scale: 0.8 + (animation.value * 0.2),
                child: Opacity(
                  opacity: animation.value,
                  child: CategoryGridItem(
                    category: category,
                    onSelectCategory: () => _selectCategory(context, category),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}