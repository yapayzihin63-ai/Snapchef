# SnapChef APK Derleme Rehberi

Bu rehber, SnapChef Flutter uygulamasını APK olarak derlemek için adım adım talimatlar içerir.

## 📋 Gereksinimler

- **Windows, macOS veya Linux** bilgisayar
- **Flutter SDK** (3.19.0 veya üzeri)
- **Android SDK** (API 21+)
- **Git**
- **5-10 dakika zaman**

---

## 🚀 Adım 1: Flutter SDK'yı Kur

### Windows
1. https://flutter.dev/docs/get-started/install/windows adresine git
2. Flutter SDK'yı indir
3. `C:\flutter` klasöründe aç
4. PATH'e ekle:
   - Başlat → Ortam Değişkenleri → PATH → Düzenle
   - `C:\flutter\bin` ekle

### macOS
```bash
brew install flutter
```

### Linux
```bash
cd ~
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:$HOME/flutter/bin"
```

---

## 📦 Adım 2: Projeyi İndir

### GitHub'dan ZIP İndir
1. https://github.com/yapayzihin63-ai/Snapchef adresine git
2. **Code** → **Download ZIP** tıkla
3. Bilgisayarında bir klasöre aç

**Veya Terminal ile:**
```bash
git clone https://github.com/yapayzihin63-ai/Snapchef.git
cd Snapchef
```

---

## 🔧 Adım 3: Bağımlılıkları Yükle

Proje klasöründe terminal açıp çalıştır:

```bash
flutter pub get
```

Bu işlem 2-3 dakika sürer.

---

## 🛠️ Adım 4: Android Emulator Hazırla (İsteğe Bağlı)

Fiziksel cihazınız varsa bu adımı atlayabilirsiniz.

```bash
# Emulator'ları listele
flutter emulators

# Emulator başlat
flutter emulators --launch <emulator_name>

# Veya fiziksel cihazı bağla
flutter devices
```

---

## 📱 Adım 5: Debug APK Derle

```bash
flutter build apk --debug
```

**Çıktı:** `build/app/outputs/flutter-apk/app-debug.apk`

---

## 📦 Adım 6: Release APK Derle (Önerilen)

Release APK daha optimize edilmiş ve daha küçüktür.

```bash
flutter build apk --release
```

**Çıktı:** `build/app/outputs/flutter-apk/app-release.apk`

---

## 📱 Adım 7: APK'yı Cihaza Yükle

### Fiziksel Cihaz
```bash
flutter install
```

### Emulator
```bash
flutter run
```

---

## 🎯 Alternatif: App Bundle (Play Store için)

Play Store'a yüklemek için App Bundle kullan:

```bash
flutter build appbundle --release
```

**Çıktı:** `build/app/outputs/bundle/release/app-release.aab`

---

## ⚠️ Sorun Giderme

### "flutter: command not found"
```bash
# PATH'e Flutter'ı ekle
export PATH="$PATH:$HOME/flutter/bin"
```

### "No Android SDK found"
```bash
# Android SDK'yı kur
flutter doctor --android-licenses
```

### "Gradle build failed"
```bash
flutter clean
flutter pub get
flutter build apk --debug
```

### "FAILURE: Build failed"
- Android SDK API level 21+ kurulu olduğundan emin ol
- `flutter doctor` çalıştır ve sorunları gider

---

## 📊 Build Süresi

- **Debug APK:** 3-5 dakika
- **Release APK:** 5-10 dakika

---

## 📥 Dosya Konumları

| Dosya | Konum |
|-------|-------|
| Debug APK | `build/app/outputs/flutter-apk/app-debug.apk` |
| Release APK | `build/app/outputs/flutter-apk/app-release.apk` |
| App Bundle | `build/app/outputs/bundle/release/app-release.aab` |

---

## 🔗 Kaynaklar

- [Flutter Documentation](https://flutter.dev/docs)
- [Android SDK Setup](https://developer.android.com/studio/install)
- [Play Store Publishing](https://developer.android.com/studio/publish)

---

## ✅ Kontrol Listesi

- [ ] Flutter SDK kurulu
- [ ] Android SDK kurulu
- [ ] Proje indirildi
- [ ] `flutter pub get` çalıştırıldı
- [ ] `flutter build apk --debug` başarılı
- [ ] APK dosyası oluşturuldu
- [ ] APK cihaza yüklendi

---

## 💡 İpuçları

1. **İlk kez derlemek uzun sürer** - Gradle cache'i inşa eder
2. **Release APK daha hızlı** - Obfuscation ve minification yapılır
3. **Debug APK test için** - Daha hızlı derlenme
4. **App Bundle Play Store için** - Otomatik optimize edilir

---

**Sorular mı? Rehberi takip etmeye devam et!**

---

**Son Güncelleme:** 2026  
**Sürüm:** 1.0.0  
**Platform:** Android
