import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({Key? key}) : super(key: key);

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  bool _isMonthly = true;
  bool _isLoading = false;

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
        title: Text(
          l10n.premiumMembership,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: const Color(0xFF2C2C2C),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Premium\'a Yükseltin',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: const Color(0xFF2C2C2C),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tüm özellikleri açın ve sınırsız tarama yapın',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFF666666),
                ),
              ),
              const SizedBox(height: 32),
              // Features Comparison
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF5E6),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Free Features
                    Text(
                      l10n.freeFeatures,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF2C2C2C),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildFeatureRow(l10n.dailyScans, false),
                    _buildFeatureRow(l10n.basicInfo, false),
                    const SizedBox(height: 24),
                    // Premium Features
                    Text(
                      l10n.premiumFeatures,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFFFF8C42),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildFeatureRow(l10n.unlimitedScans, true),
                    _buildFeatureRow(l10n.detailedNutrition, true),
                    _buildFeatureRow(l10n.weeklyMealPlan, true),
                    _buildFeatureRow(l10n.adFree, true),
                    _buildFeatureRow(l10n.shoppingList, true),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Pricing Toggle
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF5E6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isMonthly = true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: _isMonthly
                                ? const Color(0xFFFF8C42)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Aylık',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                              color: _isMonthly
                                  ? Colors.white
                                  : const Color(0xFF2C2C2C),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isMonthly = false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: !_isMonthly
                                ? const Color(0xFFFF8C42)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'Yıllık',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                              color: !_isMonthly
                                  ? Colors.white
                                  : const Color(0xFF2C2C2C),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Pricing Cards
              if (_isMonthly) ...[
                _buildPricingCard(
                  title: l10n.subscribeMonthly,
                  price: '₺29,99',
                  period: '/ay',
                  description: l10n.tryFree,
                  isHighlighted: false,
                ),
              ] else ...[
                _buildPricingCard(
                  title: l10n.subscribeYearly,
                  price: '₺199,99',
                  period: '/yıl',
                  description: '%40 tasarruf edin',
                  isHighlighted: true,
                ),
              ],
              const SizedBox(height: 32),
              // Subscribe Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : () {
                    setState(() => _isLoading = true);
                    // RevenueCat integration would go here
                    Future.delayed(const Duration(seconds: 2), () {
                      if (mounted) {
                        setState(() => _isLoading = false);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Premium\'a yükseltildi!'),
                          ),
                        );
                      }
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF8C42),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                      strokeWidth: 2,
                    ),
                  )
                      : Text(
                    _isMonthly
                        ? l10n.subscribeMonthly
                        : l10n.subscribeYearly,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Restore Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(
                      color: Color(0xFFE0E0E0),
                      width: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    l10n.restore,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2C2C2C),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Terms
              Center(
                child: Text(
                  'Satın almayı tamamlayarak Hizmet Şartlarını kabul etmiş olursunuz',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF666666),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(String feature, bool isPremium) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            isPremium ? Icons.check_circle : Icons.check_circle_outline,
            color: isPremium
                ? const Color(0xFFFF8C42)
                : const Color(0xFF27AE60),
            size: 20,
          ),
          const SizedBox(width: 12),
          Text(
            feature,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF2C2C2C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCard({
    required String title,
    required String price,
    required String period,
    required String description,
    required bool isHighlighted,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isHighlighted ? const Color(0xFFFF8C42) : const Color(0xFFFFF5E6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isHighlighted
              ? const Color(0xFFFF8C42)
              : const Color(0xFFE0E0E0),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: isHighlighted ? Colors.white : const Color(0xFF2C2C2C),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: price,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: isHighlighted
                        ? Colors.white
                        : const Color(0xFFFF8C42),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(
                  text: period,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isHighlighted
                        ? Colors.white.withOpacity(0.8)
                        : const Color(0xFF666666),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isHighlighted
                  ? Colors.white.withOpacity(0.9)
                  : const Color(0xFF666666),
            ),
          ),
        ],
      ),
    );
  }
}
