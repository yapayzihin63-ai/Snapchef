import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

abstract class AppLocalizations {
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  String get appTitle;
  String get appSubtitle;
  String get welcome;
  String get welcomeDescription;
  String get onboarding1Title;
  String get onboarding1Description;
  String get onboarding2Title;
  String get onboarding2Description;
  String get onboarding3Title;
  String get onboarding3Description;
  String get selectDietPreference;
  String get dietPreferenceDescription;
  String get vegetarian;
  String get vegan;
  String get glutenFree;
  String get dairyFree;
  String get noPreference;
  String get home;
  String get favorites;
  String get profile;
  String get recipes;
  String get takePhoto;
  String get uploadFromGallery;
  String get scanIngredients;
  String get recognizedIngredients;
  String get addIngredient;
  String get removeIngredient;
  String get editIngredients;
  String get continue_;
  String get cancel;
  String get done;
  String get recipeSuggestions;
  String get noRecipes;
  String get difficulty;
  String get cookTime;
  String get servings;
  String get calories;
  String get ingredients;
  String get instructions;
  String get addToFavorites;
  String get removeFromFavorites;
  String get myFavorites;
  String get noFavorites;
  String get myProfile;
  String get dietaryPreferences;
  String get allergies;
  String get addAllergy;
  String get removeAllergy;
  String get common;
  String get peanuts;
  String get treeNuts;
  String get milk;
  String get eggs;
  String get fish;
  String get shellfish;
  String get soy;
  String get wheat;
  String get sesame;
  String get premiumMembership;
  String get freeFeatures;
  String get dailyScans;
  String get basicInfo;
  String get premiumFeatures;
  String get unlimitedScans;
  String get detailedNutrition;
  String get weeklyMealPlan;
  String get adFree;
  String get shoppingList;
  String get subscribe;
  String get subscribeMonthly;
  String get subscribeYearly;
  String get tryFree;
  String get restore;
  String get settings;
  String get language;
  String get darkMode;
  String get notifications;
  String get about;
  String get privacyPolicy;
  String get termsOfService;
  String get logout;
  String get signIn;
  String get signUp;
  String get email;
  String get password;
  String get forgotPassword;
  String get signInWithGoogle;
  String get signInWithEmail;
  String get loading;
  String get error;
  String get success;
  String get tryAgain;
  String get ok;
  String get cameraPermissionDenied;
  String get galleryPermissionDenied;
  String get networkError;
  String get apiError;
  String get dailyLimitReached;
  String get premiumRequired;
  String get easy;
  String get medium;
  String get hard;
  String get min;
  String get hour;
  String get kcal;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'tr'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return _lookupAppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations _lookupAppLocalizations(Locale locale) {
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
    default:
      return AppLocalizationsEn();
  }
}
