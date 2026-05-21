# SnapChef Kurulum ve Yapılandırma Rehberi

Bu rehber, SnapChef uygulamasını geliştirme ortamında kurulum ve yapılandırma adımlarını açıklar.

## 📋 Ön Koşullar

- Flutter SDK 3.0 veya üzeri
- Dart 3.0 veya üzeri
- Android Studio veya Xcode
- Git
- Firebase hesabı
- Google Cloud hesabı (Gemini API için)
- RevenueCat hesabı (In-App Purchase için)

## 🔧 Adım 1: Flutter Ortamı Hazırlama

### Flutter Kurulumu
```bash
# Flutter SDK'yı indir ve kur
# https://flutter.dev/docs/get-started/install

# Flutter'ı PATH'e ekle
export PATH="$PATH:`pwd`/flutter/bin"

# Sistem gereksinimlerini kontrol et
flutter doctor
```

### Android Kurulumu
```bash
# Android SDK'yı kur (API level 21+)
# Android Studio'yu aç ve SDK Manager'dan gerekli paketleri yükle

# Emulator oluştur veya fiziksel cihaz bağla
flutter devices
```

### iOS Kurulumu
```bash
# Xcode'u App Store'dan indir
# Command Line Tools'u kur
xcode-select --install

# CocoaPods'u kur
sudo gem install cocoapods

# iOS deployment target'ı kontrol et (12.0+)
```

## 📦 Adım 2: Proje Bağımlılıklarını Yükleme

```bash
# Proje dizinine git
cd snapchef_project

# Pub bağımlılıklarını yükle
flutter pub get

# Hive adapter'larını oluştur
flutter pub run build_runner build --delete-conflicting-outputs

# Riverpod code generation (isteğe bağlı)
flutter pub run build_runner build
```

## 🔑 Adım 3: Firebase Yapılandırması

### Firebase Projesi Oluşturma
1. [Firebase Console](https://console.firebase.google.com) açılır
2. Yeni proje oluştur: "snapchef-demo"
3. Google Analytics etkinleştir

### Android Yapılandırması
1. Firebase Console'da Android uygulaması ekle
2. Package name: `com.snapchef.app`
3. SHA-1 fingerprint'i ekle:
```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```
4. `google-services.json` indir ve `android/app/` dizinine koy

### iOS Yapılandırması
1. Firebase Console'da iOS uygulaması ekle
2. Bundle ID: `com.snapchef.app`
3. `GoogleService-Info.plist` indir ve Xcode'da `ios/Runner/` dizinine ekle
4. Xcode'da dosyayı Runner target'ına ekle

### Firebase Services Etkinleştirme
1. **Authentication:** Email/Password ve Google Sign-In etkinleştir
2. **Firestore:** (İsteğe bağlı) Veritabanı oluştur
3. **Analytics:** Otomatik etkinleşir

### firebase_options.dart Güncelleme
```dart
// firebase_options.dart dosyasını Firebase Console'dan bilgilerle güncelle
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_API_KEY',
  appId: '1:YOUR_PROJECT_NUMBER:android:YOUR_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'snapchef-demo',
  databaseURL: 'https://snapchef-demo.firebaseio.com',
  storageBucket: 'snapchef-demo.appspot.com',
);
```

## 🤖 Adım 4: Google Gemini API Yapılandırması

### API Key Oluşturma
1. [Google Cloud Console](https://console.cloud.google.com) açılır
2. Proje oluştur veya seç
3. Generative AI API'yi etkinleştir
4. API anahtarı oluştur

### Gemini Service Güncelleme
```dart
// lib/src/services/gemini_service.dart
class GeminiService {
  static const String _apiKey = 'YOUR_GEMINI_API_KEY'; // Buraya API key'i yapıştır
  // ...
}
```

### API Key Güvenliği
- API key'i asla public repository'ye commit etme
- `.env` dosyası veya secure storage kullan
- Production'da backend proxy kullan

## 💳 Adım 5: RevenueCat Yapılandırması

### RevenueCat Hesabı Oluşturma
1. [RevenueCat](https://www.revenuecat.com) sitesine git
2. Hesap oluştur ve proje oluştur
3. SDK key'i kopyala

### App Store Yapılandırması
1. App Store Connect'e git
2. In-App Purchase ürünleri oluştur:
   - `snapchef_premium_monthly` (₺29,99/ay)
   - `snapchef_premium_yearly` (₺199,99/yıl)
3. Shared Secret oluştur
4. RevenueCat'te App Store Connect'i bağla

### Google Play Yapılandırması
1. Google Play Console'a git
2. In-App Products oluştur:
   - `snapchef_premium_monthly` (₺29,99/ay)
   - `snapchef_premium_yearly` (₺199,99/yıl)
3. Service account JSON'u indir
4. RevenueCat'te Google Play'i bağla

### RevenueCat SDK Entegrasyonu
```dart
// RevenueCat'i başlat
await Purchases.configure(
  PurchasesConfiguration("YOUR_REVENUECAT_SDK_KEY"),
);

// Abonelik durumunu kontrol et
final customerInfo = await Purchases.getCustomerInfo();
final isPremium = customerInfo.entitlements.all["premium"]?.isActive ?? false;
```

## 🌍 Adım 6: Lokalizasyon Yapılandırması

### Dil Dosyaları
- `lib/l10n/app_en.arb` - İngilizce çeviriler
- `lib/l10n/app_tr.arb` - Türkçe çeviriler

### Sistem Diline Göre Otomatik Seçim
```dart
// main.dart
locale: Locale(Platform.localeName.split('_')[0]), // Sistem dilini kullan
```

## 🎨 Adım 7: Uygulama İkonu ve Splash Screen

### Uygulama İkonu
1. 1024x1024 PNG resim hazırla
2. [App Icon Generator](https://appicon.co) kullan
3. İkonları `android/app/src/main/res/` ve `ios/Runner/Assets.xcassets/` dizinlerine koy

### Splash Screen
1. 1242x2688 PNG resim hazırla (iOS)
2. 1080x1920 PNG resim hazırla (Android)
3. Flutter Splash Screen Generator kullan

## 🧪 Adım 8: Test Ortamı Kurulumu

### Firebase Emulator (İsteğe bağlı)
```bash
# Firebase CLI'yi kur
npm install -g firebase-tools

# Emulator'u başlat
firebase emulators:start
```

### Test Cihazı Hazırlama
```bash
# Android emulator
flutter emulators --launch <emulator_name>

# iOS simulator
open -a Simulator

# Fiziksel cihaz bağla
flutter devices
```

## 🚀 Adım 9: Çalıştırma

### Debug Mode
```bash
flutter run
```

### Release Mode
```bash
flutter run --release
```

### Specific Device
```bash
flutter run -d <device_id>
```

## 📱 Adım 10: Android Build

### Debug APK
```bash
flutter build apk --debug
```

### Release APK
```bash
flutter build apk --release
# Çıktı: build/app/outputs/flutter-apk/app-release.apk
```

### Release App Bundle
```bash
flutter build appbundle --release
# Çıktı: build/app/outputs/bundle/release/app-release.aab
```

### Keystore Oluşturma (İlk kez)
```bash
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload

# android/key.properties dosyasını oluştur
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=<path_to_key.jks>
```

## 🍎 Adım 11: iOS Build

### Debug Build
```bash
flutter build ios --debug
```

### Release Build
```bash
flutter build ios --release
```

### Archive Oluşturma
```bash
flutter build ios --release
cd ios
xcodebuild -workspace Runner.xcworkspace -scheme Runner -configuration Release -archivePath build/Runner.xcarchive archive
```

## 📤 Adım 12: Play Store Yayınlama

### Hazırlık
1. Play Store Developer hesabı oluştur ($25)
2. Uygulama oluştur ve temel bilgileri gir
3. Gizlilik Politikası ekle
4. İçerik Derecelendirmesi yap

### Yükleme
1. Release App Bundle oluştur
2. Play Console'da Internal Testing track'e yükle
3. Test et ve onay al
4. Production track'e yükle

### Store Listing
- Açıklama ve başlık
- Ekran görüntüleri (5-8 adet)
- Öne çıkan grafik (1024x500)
- İkon (512x512)
- Kategoriler ve içerik derecelendirmesi

## 🍎 Adım 13: App Store Yayınlama

### Hazırlık
1. Apple Developer hesabı oluştur ($99/yıl)
2. App Store Connect'te uygulama oluştur
3. Sertifikaları ve provisioning profile'ları oluştur

### Yükleme
1. Xcode'da Archive oluştur
2. Organizer'dan App Store'a yükle
3. TestFlight'ta test et
4. App Review'a gönder

## ✅ Kontrol Listesi

- [ ] Flutter ve Dart kurulu
- [ ] Android SDK ve iOS Xcode kurulu
- [ ] Firebase projesi oluşturdu
- [ ] Firebase Services yapılandırıldı
- [ ] Gemini API key oluşturdu
- [ ] RevenueCat yapılandırıldı
- [ ] Lokalizasyon dosyaları kontrol edildi
- [ ] Uygulama ikonu ve splash screen hazırlandı
- [ ] Debug build başarılı
- [ ] Release build başarılı
- [ ] Tüm ekranlar test edildi
- [ ] Firebase Auth test edildi
- [ ] Gemini API test edildi
- [ ] RevenueCat abonelik test edildi

## 🐛 Sorun Giderme

### "flutter: command not found"
```bash
export PATH="$PATH:`pwd`/flutter/bin"
```

### "Gradle build failed"
```bash
flutter clean
flutter pub get
flutter build apk
```

### "CocoaPods error"
```bash
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
```

### "Firebase initialization error"
- `google-services.json` ve `GoogleService-Info.plist` dosyalarını kontrol et
- `firebase_options.dart` bilgilerini güncelle

### "Gemini API error"
- API key'in doğru olduğunu kontrol et
- API'nin etkinleştirildiğini kontrol et
- Quota limitini kontrol et

## 📚 Kaynaklar

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Google Generative AI](https://ai.google.dev)
- [RevenueCat Documentation](https://docs.revenuecat.com)
- [Material Design 3](https://m3.material.io)

---

**Son Güncelleme:** 2026
**Sürüm:** 1.0.0
