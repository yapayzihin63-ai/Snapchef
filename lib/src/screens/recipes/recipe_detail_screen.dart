import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import '../../models/models.dart';

class RecipeDetailScreen extends StatefulWidget {
  final String recipeId;

  const RecipeDetailScreen({
    Key? key,
    required this.recipeId,
  }) : super(key: key);

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  bool _isFavorite = false;

  // Demo recipe data
  late Recipe _recipe;

  @override
  void initState() {
    super.initState();
    _recipe = Recipe(
      id: widget.recipeId,
      title: 'Örnek Tarif',
      description: 'Bu bir örnek tariftir',
      ingredients: ['Malzeme 1', 'Malzeme 2', 'Malzeme 3'],
      instructions: ['Adım 1', 'Adım 2', 'Adım 3'],
      cookTimeMinutes: 30,
      servings: 4,
      calories: 450,
      difficulty: 'medium',
      imageUrl: '',
    );
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2C2C2C)),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite
                  ? const Color(0xFFE74C3C)
                  : const Color(0xFF2C2C2C),
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              Container(
                height: 250,
                width: double.infinity,
                color: const Color(0xFFFFF5E6),
                child: const Icon(
                  Icons.restaurant,
                  size: 100,
                  color: Color(0xFFFF8C42),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      _recipe.title,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: const Color(0xFF2C2C2C),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Info Row
                    Row(
                      children: [
                        _buildInfoChip(
                          icon: Icons.schedule,
                          label: '${_recipe.cookTimeMinutes} ${l10n.min}',
                        ),
                        const SizedBox(width: 12),
                        _buildInfoChip(
                          icon: Icons.people,
                          label: '${_recipe.servings} ${l10n.servings}',
                        ),
                        const SizedBox(width: 12),
                        _buildInfoChip(
                          icon: Icons.local_fire_department,
                          label: '${_recipe.calories} ${l10n.kcal}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Difficulty
                    Row(
                      children: [
                        Text(
                          '${l10n.difficulty}:',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF2C2C2C),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(_recipe.difficulty)
                                .withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _recipe.difficulty,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: _getDifficultyColor(_recipe.difficulty),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    // Ingredients Section
                    Text(
                      l10n.ingredients,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF2C2C2C),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._recipe.ingredients.map((ingredient) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF8C42),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                ingredient,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                  color: const Color(0xFF2C2C2C),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    const SizedBox(height: 32),
                    // Instructions Section
                    Text(
                      l10n.instructions,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: const Color(0xFF2C2C2C),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._recipe.instructions.asMap().entries.map((entry) {
                      final index = entry.key + 1;
                      final instruction = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF5E6),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color(0xFFFF8C42),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '$index',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                    color: const Color(0xFFFF8C42),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                instruction,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                  color: const Color(0xFF2C2C2C),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _toggleFavorite,
            style: ElevatedButton.styleFrom(
              backgroundColor: _isFavorite
                  ? const Color(0xFFE74C3C)
                  : const Color(0xFFFF8C42),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              _isFavorite
                  ? l10n.removeFromFavorites
                  : l10n.addToFavorites,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5E6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFF8C42)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: const Color(0xFFFF8C42)),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: const Color(0xFF2C2C2C),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return const Color(0xFF27AE60);
      case 'medium':
        return const Color(0xFFF39C12);
      case 'hard':
        return const Color(0xFFE74C3C);
      default:
        return const Color(0xFF666666);
    }
  }
}
