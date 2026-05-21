# SnapChef API Entegrasyonu Rehberi

Bu dokument, SnapChef uygulamasında kullanılan tüm API entegrasyonlarını ve kullanımını açıklar.

## 🤖 Google Gemini Vision API

### Genel Bilgi
- **Model:** Gemini 1.5 Flash
- **Kullanım:** Fotoğraflardan malzeme tanıma ve tarif üretimi
- **Dokümantasyon:** https://ai.google.dev

### Kurulum

#### 1. API Key Oluşturma
```bash
# Google Cloud Console'a git
# https://console.cloud.google.com

# Generative AI API'yi etkinleştir
# API anahtarı oluştur
```

#### 2. Gemini Service Yapılandırması
```dart
// lib/src/services/gemini_service.dart
import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static const String _apiKey = 'YOUR_GEMINI_API_KEY';
  late final GenerativeModel _model;

  GeminiService() {
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: _apiKey,
    );
  }
}
```

### Kullanım Örnekleri

#### Malzeme Tanıma
```dart
Future<List<String>> recognizeIngredients(String imagePath) async {
  try {
    final imageFile = File(imagePath);
    final imageBytes = await imageFile.readAsBytes();
    
    final prompt = '''
    Analyze this image and identify all food ingredients visible in it.
    Return ONLY a comma-separated list of ingredients.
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
```

#### Tarif Üretimi
```dart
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
    Generate 3-5 delicious recipe suggestions based on these ingredients: 
    ${ingredients.join(", ")}
    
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
          "difficulty": "easy"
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

    // JSON'u ayrıştır ve Recipe nesneleri oluştur
    final recipes = _parseRecipesFromJson(response.text ?? '', language);
    return recipes;
  } catch (e) {
    print('Error generating recipes: $e');
    return [];
  }
}
```

### Rate Limiting ve Quota
- **Free Plan:** Günde 60 istek
- **Paid Plan:** Aylık 1.5 milyon istek
- **Rate Limit:** Dakika başına 15 istek

### Hata Yönetimi
```dart
try {
  final response = await _model.generateContent([...]);
} on GenerativeAIException catch (e) {
  print('Gemini API Error: ${e.message}');
  // Handle specific errors
  if (e.message.contains('RESOURCE_EXHAUSTED')) {
    // Quota exceeded
  } else if (e.message.contains('INVALID_ARGUMENT')) {
    // Invalid input
  }
} catch (e) {
  print('Unexpected error: $e');
}
```

## 🔐 Firebase Authentication

### Genel Bilgi
- **Servisler:** Email/Password, Google Sign-In
- **Dokümantasyon:** https://firebase.google.com/docs/auth

### Kurulum

#### 1. Firebase Console Yapılandırması
```
Firebase Console → Authentication → Sign-in method
- Email/Password: Etkinleştir
- Google: Etkinleştir
```

#### 2. Firebase Auth Service
```dart
// lib/src/services/firebase_auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  User? get currentUser => _firebaseAuth.currentUser;
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();
}
```

### Kullanım Örnekleri

#### Email Kaydı
```dart
Future<UserCredential?> signUpWithEmail({
  required String email,
  required String password,
}) async {
  try {
    return await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  } on FirebaseAuthException catch (e) {
    if (e.code == 'weak-password') {
      print('Şifre çok zayıf');
    } else if (e.code == 'email-already-in-use') {
      print('Email zaten kullanımda');
    }
    rethrow;
  }
}
```

#### Email Girişi
```dart
Future<UserCredential?> signInWithEmail({
  required String email,
  required String password,
}) async {
  try {
    return await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  } on FirebaseAuthException catch (e) {
    if (e.code == 'user-not-found') {
      print('Kullanıcı bulunamadı');
    } else if (e.code == 'wrong-password') {
      print('Yanlış şifre');
    }
    rethrow;
  }
}
```

#### Google Girişi
```dart
Future<UserCredential?> signInWithGoogle() async {
  try {
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;

    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    return await _firebaseAuth.signInWithCredential(credential);
  } catch (e) {
    print('Google sign in error: $e');
    rethrow;
  }
}
```

### Auth State Dinleme
```dart
FirebaseAuth.instance.authStateChanges().listen((User? user) {
  if (user == null) {
    print('Kullanıcı çıkış yaptı');
    // Sign in sayfasına yönlendir
  } else {
    print('Kullanıcı giriş yaptı: ${user.email}');
    // Home sayfasına yönlendir
  }
});
```

## 📊 Firebase Analytics

### Genel Bilgi
- **Kullanım:** Kullanıcı davranışı ve uygulama performansı izleme
- **Dokümantasyon:** https://firebase.google.com/docs/analytics

### Kurulum
```dart
import 'package:firebase_analytics/firebase_analytics.dart';

final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
```

### Özel Event Kayıtları
```dart
// Malzeme taraması event'i
await analytics.logEvent(
  name: 'ingredient_scan',
  parameters: {
    'ingredient_count': 5,
    'scan_method': 'camera', // or 'gallery'
    'timestamp': DateTime.now().toIso8601String(),
  },
);

// Tarif görüntüleme event'i
await analytics.logEvent(
  name: 'recipe_viewed',
  parameters: {
    'recipe_id': recipe.id,
    'recipe_title': recipe.title,
    'difficulty': recipe.difficulty,
  },
);

// Premium abonelik event'i
await analytics.logEvent(
  name: 'premium_subscribed',
  parameters: {
    'plan_type': 'monthly', // or 'yearly'
    'price': 29.99,
  },
);
```

## 💳 RevenueCat In-App Purchase

### Genel Bilgi
- **Kullanım:** Abonelik yönetimi
- **Dokümantasyon:** https://docs.revenuecat.com

### Kurulum

#### 1. RevenueCat SDK Entegrasyonu
```dart
import 'package:revenuecat_flutter/revenuecat_flutter.dart';

// RevenueCat'i başlat
await Purchases.configure(
  PurchasesConfiguration("YOUR_REVENUECAT_SDK_KEY"),
);
```

#### 2. Ürün Tanımlama
```dart
// Ürünleri getir
final offerings = await Purchases.getOfferings();

// Mevcut paket
if (offerings.current != null) {
  final monthlyPackage = offerings.current?.monthly;
  final yearlyPackage = offerings.current?.annual;
}
```

### Kullanım Örnekleri

#### Abonelik Satın Alma
```dart
Future<void> purchasePremium({
  required Package package,
}) async {
  try {
    final customerInfo = await Purchases.purchasePackage(package);
    
    // Başarılı satın alma
    final isPremium = customerInfo.entitlements.all["premium"]?.isActive ?? false;
    
    if (isPremium) {
      print('Premium aktif edildi');
      // UI'ı güncelle
    }
  } on PurchasesErrorCode catch (e) {
    if (e.code == PurchasesErrorCode.purchaseCancelledError) {
      print('Satın alma iptal edildi');
    } else if (e.code == PurchasesErrorCode.purchaseNotAllowedError) {
      print('Satın alma izni yok');
    }
  }
}
```

#### Premium Durumunu Kontrol Etme
```dart
Future<bool> checkPremiumStatus() async {
  try {
    final customerInfo = await Purchases.getCustomerInfo();
    return customerInfo.entitlements.all["premium"]?.isActive ?? false;
  } catch (e) {
    print('Error checking premium status: $e');
    return false;
  }
}
```

#### Satın Alımları Geri Yükleme
```dart
Future<void> restorePurchases() async {
  try {
    final customerInfo = await Purchases.restoreTransactions();
    // Kullanıcı bilgilerini güncelle
  } catch (e) {
    print('Error restoring purchases: $e');
  }
}
```

### Abonelik Ürünleri
```
Monthly: snapchef_premium_monthly
- Fiyat: ₺29,99
- Dönem: 1 ay
- Deneme: 7 gün

Yearly: snapchef_premium_yearly
- Fiyat: ₺199,99
- Dönem: 1 yıl
- Deneme: 7 gün
```

## 🌐 HTTP İstekleri

### Genel Yapı
```dart
import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl = 'https://api.example.com';
  
  Future<dynamic> get(String endpoint) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('HTTP Error: ${response.statusCode}');
      }
    } catch (e) {
      print('API Error: $e');
      rethrow;
    }
  }
}
```

## 🔒 API Key Güvenliği

### Best Practices
1. **API Key'i Asla Hardcode Etme**
   ```dart
   // ❌ Yanlış
   static const String _apiKey = 'AIzaSyDemoKey123';
   
   // ✅ Doğru
   final apiKey = await _getApiKeyFromSecureStorage();
   ```

2. **Environment Variables Kullan**
   ```bash
   # .env dosyası
   GEMINI_API_KEY=your_key_here
   REVENUECAT_SDK_KEY=your_key_here
   ```

3. **Backend Proxy Kullan**
   - Sensitive API key'leri backend'de saklı tut
   - Frontend'den backend'e istek gönder
   - Backend, API'ye istek gönder

4. **Secure Storage Kullan**
   ```dart
   import 'package:flutter_secure_storage/flutter_secure_storage.dart';
   
   const storage = FlutterSecureStorage();
   await storage.write(key: 'api_key', value: apiKey);
   final key = await storage.read(key: 'api_key');
   ```

## 📈 Monitoring ve Debugging

### Firebase Console
- **Analytics:** Kullanıcı davranışı
- **Crashlytics:** Uygulama çökmeleri
- **Performance:** Performans metrikleri

### Gemini API Monitoring
```dart
// Request/Response logging
print('Request: $prompt');
print('Response: ${response.text}');
```

### Network Debugging
```bash
# Android
adb logcat | grep flutter

# iOS
log stream --predicate 'eventMessage contains[cd] "flutter"'
```

## 🧪 Testing

### Mock API'ler
```dart
import 'package:mockito/mockito.dart';

class MockGeminiService extends Mock implements GeminiService {}

void main() {
  test('recognizeIngredients returns list', () async {
    final mockService = MockGeminiService();
    
    when(mockService.recognizeIngredients(any))
        .thenAnswer((_) async => ['tomato', 'onion']);
    
    final result = await mockService.recognizeIngredients('path');
    expect(result, ['tomato', 'onion']);
  });
}
```

## 📚 Kaynaklar

- [Google Generative AI](https://ai.google.dev)
- [Firebase Documentation](https://firebase.google.com/docs)
- [RevenueCat Docs](https://docs.revenuecat.com)
- [Flutter HTTP Package](https://pub.dev/packages/http)

---

**Son Güncelleme:** 2026
**Sürüm:** 1.0.0
