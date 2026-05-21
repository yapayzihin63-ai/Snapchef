import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/models.dart';

// Theme Provider
final themeModeProvider = StateProvider<ThemeMode>((ref) {
  return ThemeMode.system;
});

// Locale Provider
final localeProvider = StateProvider<Locale>((ref) {
  return const Locale('tr', 'TR');
});

// User Profile Provider
final userProfileProvider = StateNotifierProvider<UserProfileNotifier, UserProfile?>((ref) {
  return UserProfileNotifier();
});

class UserProfileNotifier extends StateNotifier<UserProfile?> {
  UserProfileNotifier() : super(null) {
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final box = await Hive.openBox<UserProfile>('user_profile');
      state = box.get('profile');
    } catch (e) {
      print('Error loading profile: $e');
    }
  }

  Future<void> updateProfile(UserProfile profile) async {
    try {
      final box = await Hive.openBox<UserProfile>('user_profile');
      await box.put('profile', profile);
      state = profile;
    } catch (e) {
      print('Error updating profile: $e');
    }
  }
}

// Favorites Provider
final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<Recipe>>((ref) {
  return FavoritesNotifier();
});

class FavoritesNotifier extends StateNotifier<List<Recipe>> {
  FavoritesNotifier() : super([]) {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    try {
      final box = await Hive.openBox<Recipe>('favorites');
      state = box.values.toList();
    } catch (e) {
      print('Error loading favorites: $e');
    }
  }

  Future<void> addFavorite(Recipe recipe) async {
    try {
      final box = await Hive.openBox<Recipe>('favorites');
      await box.put(recipe.id, recipe);
      state = [...state, recipe];
    } catch (e) {
      print('Error adding favorite: $e');
    }
  }

  Future<void> removeFavorite(String recipeId) async {
    try {
      final box = await Hive.openBox<Recipe>('favorites');
      await box.delete(recipeId);
      state = state.where((r) => r.id != recipeId).toList();
    } catch (e) {
      print('Error removing favorite: $e');
    }
  }

  bool isFavorite(String recipeId) {
    return state.any((r) => r.id == recipeId);
  }
}

// Recognized Ingredients Provider
final recognizedIngredientsProvider = StateProvider<List<String>>((ref) {
  return [];
});

// Current Recipe Provider
final currentRecipeProvider = StateProvider<Recipe?>((ref) {
  return null;
});

// Recipes List Provider
final recipesListProvider = StateProvider<List<Recipe>>((ref) {
  return [];
});

// Loading Provider
final loadingProvider = StateProvider<bool>((ref) {
  return false;
});

// Error Provider
final errorProvider = StateProvider<String?>((ref) {
  return null;
});

// Daily Scan Count Provider
final dailyScanCountProvider = StateProvider<int>((ref) {
  return 0;
});

// Premium Status Provider
final premiumStatusProvider = StateProvider<bool>((ref) {
  return false;
});

// Dietary Preferences Provider
final dietaryPreferencesProvider = StateProvider<List<String>>((ref) {
  return [];
});

// Allergies Provider
final allergiesProvider = StateProvider<List<String>>((ref) {
  return [];
});
