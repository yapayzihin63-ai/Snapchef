import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/auth/sign_in_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/camera/camera_screen.dart';
import '../../screens/ingredients/ingredients_screen.dart';
import '../../screens/recipes/recipes_list_screen.dart';
import '../../screens/recipes/recipe_detail_screen.dart';
import '../../screens/favorites/favorites_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/premium/premium_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/signin',
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/camera',
      builder: (context, state) => const CameraScreen(),
    ),
    GoRoute(
      path: '/ingredients',
      builder: (context, state) {
        final imagePath = state.extra as String?;
        return IngredientsScreen(imagePath: imagePath);
      },
    ),
    GoRoute(
      path: '/recipes',
      builder: (context, state) {
        final ingredients = state.extra as List<String>?;
        return RecipesListScreen(ingredients: ingredients ?? []);
      },
    ),
    GoRoute(
      path: '/recipe/:id',
      builder: (context, state) {
        final recipeId = state.pathParameters['id'];
        return RecipeDetailScreen(recipeId: recipeId ?? '');
      },
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => const FavoritesScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/premium',
      builder: (context, state) => const PremiumScreen(),
    ),
  ],
);
