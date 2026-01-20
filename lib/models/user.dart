/// User model for the Fit Track app
class User {
  final String id;
  final String name;
  final String email;
  final String? profileImage;
  final double? weight;
  final double? height;
  final int? age;
  final String? gender;
  final DateTime? dateOfBirth;
  final int dailyStepGoal;
  final int dailyCalorieGoal;
  final int dailyWaterGoal;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.profileImage,
    this.weight,
    this.height,
    this.age,
    this.gender,
    this.dateOfBirth,
    this.dailyStepGoal = 10000,
    this.dailyCalorieGoal = 2000,
    this.dailyWaterGoal = 8,
  });

  double? get bmi {
    if (weight != null && height != null && height! > 0) {
      return weight! / ((height! / 100) * (height! / 100));
    }
    return null;
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? profileImage,
    double? weight,
    double? height,
    int? age,
    String? gender,
    DateTime? dateOfBirth,
    int? dailyStepGoal,
    int? dailyCalorieGoal,
    int? dailyWaterGoal,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      dailyStepGoal: dailyStepGoal ?? this.dailyStepGoal,
      dailyCalorieGoal: dailyCalorieGoal ?? this.dailyCalorieGoal,
      dailyWaterGoal: dailyWaterGoal ?? this.dailyWaterGoal,
    );
  }
}
