import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _darkMode = false;
  String _selectedLanguage = 'tr';
  final List<String> _selectedAllergies = [];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          l10n.myProfile,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: const Color(0xFF2C2C2C),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2C2C2C)),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF5E6),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF8C42),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Kullanıcı Adı',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                              color: const Color(0xFF2C2C2C),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'user@example.com',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                              color: const Color(0xFF666666),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Dietary Preferences
              Text(
                l10n.dietaryPreferences,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFF2C2C2C),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              _buildCheckboxTile(
                label: l10n.vegetarian,
                value: false,
                onChanged: (value) {},
              ),
              _buildCheckboxTile(
                label: l10n.vegan,
                value: false,
                onChanged: (value) {},
              ),
              _buildCheckboxTile(
                label: l10n.glutenFree,
                value: false,
                onChanged: (value) {},
              ),
              _buildCheckboxTile(
                label: l10n.dairyFree,
                value: false,
                onChanged: (value) {},
              ),
              const SizedBox(height: 32),
              // Allergies
              Text(
                l10n.allergies,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFF2C2C2C),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  l10n.peanuts,
                  l10n.treeNuts,
                  l10n.milk,
                  l10n.eggs,
                  l10n.fish,
                  l10n.shellfish,
                  l10n.soy,
                  l10n.wheat,
                  l10n.sesame,
                ]
                    .map((allergy) {
                  final isSelected = _selectedAllergies.contains(allergy);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _selectedAllergies.remove(allergy);
                        } else {
                          _selectedAllergies.add(allergy);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFFF8C42)
                            : const Color(0xFFFFF5E6),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFFFF8C42),
                        ),
                      ),
                      child: Text(
                        allergy,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF2C2C2C),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),
              // Settings
              Text(
                l10n.settings,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: const Color(0xFF2C2C2C),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              // Language
              _buildSettingsTile(
                icon: Icons.language,
                title: l10n.language,
                trailing: DropdownButton<String>(
                  value: _selectedLanguage,
                  onChanged: (value) {
                    setState(() => _selectedLanguage = value ?? 'tr');
                  },
                  items: [
                    DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
                    DropdownMenuItem(value: 'en', child: Text('English')),
                  ],
                ),
              ),
              // Dark Mode
              _buildSettingsTile(
                icon: Icons.dark_mode,
                title: l10n.darkMode,
                trailing: Switch(
                  value: _darkMode,
                  onChanged: (value) {
                    setState(() => _darkMode = value);
                  },
                  activeColor: const Color(0xFFFF8C42),
                ),
              ),
              const SizedBox(height: 32),
              // Links
              _buildLinkTile(
                icon: Icons.privacy_tip,
                title: l10n.privacyPolicy,
                onTap: () {},
              ),
              _buildLinkTile(
                icon: Icons.description,
                title: l10n.termsOfService,
                onTap: () {},
              ),
              _buildLinkTile(
                icon: Icons.info,
                title: l10n.about,
                onTap: () {},
              ),
              const SizedBox(height: 32),
              // Logout Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    context.go('/signin');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE74C3C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    l10n.logout,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckboxTile({
    required String label,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: CheckboxListTile(
        value: value,
        onChanged: onChanged,
        title: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: const Color(0xFF2C2C2C),
          ),
        ),
        activeColor: const Color(0xFFFF8C42),
        checkColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required Widget trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5E6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFFF8C42), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF2C2C2C),
              ),
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildLinkTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE0E0E0)),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFFF8C42), size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF2C2C2C),
                ),
              ),
            ),
            const Icon(Icons.arrow_forward, color: Color(0xFF666666)),
          ],
        ),
      ),
    );
  }
}
