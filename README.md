# GymBro - Antrenman Partneri Bulma ve Mesajlaşma Uygulaması

**İstanbul Beykent Üniversitesi — Mühendislik-Mimarlık Fakültesi — Bilgisayar Mühendisliği Bölümü**  
**Ders:** Mobil Uygulama Programlama (Final Projesi)  
**Öğrenci:** Berke Kerem Kayıkçı (2103022258)  
**Danışman / Öğretim Görevlisi:** Fuat Candan  

---

## Proje Özeti

**GymBro**, spor salonunda veya açık alanda tek başına antrenman yapmak istemeyen sporcuların; deneyim seviyesi, antrenman hedefi (Hipertrofi, Güç/Powerlifting, Kilo Verme/Kardiyo), tercih edilen saat aralığı ve lokasyon/salon bilgisine göre kendilerine en uygun antrenman partnerini (spotter) bulmalarını ve uygulama içi anlık mesajlaşma ile antrenman planlamalarını sağlayan **Flutter & Dart** tabanlı çapraz platform (Android / iOS) mobil uygulamadır.

---

## Temel Özellikler

- **Kullanıcı Girişi & Sporcu Profili:** Ad, seviye, antrenman hedefi, tercih edilen saat, salon/ilçe ve biyografi bilgilerini görüntüleme ve düzenleme.
- **Akıllı Partner Keşfi (Spotter Feed):** Sporcuları kart yapısında listeleme, ada/salona göre arama, seviye ve antrenman hedefine göre anlık filtreleme.
- **Sporcu Detay & Antrenman Daveti:** Sporcu istatistiklerini (seviye, hedef, salon, uygun saatler) inceleme ve tek dokunuşla antrenman daveti gönderme.
- **Gerçek Zamanlı Mesajlaşma Modülü (Chat):** Birebir sohbet ekranı, anlık mesajlaşma akışı, zaman damgası ve hızlı davet şablonları (*"Bugün göğüs-ön kol girelim mi?"*, *"Saat 19:00'da salonda mısın?"*, *"Bench press'te spotter lazım!"*).
- **Modern Koyu Tema (Dark Fitness UI):** Material 3 tasarım dili ile spor atmosferine uygun koyu gri/siyah ve enerjik turuncu-yeşil vurgulu arayüz.

---

## Kullanılan Teknolojiler

| Katman | Teknoloji |
| :--- | :--- |
| **Framework** | Flutter (Material 3) |
| **Programlama Dili** | Dart 3.x (Null Safety) |
| **Mimari Yapı** | Modüler Katmanlı Yapı (`models`, `data`, `theme`, `widgets`, `screens`) |
| **Hedef Platformlar** | Android (APK) & iOS |

---

## Proje Klasör Yapısı

```text
lib/
├── main.dart                      # Uygulama giriş noktası ve tema bağlantısı
├── theme/
│   └── app_theme.dart             # Material 3 Koyu Tema renk paleti ve stiller
├── models/
│   ├── athlete.dart               # Sporcu veri modeli
│   └── chat_message.dart          # Mesaj ve sohbet odası veri modelleri
├── data/
│   └── mock_data.dart             # Başlangıç verileri ve durum yönetimi (AppState)
├── widgets/
│   └── athlete_card.dart          # Keşfet ekranı sporcu kartı bileşeni
└── screens/
    ├── login_screen.dart          # Giriş / Kayıt ekranı
    ├── home_shell.dart            # Alt navigasyon (BottomNavigationBar) iskeleti
    ├── discover_screen.dart       # Partner keşif ve filtreleme ekranı
    ├── athlete_detail_screen.dart # Sporcu profil detay ve davet ekranı
    ├── chats_list_screen.dart     # Aktif sohbetler listesi
    ├── chat_detail_screen.dart    # Birebir mesajlaşma ve hızlı davet ekranı
    └── profile_screen.dart        # Kullanıcı profili görüntüleme ve düzenleme
```

---

## Kurulum ve Çalıştırma

### 1. Projeyi Klonlayın
```bash
git clone https://github.com/<KULLANICI_ADIN>/GymBro.git
cd GymBro
```

### 2. Platform Dosyalarını ve Paketleri Hazırlayın
```bash
flutter create .
flutter pub get
```

### 3. Uygulamayı Çalıştırın
```bash
flutter run
```

### 4. Release APK Oluşturun
```bash
flutter build apk --release
```
Oluşturulan APK dosyası `build/app/outputs/flutter-apk/app-release.apk` yolunda yer alır.
