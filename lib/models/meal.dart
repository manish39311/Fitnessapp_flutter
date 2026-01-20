/// Meal model for the Fit Track app
class Meal {
  final String id;
  final String name;
  final String mealType; // Breakfast, Lunch, Dinner, Snack
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final double? fiber;
  final String? imageUrl;
  final DateTime dateTime;
  final String? notes;

  Meal({
    required this.id,
    required this.name,
    required this.mealType,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    this.fiber,
    this.imageUrl,
    required this.dateTime,
    this.notes,
  });

  Meal copyWith({
    String? id,
    String? name,
    String? mealType,
    int? calories,
    double? protein,
    double? carbs,
    double? fats,
    double? fiber,
    String? imageUrl,
    DateTime? dateTime,
    String? notes,
  }) {
    return Meal(
      id: id ?? this.id,
      name: name ?? this.name,
      mealType: mealType ?? this.mealType,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fats: fats ?? this.fats,
      fiber: fiber ?? this.fiber,
      imageUrl: imageUrl ?? this.imageUrl,
      dateTime: dateTime ?? this.dateTime,
      notes: notes ?? this.notes,
    );
  }

  double get totalMacros => protein + carbs + fats;
}

class DailyNutrition {
  final DateTime date;
  final List<Meal> meals;
  final int targetCalories;
  final double targetProtein;
  final double targetCarbs;
  final double targetFats;

  DailyNutrition({
    required this.date,
    this.meals = const [],
    this.targetCalories = 2000,
    this.targetProtein = 150,
    this.targetCarbs = 250,
    this.targetFats = 65,
  });

  int get totalCalories => meals.fold(0, (sum, meal) => sum + meal.calories);
  double get totalProtein => meals.fold(0.0, (sum, meal) => sum + meal.protein);
  double get totalCarbs => meals.fold(0.0, (sum, meal) => sum + meal.carbs);
  double get totalFats => meals.fold(0.0, (sum, meal) => sum + meal.fats);

  double get calorieProgress =>
      (totalCalories / targetCalories).clamp(0.0, 1.0);
  double get proteinProgress => (totalProtein / targetProtein).clamp(0.0, 1.0);
  double get carbsProgress => (totalCarbs / targetCarbs).clamp(0.0, 1.0);
  double get fatsProgress => (totalFats / targetFats).clamp(0.0, 1.0);
}
