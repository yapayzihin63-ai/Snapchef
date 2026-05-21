# SnapChef – Photo to Recipe AI

SnapChef, Google Gemini Vision API kullanarak fotoğraflardan malzemeleri otomatik olarak tanıyan ve AI destekli tarif önerileri sunan Flutter uygulamasıdır. Türkçe ve İngilizce çift dil desteği, freemium yapısı ve premium abonelik sistemi ile geliştirilmiştir.

## 🎯 Temel Özellikler

### Malzeme Tanıma
- Kamera veya galeri üzerinden fotoğraf çekme/yükleme
- Google Gemini 1.5 Flash API ile otomatik malzeme tanıma
- Tanınan malzemeleri manuel olarak düzenleme (ekleme/çıkarma)

### Tarif Önerileri
- Tanınan malzemelere göre 3-5 tarif önerisi
- Her tarif: malzeme listesi, adım adım yapılış, pişirme süresi, kalori bilgisi
- Diyet tercihleri (vejetaryen, vegan, glutensiz, laktozsuz) filtrelemesi
- Alerji uyarısı sistemi

### Favori Tarifler
- Tarifler yerel depolamaya kaydedilebilir
- Hızlı erişim için favoriler ekranı

### Profil ve Diyet Tercihleri
- Kullanıcı profili yönetimi
- Diyet tercihleri ve alerji listesi
- Dil seçimi (Türkçe/İngilizce)
- Dark mode desteği

### Freemium Yapısı

**Ücretsiz Plan:**
- Günde 3 fotoğraf taraması
- Tarif başına temel bilgiler
- Favori tarifler kaydedilebilir

**Premium Plan (Aylık/Yıllık):**
- Sınırsız tarama
- Besin değeri detayları
- Haftalık yemek planı oluşturma
- Reklamsız deneyim
- Alışveriş listesi oluşturma

## 🏗️ Teknik Mimari

### Framework ve Kütüphaneler
- **Framework:** Flutter (Dart)
- **State Management:** Riverpod
- **Local Storage:** Hive
- **Routing:** GoRouter
- **AI/API:** Google Generative AI (Gemini 1.5 Flash)
- **Authentication:** Firebase Auth (Google Sign-In + Email)
- **Analytics:** Firebase Analytics
- **In-App Purchase:** RevenueCat
- **UI:** Material Design 3, Google Fonts

### Proje Yapısı

```
lib/
├── main.dart                          # Ana uygulama dosyası
├── firebase_options.dart              # Firebase yapılandırması
├── l10n/                              # Lokalizasyon
│   ├── app_localizations.dart
│   ├── app_localizations_en.dart
│   ├── app_localizations_tr.dart
│   ├── app_en.arb
│   └── app_tr.arb
├── src/
│   ├── config/
│   │   ├── theme/
│   │   │   └── app_theme.dart         # Material Design 3 tema
│   │   └── router/
│   │       └── app_router.dart        # GoRouter yapılandırması
│   ├── models/
│   │   ├── models.dart                # Veri modelleri (Hive)
│   │   └── models.g.dart              # Hive adapter (generated)
│   ├── providers/
│   │   └── app_providers.dart         # Riverpod providers
│   ├── services/
│   │   ├── gemini_service.dart        # Gemini AI entegrasyonu
│   │   └── firebase_auth_service.dart # Firebase Auth
│   └── screens/
│       ├── splash/
│       │   └── splash_screen.dart
│       ├── onboarding/
│       │   └── onboarding_screen.dart
│       ├── auth/
│       │   └── sign_in_screen.dart
│       ├── home/
│       │   └── home_screen.dart
│       ├── camera/
│       │   └── camera_screen.dart
│       ├── ingredients/
│       │   └── ingredients_screen.dart
│       ├── recipes/
│       │   ├── recipes_list_screen.dart
│       │   └── recipe_detail_screen.dart
│       ├── favorites/
│       │   └── favorites_screen.dart
│       ├── profile/
│       │   └── profile_screen.dart
│       └── premium/
│           └── premium_screen.dart
```

## 🎨 UI/UX Tasarım

### Renk Paleti (Sıcak Tonlar)
- **Primary Orange:** `#FF8C42`
- **Primary Orange Dark:** `#E67E22`
- **Accent Cream:** `#FFF5E6`
- **Accent White:** `#FFFFFF`
- **Text Dark:** `#2C2C2C`
- **Text Light:** `#666666`
- **Border Gray:** `#E0E0E0`
- **Error Red:** `#E74C3C`
- **Success Green:** `#27AE60`

### Tipografi
- **Font Family:** Poppins
- **Weights:** Regular (400), SemiBold (600), Bold (700)
- **Responsive Typography:** Material Design 3 standartları

### Ekranlar
1. **Splash Screen:** Başlangıç animasyonu
2. **Onboarding:** 3 sayfalı uygulama tanıtımı + diyet tercihi seçimi
3. **Sign In:** Email/Google ile giriş
4. **Home:** Ana sayfa - kamera butonu ve hızlı erişim
5. **Camera:** Kamera/galeri seçimi
6. **Ingredients:** Malzemeleri düzenleme
7. **Recipes List:** Tarif önerileri listesi
8. **Recipe Detail:** Tarif detayları
9. **Favorites:** Favori tarifler
10. **Profile:** Profil ve ayarlar
11. **Premium:** Paywall ve abonelik seçenekleri

## 📱 Ekran Boyutları ve Responsive Design

- **Minimum SDK:** Android 21, iOS 12.0
- **Responsive Layout:** Tüm ekran boyutlarına uyumlu
- **Orientation:** Portrait ve Landscape destekleri

## 🔐 Güvenlik ve Gizlilik

- **Firebase Authentication:** Güvenli kullanıcı yönetimi
- **Hive Encryption:** Yerel veri şifreleme (isteğe bağlı)
- **API Key Management:** Güvenli API key depolama
- **Privacy Policy:** Gizlilik politikası entegrasyonu

## 📊 Veri Modelleri

### Recipe
- `id`: Tarif kimliği
- `title`: Tarif adı
- `description`: Tarif açıklaması
- `ingredients`: Malzeme listesi
- `instructions`: Yapılış adımları
- `cookTimeMinutes`: Pişirme süresi
- `servings`: Porsiyon sayısı
- `calories`: Kalori bilgisi
- `difficulty`: Zorluk seviyesi (easy/medium/hard)
- `imageUrl`: Tarif görseli
- `isFavorite`: Favori durumu
- `language`: Dil (tr/en)

### UserProfile
- `userId`: Kullanıcı kimliği
- `email`: E-posta adresi
- `displayName`: Görünen ad
- `dietaryPreferences`: Diyet tercihleri
- `allergies`: Alerji listesi
- `isPremium`: Premium durumu
- `premiumExpiryDate`: Premium bitiş tarihi
- `dailyScansUsed`: Günlük tarama kullanımı
- `lastScanDate`: Son tarama tarihi
- `preferredLanguage`: Tercih edilen dil

## 🚀 Kurulum ve Çalıştırma

### Gereksinimler
- Flutter SDK 3.0+
- Dart 3.0+
- Android SDK 21+
- iOS 12.0+

### Adımlar

1. **Projeyi Klonla**
```bash
cd snapchef_project
```

2. **Bağımlılıkları Yükle**
```bash
flutter pub get
```

3. **Hive Adapter Oluştur**
```bash
flutter pub run build_runner build
```

4. **Firebase Yapılandırması**
- Firebase Console'dan proje oluştur
- `firebase_options.dart` dosyasını güncelle
- Android ve iOS için Google Services dosyalarını ekle

5. **Gemini API Key**
- Google Cloud Console'dan API key oluştur
- `gemini_service.dart` dosyasında `_apiKey` güncelle

6. **Çalıştır**
```bash
flutter run
```

## 📦 Build ve Deployment

### Android Release Build
```bash
flutter build apk --release
# veya
flutter build appbundle --release
```

### iOS Release Build
```bash
flutter build ios --release
```

### Play Store Hazırlığı
- App Bundle oluştur
- Uygulama ikonu ve splash screen ekle
- Privacy Policy ve Terms of Service ekle
- Screenshots ve açıklamalar ekle

## 🔄 Gemini API Entegrasyonu

### Malzeme Tanıma
```dart
final ingredients = await geminiService.recognizeIngredients(imagePath);
```

### Tarif Üretimi
```dart
final recipes = await geminiService.generateRecipeSuggestions(
  ingredients: ingredients,
  dietaryPreferences: preferences,
  allergies: allergies,
  language: 'tr',
);
```

## 💳 RevenueCat Entegrasyonu

### Kurulum
1. RevenueCat hesabı oluştur
2. App Store ve Google Play Connect et
3. Ürünleri tanımla
4. API key'i yapılandır

### Abonelik Yönetimi
- Aylık abonelik: ₺29,99
- Yıllık abonelik: ₺199,99
- 7 gün ücretsiz deneme

## 🧪 Test Edilecek Özellikler

- Kamera ve galeri erişimi
- Gemini API malzeme tanıma
- Firebase Authentication
- Hive local storage
- Riverpod state management
- Lokalizasyon (TR/EN)
- Dark mode
- Premium paywall
- RevenueCat abonelik akışı

## 📝 Lisans

Bu proje özel kullanım için geliştirilmiştir.

## 👥 Destek

Sorunlar ve öneriler için lütfen iletişime geçin.

---

**Geliştirme Tarihi:** 2026
**Sürüm:** 1.0.0
**Platform:** Android + iOS
