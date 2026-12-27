# flutter_ui_fundamentals (Course Explorer)

Aplikasi **Course Explorer** merupakan aplikasi Flutter untuk menampilkan informasi mata kuliah, mengelola daftar favorit secara lintas halaman, serta melakukan operasi CRUD (Create, Read, Update, Delete) dengan arsitektur berlapis yang mendukung **Supabase** maupun **REST API**.

## Identitas Pengembang

- **Nama:** Gede Rio Virgiawan Saputra
- **NIM:** 2415051015
- **Program Studi:** Pendidikan Teknik Informatika
- **Universitas:** Universitas Pendidikan Ganesha

## Fitur Aplikasi

- Menampilkan daftar mata kuliah dari Supabase.
- Menambahkan mata kuliah baru.
- Mengubah data mata kuliah.
- Menghapus mata kuliah dengan konfirmasi.
- Mengelola daftar mata kuliah favorit.
- Menampilkan detail mata kuliah.
- Menangani kondisi loading, error, dan data kosong.

## Cara Menjalankan Project

1. Pastikan Flutter SDK telah terpasang (`flutter doctor`).
2. Unduh seluruh dependency:
   ```bash
   flutter pub get
   ```
3. Pastikan konfigurasi Supabase pada `lib/config/supabase_config.dart` sudah sesuai dengan project Supabase Anda, serta tabel `courses` dan RLS policy sudah disiapkan menggunakan [supabase/courses_schema.sql](supabase/courses_schema.sql).
4. Jalankan aplikasi:
   ```bash
   flutter run
   ```
5. Jalankan analisis statis dan widget test:
   ```bash
   flutter analyze
   flutter test
   ```

## Dependency yang Digunakan

- `flutter` (SDK)
- `cupertino_icons: ^1.0.8`
- `provider: ^6.1.5+1` — State management (`ChangeNotifierProvider`, `context.watch`, `context.read`, `Consumer`).
- `http: ^1.6.0` — Klien HTTP untuk integrasi REST API.
- `supabase_flutter: ^2.18.3` — Klien SDK untuk backend database Supabase.

## Struktur Folder dan Tanggung Jawab Layer

```text
lib/
├── main.dart            # Inisialisasi Supabase, wiring dependency/Provider, dan MyApp
├── config/              # Konfigurasi koneksi backend (supabase_config.dart)
├── models/              # Model data & JSON mapping (Course)
├── services/            # Abstraksi CourseDataSource + implementasi REST & Supabase
├── repositories/        # CourseRepository sebagai perantara Provider dan Data Source
├── providers/           # CourseProvider (state loading, error, courses, favorites)
├── screens/             # Halaman utama aplikasi (Home, Courses, Favorites, Profile, Detail, Add, Edit)
└── widgets/             # Komponen UI reusable (CourseCard, ErrorView, FavoriteSummary, FeedbackForm, demo)
```

Arah dependency yang dipertahankan:

`Screen / Widget → CourseProvider → CourseRepository → CourseDataSource → CourseSupabaseService / CourseApiService`

## Dokumentasi REST API

**Nama API:** Course API - Pertemuan 7  
**Base URL:** `https://course-api-pearl.vercel.app`  
**Resource:** `/courses`  
**Struktur JSON:** `id`, `code`, `title`, `credits`, `status` (`planned`, `active`, `done`), `created_at`

### Endpoint yang Digunakan

1. **GET `/courses`** — Mengambil seluruh daftar mata kuliah (`200 OK`, JSON Array).
   ```http
   GET https://course-api-pearl.vercel.app/courses
   ```
2. **POST `/courses`** — Menambahkan mata kuliah baru (`200 OK` / `201 Created`).
   ```http
   POST https://course-api-pearl.vercel.app/courses
   Content-Type: application/json

   {
     "code": "MOB09",
     "title": "Pemrograman Flutter",
     "credits": 3,
     "status": "planned"
   }
   ```
3. **PUT `/courses/{id}`** — Memperbarui mata kuliah berdasarkan `id` (`2xx`).
   ```http
   PUT https://course-api-pearl.vercel.app/courses/1
   Content-Type: application/json

   {
     "code": "MOB01",
     "title": "Git & GitHub",
     "credits": 2,
     "status": "done"
   }
   ```
4. **DELETE `/courses/{id}`** — Menghapus mata kuliah berdasarkan `id` (`2xx`).
   ```http
   DELETE https://course-api-pearl.vercel.app/courses/1
   ```

## Konfigurasi & Database Supabase

Inisialisasi dilakukan pada `main()` di `lib/main.dart` menggunakan `Supabase.initialize(url: SupabaseConfig.url, publishableKey: SupabaseConfig.anonKey)`.

> **Peringatan Keamanan:** Jangan pernah memasukkan **server secret / `service_role` key** ke dalam kode aplikasi Flutter (klien). Gunakan hanya **anon / publishable key** dan atur pembatasan akses melalui Row Level Security (RLS) pada Dashboard Supabase.

### Struktur Tabel `courses`

File SQL tersedia pada [supabase/courses_schema.sql](supabase/courses_schema.sql):

| Kolom | Tipe Data | Keterangan |
|---|---|---|
| `id` | `BIGINT` (Identity, Primary Key) | ID unik mata kuliah |
| `code` | `TEXT` (`NOT NULL`, `UNIQUE`) | Kode mata kuliah (mis. `MOB01`) |
| `title` | `TEXT` (`NOT NULL`) | Nama mata kuliah |
| `credits` | `INTEGER` (`NOT NULL`, `> 0`) | Jumlah SKS |
| `status` | `TEXT` (`planned` \| `active` \| `done`) | Status mata kuliah |
| `created_at` | `TIMESTAMPTZ` (`DEFAULT NOW()`) | Waktu pembuatan baris |

## Memilih Data Source (Supabase vs REST API)

Pergantian sumber data cukup dilakukan pada `lib/main.dart` di bagian inisialisasi `CourseRepository` tanpa mengubah Screen, Provider, maupun Repository:

- **Menggunakan Supabase (aktif saat ini):**
  ```dart
  final repository = CourseRepository(
    CourseSupabaseService(),
  );
  ```
- **Menggunakan REST API:**
  ```dart
  final repository = CourseRepository(
    CourseApiService('https://course-api-pearl.vercel.app'),
  );
  ```
