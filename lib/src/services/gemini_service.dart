import 'dart:io';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/models.dart';

class GeminiService {
  static const String _apiKey = 'YOUR_GEMINI_API_KEY'; // Replace with actual key
  late final GenerativeModel _model;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
    );
  }

  /// Fotoğraftaki malzemeleri tanır
  Future<List<String>> recognizeIngredients(String imagePath) async {
    try {
      final imageFile = File(imagePath);
      final imageBytes = await imageFile.readAsBytes();
      
      final prompt = '''
      Analyze this image and identify all food ingredients visible in it.
      Return ONLY a comma-separated list of ingredients (no explanations, no formatting).
      Example: "tomato, onion, garlic, olive oil"
      ''';

      final response = await _model.generateContent([
        Content.multi([
          TextPart(prompt),
          DataPart('image/jpeg', imageBytes),
        ]),
      ]);

      final ingredients = response.text
          ?.split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList() ?? [];

      return ingredients;
    } catch (e) {
      print('Error recognizing ingredients: $e');
      return [];
    }
  }

  /// Malzemelere göre tarif önerileri üretir
  Future<List<Recipe>> generateRecipeSuggestions({
    required List<String> ingredients,
    required List<String> dietaryPreferences,
    required List<String> allergies,
    required String language,
  }) async {
    try {
      final dietaryText = dietaryPreferences.isNotEmpty
          ? 'Dietary preferences: ${dietaryPreferences.join(", ")}'
          : '';
      
      final allergiesText = allergies.isNotEmpty
          ? 'Allergies to avoid: ${allergies.join(", ")}'
          : '';

      final prompt = '''
      Generate 3-5 delicious recipe suggestions based on these ingredients: ${ingredients.join(", ")}
      
      $dietaryText
      $allergiesText
      
      For each recipe, provide in JSON format:
      {
        "recipes": [
          {
            "id": "unique_id",
            "title": "recipe name",
            "description": "brief description",
            "ingredients": ["ingredient 1", "ingredient 2"],
            "instructions": ["step 1", "step 2"],
            "cookTimeMinutes": 30,
            "servings": 4,
            "calories": 450,
            "difficulty": "easy/medium/hard"
          }
        ]
      }
      
      Language: ${language == 'tr' ? 'Turkish' : 'English'}
      ''';

      final response = await _model.generateContent([
        Content.multi([
          TextPart(prompt),
        ]),
      ]);

      // Parse JSON response
      final jsonText = response.text ?? '';
      final recipes = _parseRecipesFromJson(jsonText, language);
      
      return recipes;
    } catch (e) {
      print('Error generating recipes: $e');
      return [];
    }
  }

  /// JSON'dan tarif listesini ayrıştırır
  List<Recipe> _parseRecipesFromJson(String jsonText, String language) {
    try {
      // Simple JSON parsing (in production, use json package)
      final recipes = <Recipe>[];
      
      // This is a simplified version - in production, properly parse JSON
      // For now, return empty list as placeholder
      
      return recipes;
    } catch (e) {
      print('Error parsing recipes: $e');
      return [];
    }
  }

  /// Besin değeri detaylarını alır (Premium)
  Future<Map<String, dynamic>> getNutritionDetails(Recipe recipe) async {
    try {
      final prompt = '''
      Provide detailed nutrition information for this recipe:
      Title: ${recipe.title}
      Ingredients: ${recipe.ingredients.join(", ")}
      Servings: ${recipe.servings}
      
      Return in JSON format:
      {
        "protein": 25,
        "carbs": 45,
        "fat": 15,
        "fiber": 5,
        "vitamins": ["Vitamin A", "Vitamin C"],
        "minerals": ["Iron", "Calcium"]
      }
      ''';

      final response = await _model.generateContent([
        Content.multi([
          TextPart(prompt),
        ]),
      ]);

      // Parse nutrition data
      return {};
    } catch (e) {
      print('Error getting nutrition details: $e');
      return {};
    }
  }

  /// Haftalık yemek planı oluşturur (Premium)
  Future<List<Recipe>> generateWeeklyMealPlan({
    required List<String> dietaryPreferences,
    required List<String> allergies,
    required String language,
  }) async {
    try {
      final prompt = '''
      Create a 7-day meal plan with recipes.
      Dietary preferences: ${dietaryPreferences.join(", ")}
      Allergies to avoid: ${allergies.join(", ")}
      Language: ${language == 'tr' ? 'Turkish' : 'English'}
      
      Return 7 recipes in JSON format.
      ''';

      final response = await _model.generateContent([
        Content.multi([
          TextPart(prompt),
        ]),
      ]);

      // Parse meal plan
      return [];
    } catch (e) {
      print('Error generating meal plan: $e');
      return [];
    }
  }
}
