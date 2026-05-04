Undercover School
Aplikasi manajemen les private untuk pengajar. Dibuat untuk memenuhi Ujian Tengah Semester Pemrograman Mobile.

Daftar Fitur
Halaman 1 — Login Pengajar
Form login dengan validasi email (regex) dan password (min 8 karakter, huruf, angka).
State management: isLoading, errorMessage, isPasswordVisible.
Toggle show/hide password dan loading indicator pada tombol.
Halaman 2 — Lupa Password
Form input email dengan validasi format.
Loading state pada tombol dan Dialog sebagai feedback visual.
Halaman 3 — Dashboard Pengajar
Menampilkan data user yang login dari state aplikasi.
ListView.builder dengan 12 item menu dummy bertema les private.
Card dengan shadow, rounded corner, dan padding.
Bottom Navigation Bar dan statistik ringkas (Row + Expanded + Stack).
Logout menggunakan Navigator.pushAndRemoveUntil.

Screenshot Aplikasi
1. Halaman Login
Halaman Login

2. Halaman Lupa Password
Halaman Lupa Password

3. Halaman Dashboard
Halaman Dashboard

Struktur Folder
lib/
├── main.dart
├── models/
│ ├── user_model.dart
│ └── menu_item_model.dart
├── screens/
│ ├── login_screen.dart
│ ├── forgot_password_screen.dart
│ └── dashboard_screen.dart
├── utils/
│ ├── validators.dart
│ ├── constants.dart
│ └── routes.dart
└── widgets/
├── custom_text_field.dart
├── loading_button.dart
└── menu_card.dart


## Cara Menjalankan
```bash
flutter pub get
flutter run

Kredensial Demo
Email: admin@undercoverschool.com
Password: Admin123
Package yang Digunakan
Tidak ada package tambahan. Seluruh fitur menggunakan Flutter SDK bawaan agar meminimalkan risiko konflik versi dan memudahkan penjelasan saat demo.
