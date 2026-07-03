# SoleFresh

Aplikasi mobile untuk layanan cuci sepatu, dibangun dengan Flutter.

## Struktur Project

```
lib/
├── main.dart                        # Entry point & root navigator
├── constants/
│   ├── app_colors.dart              # Definisi warna aplikasi
│   └── app_theme.dart               # Konfigurasi tema Material 3
├── controllers/
│   ├── auth_controller.dart         # Autentikasi & session management
│   ├── home_controller.dart         # Data home (user, services, orders)
│   └── order_controller.dart        # Data daftar pesanan
├── models/
│   ├── user_model.dart              # Model data user
│   ├── order_model.dart             # Model data pesanan
│   └── service_model.dart           # Model data layanan
├── screens/
│   ├── landing_screen.dart          # Halaman landing (sebelum login)
│   ├── dashboard_screen.dart        # Halaman utama setelah login
│   ├── orders_screen.dart           # Daftar pesanan dengan tab Active/Completed
│   ├── profile_screen.dart          # Profil user & menu pengaturan
│   └── login_screen.dart            # Halaman login standalone (reserved)
└── widgets/
    ├── app_text_field.dart          # Reusable text field component
    ├── service_card.dart            # Card untuk item layanan
    └── order_tile.dart              # Tile untuk item pesanan
```

## Fitur

- Persistent login session menggunakan `shared_preferences`
- Auto-restore session saat app dibuka kembali
- Navigasi otomatis berdasarkan status autentikasi
- Dashboard dengan layanan & pesanan terkini
- Daftar pesanan dengan filter Active / Completed
- Profil user dengan menu pengaturan
- UI modern dengan Material Design 3

## Prasyarat

- Flutter SDK ^3.12.1
- Dart SDK (bundled with Flutter)

## Cara Menjalankan

```bash
# Install dependencies
flutter pub get

# Jalankan di emulator/device
flutter run

# Build APK release
flutter build apk --release
```

## Teknologi

| Package | Versi | Kegunaan |
|---------|-------|----------|
| `flutter` | SDK | Framework utama |
| `provider` | ^6.1.2 | State management |
| `shared_preferences` | ^2.3.2 | Persistent session storage |

## Arsitektur

Project menggunakan pendekatan separation of concerns:

| Layer | Deskripsi |
|-------|-----------|
| `constants/` | Warna, tema, dan nilai konstan |
| `controllers/` | Business logic & state (ChangeNotifier) |
| `models/` | Data class & serialisasi JSON |
| `screens/` | Halaman-halaman utama aplikasi |
| `widgets/` | Komponen UI yang reusable |

## Alur Autentikasi

```
App Start
   │
   ├─ restoreSession() ──► session ada? ──► DashboardScreen
   │                                  └──► LandingScreen
   │
LandingScreen
   │
   └─ "Get Started" ──► _LoginSheet (bottom sheet)
                              │
                        login berhasil?
                              ├─ Ya ──► simpan ke SharedPreferences
                              │         └──► DashboardScreen (auto via Consumer)
                              └─ Tidak ──► tampilkan error
```

## Demo Users

Gunakan kredensial berikut untuk login di aplikasi:

| Nama | Email | Password |
|------|-------|----------|
| Akhmad Wildan | wildan@solefresh.com | wildan123 |
| Budi Santoso | budi@solefresh.com | budi1234 |
| Citra Dewi | citra@solefresh.com | citra123 |

### Contoh JSON User

```json
[

  {
    "id": "u2",
    "name": "Budi Santoso",
    "email": "budi@solefresh.com",
    "password": "budi1234",
    "avatar_url": null,
    "phone": "+62 821-9876-5432"
  },
  {
    "id": "u3",
    "name": "Citra Dewi",
    "email": "citra@solefresh.com",
    "password": "citra123",
    "avatar_url": null,
    "phone": "+62 857-1122-3344"
  }
]
```

> **Catatan:** Data user di atas adalah mock data untuk keperluan development.
> Pada production, autentikasi harus menggunakan API backend yang aman dan password harus di-hash.
