import 'package:hive/hive.dart';

part 'models.g.dart';

// Recipe Model
@HiveType(typeId: 0)
class Recipe extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final List<String> ingredients;

  @HiveField(4)
  final List<String> instructions;

  @HiveField(5)
  final int cookTimeMinutes;

  @HiveField(6)
  final int servings;

  @HiveField(7)
  final int calories;

  @HiveField(8)
  final String difficulty; // easy, medium, hard

  @HiveField(9)
  final String imageUrl;

  @HiveField(10)
  final bool isFavorite;

  @HiveField(11)
  final String language; // 'tr' or 'en'

  Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.ingredients,
    required this.instructions,
    required this.cookTimeMinutes,
    required this.servings,
    required this.calories,
    required this.difficulty,
    required this.imageUrl,
    this.isFavorite = false,
    this.language = 'tr',
  });

  Recipe copyWith({
    String? id,
    String? title,
    String? description,
    List<String>? ingredients,
    List<String>? instructions,
    int? cookTimeMinutes,
    int? servings,
    int? calories,
    String? difficulty,
    String? imageUrl,
    bool? isFavorite,
    String? language,
  }) {
    return Recipe(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      ingredients: ingredients ?? this.ingredients,
      instructions: instructions ?? this.instructions,
      cookTimeMinutes: cookTimeMinutes ?? this.cookTimeMinutes,
      servings: servings ?? this.servings,
      calories: calories ?? this.calories,
      difficulty: difficulty ?? this.difficulty,
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
      language: language ?? this.language,
    );
  }
}

// Ingredient Model
@HiveType(typeId: 1)
class Ingredient extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String quantity;

  @HiveField(2)
  final String unit; // g, ml, cup, tbsp, tsp, etc.

  Ingredient({
    required this.name,
    required this.quantity,
    required this.unit,
  });

  @override
  String toString() => '$quantity $unit $name';
}

// User Profile Model
@HiveType(typeId: 2)
class UserProfile extends HiveObject {
  @HiveField(0)
  final String userId;

  @HiveField(1)
  final String email;

  @HiveField(2)
  final String? displayName;

  @HiveField(3)
  final List<String> dietaryPreferences; // vegetarian, vegan, glutenFree, dairyFree

  @HiveField(4)
  final List<String> allergies;

  @HiveField(5)
  final bool isPremium;

  @HiveField(6)
  final DateTime premiumExpiryDate;

  @HiveField(7)
  final int dailyScansUsed;

  @HiveField(8)
  final DateTime lastScanDate;

  @HiveField(9)
  final String preferredLanguage; // 'tr' or 'en'

  UserProfile({
    required this.userId,
    required this.email,
    this.displayName,
    this.dietaryPreferences = const [],
    this.allergies = const [],
    this.isPremium = false,
    required this.premiumExpiryDate,
    this.dailyScansUsed = 0,
    required this.lastScanDate,
    this.preferredLanguage = 'tr',
  });

  UserProfile copyWith({
    String? userId,
    String? email,
    String? displayName,
    List<String>? dietaryPreferences,
    List<String>? allergies,
    bool? isPremium,
    DateTime? premiumExpiryDate,
    int? dailyScansUsed,
    DateTime? lastScanDate,
    String? preferredLanguage,
  }) {
    return UserProfile(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
      allergies: allergies ?? this.allergies,
      isPremium: isPremium ?? this.isPremium,
      premiumExpiryDate: premiumExpiryDate ?? this.premiumExpiryDate,
      dailyScansUsed: dailyScansUsed ?? this.dailyScansUsed,
      lastScanDate: lastScanDate ?? this.lastScanDate,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
    );
  }
}

// Scan History Model
@HiveType(typeId: 3)
class ScanHistory extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String imagePath;

  @HiveField(2)
  final List<String> recognizedIngredients;

  @HiveField(3)
  final DateTime scanDate;

  ScanHistory({
    required this.id,
    required this.imagePath,
    required this.recognizedIngredients,
    required this.scanDate,
  });
}
