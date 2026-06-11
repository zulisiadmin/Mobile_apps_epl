# Mobile Apps EPL

Aplikasi Flutter sederhana bertema klub English Premier League untuk tugas navigasi 3 halaman.

## Fitur

- Halaman daftar tim EPL menggunakan `ListView.builder`.
- Halaman detail tim menerima data dari halaman daftar lewat constructor.
- Logo klub dapat diklik untuk membuka halaman trofi.
- Tombol `Kembali ke Daftar` memakai `Navigator.popUntil()` agar langsung kembali ke halaman pertama.

## Cara Menjalankan

```powershell
flutter pub get
flutter run
```

## Cara Mengecek

```powershell
flutter analyze
flutter test
```
