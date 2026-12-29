# Flutter UI Fundamentals

Worksheet praktikum Pemrograman Mobile — **Made Bagus Buda Ariawan** (NIM: `2415051064`).

## Struktur Folder
- `lib/main.dart`: Entry point & tema Material 3 (`ColorScheme.fromSeed`).
- `lib/models/topic_item.dart`: Model data topik (`TopicItem.fromJson`).
- `lib/data/student_data_loader.dart`: Loader data JSON lokal via `rootBundle`.
- `lib/widgets/student_header_card.dart`: Kartu header mahasiswa responsif.
- `lib/screens/json_topics_page.dart`: Halaman daftar topik & progres.
- `lib/screens/topic_detail_page.dart`: Halaman detail topik & navigasi kembali.
- `assets/data/student_data.json`: Sumber data JSON lokal.

## Menjalankan Proyek
```bash
flutter pub get
flutter run