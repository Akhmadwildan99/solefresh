# SoleFresh

Aplikasi mobile untuk layanan cuci sepatu, dibangun dengan Flutter.

## Struktur Project

```
lib/
├── main.dart                  # Entry point aplikasi
├── constants/
│   ├── app_colors.dart        # Definisi warna aplikasi
│   └── app_theme.dart         # Konfigurasi tema Material
├── screens/
│   └── login_screen.dart      # Halaman login
└── widgets/
    └── app_text_field.dart    # Reusable text field component
```

## Fitur

- Login dengan validasi email & password
- UI modern dengan Material Design 3
- Reusable widget components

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

- **Framework**: Flutter
- **State Management**: setState (built-in)
- **Design System**: Material Design 3

## Arsitektur

Project menggunakan pendekatan separation of concerns:

| Layer | Deskripsi |
|-------|-----------|
| `constants/` | Warna, tema, dan nilai konstan lainnya |
| `screens/` | Halaman-halaman utama aplikasi |
| `widgets/` | Komponen UI yang reusable |
