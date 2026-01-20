/// Workout model for the Fit Track app
class Workout {
  final String id;
  final String title;
  final String description;
  final String category;
  final String level; // Beginner, Intermediate, Advanced
  final int durationMinutes;
  final int caloriesBurned;
  final String? imageUrl;
  final String? videoUrl;
  final List<Exercise> exercises;
  final bool isCompleted;
  final DateTime? completedAt;

  Workout({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.level,
    required this.durationMinutes,
    required this.caloriesBurned,
    this.imageUrl,
    this.videoUrl,
    this.exercises = const [],
    this.isCompleted = false,
    this.completedAt,
  });

  Workout copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? level,
    int? durationMinutes,
    int? caloriesBurned,
    String? imageUrl,
    String? videoUrl,
    List<Exercise>? exercises,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return Workout(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      level: level ?? this.level,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      imageUrl: imageUrl ?? this.imageUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      exercises: exercises ?? this.exercises,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

class Exercise {
  final String id;
  final String name;
  final String description;
  final int sets;
  final int reps;
  final int durationSeconds;
  final String? imageUrl;

  Exercise({
    required this.id,
    required this.name,
    required this.description,
    this.sets = 3,
    this.reps = 12,
    this.durationSeconds = 30,
    this.imageUrl,
  });
}
