# myportofolio_mobile

Aplikasi klien Flutter untuk mengelola dan menampilkan portofolio proyek serta pengalaman (*experiences*) yang terintegrasi dengan *backend* Django REST Framework (DRF).

---

## Tautan Backend & Verifikasi End-to-End

* **Repositori Backend Django:** `<https://github.com/username/nama-repo-backend>`
* **URL API yang Di-deploy:** `<https://nama-app-anda.pbp.cs.ui.ac.id>`
* **Endpoint Utama:**
  * `POST /api/v1/auth/token/` — Autentikasi dan pengambilan token
  * `POST /api/v1/auth/logout/` — Invalidasi token sesi
  * `GET, POST /api/v1/projects/` — Daftar dan tambah proyek portofolio
  * `GET, POST /api/v1/experiences/` — Daftar dan tambah pengalaman (*experiences*)

*(Ganti placeholder `<...>` di atas dengan URL repositori GitHub dan alamat deployment Django Anda sebelum mengumpulkan tugas.)*

---

## Prasyarat

* **Flutter SDK** (`>= 3.x`) & **Dart SDK**
* **Backend Django** (dapat dijalankan secara lokal maupun mengarah ke server *deployment*)
* Browser (Chrome/Edge) untuk target Web, atau Android Emulator / perangkat fisik

---

## Langkah Setup & Menjalankan Aplikasi

### 1. Clone Repositori & Instal Dependensi
```bash
git clone https://github.com/ClevraldoLimuel/myportofolio_mobile.git 
cd myportofolio_mobile
flutter pub get
```

Nama : Clevraldo Limuel

NPM : 2506656583

Kelas: PBP B

## WEEK 9
Progress:

Membuat form tambah project dan tambah experience serta left_drawer

Menghubungkan kedua form yang dibuat dengan menu dan drawer

Challenges:
Tantangan yang saya hadapi adalah menemukan cara untuk bagian input form tanggal. Awalnya saya berencana memakai inputDatePickerFormField, tetapi karena kombinasi TextFormField dan showDatePicker lebih sederhana (dan tertulis di web tugas), saya menggunakan pilihan yang kedua itu.

AI Disclosure:
Saya tidak menggunakan AI

### TUGAS 8

1. Navigator.push() menambahkan rute ke atas stack, Navigator.pushReplacement() menukar rute teratas dengan rute yang akan di push, dan Navigator.pop() menghapus rute teratas dan menampilkan halaman dibawahnya sebagai halaman aktif. Saya menggunakan push() untuk membuka ProjectForm dan ExperienceForm dari kartu aksi (bukan pushReplacement supaya halaman home tidak ter-replace). Untuk opsi home di drawer, saya menggunakan Navigator.popUntil() untuk membersihkan route stack, lalu Navigator.pushReplacement in case kalau halaman home tidak sengaja ter-replace.
2. Scaffold memberikan pembagian yang konsisten untuk tiap halaman dimana halaman akan dibagi menjadi (kira-kira) header, body, dan sidebar/sidecontent. Appbar mengatur bagian atas/header halaman, mengatur ikon drawer, judul halaman, dan lain-lain. Drawer menyediakan menu akses samping yang dapat digunakan sebagai akses mudah bagi pengguna untuk berpindah halaman ke halaman. Warna tema dapat ditentukan di level MaterialApp, yang kemudian dapat diambil dengan Theme.of(context).colorScheme
3. Formulir dibangun dengan Scaffold -> (body) SingleChildScrollView -> Column -> Padding -> FormField. Scaffold untuk memberi kerangka, SingleChildScrollView supaya tampilan tidak overflow (yang akan menyebabkan error, dan singleChild karena childnya memang satu), Column digunakan untuk mengikuti cara pembacaan yang natural, yaitu dari atas ke bawah (per baris), dan Padding digunakan supaya tiap FormField memiliki total lebar dengan whitespace yang serupa, yaitu rata dari kiri ke kanan, sehingga tidak tumpang tindih.
4. Validator berguna untuk memvalidasi input pengguna, sehingga hasil yang diberikan dari form memenuhi constraint dari model atau aturan yang berlaku, ketika fungsi validate() dipanggil. Pembatasan papan ketik tidak dapat mencegah pengguna untuk memberikan input yang kosong atau logically incorrect (i.e negative values when positive values are expected).

## WEEK 10

Progress:
Mengintegrasiikan backend project dan experience serta auth dari proyek django dengan flutter

Mengimplementasikan fungsionalitas tambah projek dan experience serta views nya

### TUGAS 8

1. @JsonSerializable(fieldRename: FieldRename.snake) memberikan type safety dan otomatis memetakan konvensi camelCase di Dart menjadi snake_case milik Django, sedangkan @JsonKey(includeToJson: false) mengecualikan field read-only seperti id saat serialisasi POST agar tidak ditolak server. Pendekatan ini mencegah bug salah ketik nama key JSON (seperti mengirim startedAt alih-alih started_at) serta bug ketidaksesuaian tipe data pada Experience (misalnya ended_at yang nullable atau format tanggal).

2. Inisialisasi Future di initState() memastikan pemanggilan API hanya dijalankan sekali saat widget dibuat, sedangkan menaruhnya di build() akan memicu pemanggilan jaringan berulang setiap kali widget di-rebuild (seperti saat mengetik di form). Sementara itu, melempar ApiException pada status non-2xx memungkinkan UI membedakan dan menangani jenis kegagalan secara spesifik (misalnya mengarahkan ulang ke login saat 401 atau menampilkan pesan validasi saat 400), alih-alih menganggap kegagalan server sebagai data kosong (null).

3. SessionAuthentication bersifat stateful menggunakan cookie sesi peramban dan wajib menyertakan token CSRF, sedangkan TokenAuthentication bersifat stateless dengan mengirimkan header Authorization: Token <token> pada setiap permintaan. myportofolio_mobile memakai TokenAuthentication karena klien mobile/desktop tidak mengelola cookie sesi dan CSRF peramban secara otomatis, sementara SessionAuthentication tetap diaktifkan di Django agar aplikasi web dan halaman Django Admin tetap berfungsi normal.

4. Job build (very_good_workflows) menjalankan pemeriksaan kualitas kode otomatis (dart format --set-exit-if-changed, flutter analyze, dan flutter test), sedangkan build_apk mengompilasi aplikasi menjadi artefak rilis APK Android setelah job build lolos. Berkas *.g.dart dimasukkan ke .gitignore karena merupakan kode turunan (generated code) yang dapat direproduksi kapan saja dan rawan menimbulkan merge conflict di Git, sehingga cukup di-generate ulang di dalam pipeline CI melalui build_runner sebelum tahap analisis dan build.
