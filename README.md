# SINAGA — Website Sekolah dengan Laravel

Website sekolah kini berjalan di Laravel 13 dan memakai Blade untuk tampilan publik dan panel pengelola. Struktur HTML, palet hijau, CSS, tipografi sistem, breakpoint responsif, dan interaksi menu dari situs sebelumnya dipertahankan. HTML lama disimpan sebagai referensi di `resources/legacy/website-original.html`; tidak ada data resmi sekolah yang ditambahkan.

Laravel 13 memerlukan PHP 8.3 atau lebih baru. Ekstensi PHP yang dipakai di lingkungan lokal: `pdo_sqlite`, `sqlite3`, `fileinfo`, `gd`, `mbstring`, `xml`, dan `zip`.

## Instalasi lokal

```sh
composer install
npm ci
cp .env.example .env
```

Atur `APP_NAME`, `APP_URL`, dan `DB_CONNECTION=sqlite` di `.env`.

Siapkan aplikasi dan database:

```sh
php artisan key:generate
touch database/database.sqlite
php artisan migrate --seed
php artisan storage:link
npm run build
bash tools/serve
```

Gunakan `bash tools/serve` untuk menjalankan server lokal dengan batas unggah poster SPMB yang sesuai. Deployment PHP-FPM membaca batas serupa dari `public/.user.ini`.

## Akses melalui ngrok

Untuk membagikan seluruh website (halaman publik, login/admin, dan file unggahan), pasang ngrok, sambungkan authtoken akun ngrok (`ngrok config add-authtoken ...`), lalu jalankan dari root project:

```sh
bash tools/ngrok
```

Buka URL HTTPS yang ditampilkan ngrok. Perintah ini menyalakan server Laravel pada port 8000 dan tunnel ngrok; tekan `Ctrl+C` untuk menghentikan keduanya. Port dapat diubah dengan `SINAGA_PORT=8080 bash tools/ngrok`. Pastikan `npm run build` sudah dijalankan dan akun ngrok sudah dikonfigurasi. Jangan bagikan URL tunnel ke pihak yang tidak boleh mengakses panel admin.

Buka `http://127.0.0.1:8000` untuk website dan `/login` untuk panel. Seeder menambahkan lima akun Guru (`guru1`–`guru5`) dan dua akun Admin (`admin1`, `admin2`), seluruhnya dengan kata sandi awal `sinagajaya`. Menjalankan seeder ulang tidak mengganti kata sandi akun yang sudah ada. Setiap akun hanya dapat memiliki satu sesi aktif; sesi idle dilepas setelah masa berlaku session berakhir.

SQLite berada di `database/database.sqlite`; unggahan berada di `storage/app/public`. Backup database dan direktori storage sebelum deployment atau perubahan skema. Migrasi tambahan mempertahankan tabel pengguna Laravel yang sudah ada.

Setelah menarik perubahan baru ke server, jalankan `composer install --no-dev --optimize-autoloader`, `php artisan migrate --force`, `php artisan storage:link`, lalu `npm ci && npm run build`. Migrasi menerapkan kolom SPMB dan menyelaraskan path poster aktif dengan file poster yang ikut tersimpan di repository. Database berisi data operasional tiap lingkungan; data tersebut tidak disalin oleh Git.

## Foto dan sinkronisasi antar anggota tim

Foto publik disimpan pada disk Laravel `public`, yaitu `storage/app/public`. Repository hanya menyimpan direktori aset yang digunakan aplikasi: `media/` (artikel, pengumuman, akademik, ekstrakurikuler, dan galeri), `school-photos/` (logo serta foto sekolah), dan `spmb/` (poster/dokumentasi SPMB). Direktori `storage` lainnya tetap diabaikan agar log, cache, sesi, dan file privat tidak ikut masuk Git.

Setelah menarik perubahan yang berisi foto, jalankan:

```sh
git pull
php artisan storage:link
```

`public/storage` sengaja tidak disimpan di Git karena itu symbolic link yang bergantung pada lokasi proyek di setiap komputer. Perintah di atas membuat link `public/storage` ke `storage/app/public` pada komputer masing-masing. Jika link lama rusak, hapus hanya link `public/storage`, lalu jalankan kembali perintah tersebut.

Path foto juga tersimpan di database (`content_entries.image_path`, `articles.cover_image`, `site_settings` untuk logo/foto sekolah, serta tabel SPMB). File `sinaga-share.sqlite` di root repository adalah salinan SQLite untuk sinkronisasi tim. File ini memuat konten dan pengaturan publik beserta metadata migrasinya, tetapi tidak memuat akun, sesi, pesan kontak, cache, atau log aktivitas. Database kerja `database/database.sqlite` dan `.env` lokal tetap diabaikan Git.

Untuk mengambil data terbaru di komputer anggota tim, hentikan aplikasi lalu jalankan dari root repository:

```sh
git pull
cp database/database.sqlite database/database.sqlite.backup
cp sinaga-share.sqlite database/database.sqlite
php artisan storage:link
```

Perintah pertama `cp` membuat backup lokal; bila database lokal belum ada, lewati baris itu. Setelah menyalin database share, jalankan `php artisan migrate --seed` agar skema dan akun default diperbarui. Jangan menjalankan `migrate:fresh`. Untuk MySQL/MariaDB, ekspor dan impor tabel data terkait (`site_settings`, `media_assets`, `content_entries`, `articles`, `spmb_settings`, dan `spmb_photos`) ke database yang sudah ada. Gunakan kredensial melalui `.env` lokal—jangan commit `.env` atau dump yang berisi rahasia.

Saat menambahkan foto baru yang memang harus tersedia bagi tim, periksa lalu commit aset dan perubahan data yang diperlukan bersama-sama:

```sh
git status -- storage/app/public
git add storage/app/public/media storage/app/public/school-photos storage/app/public/spmb
```

Untuk deployment atau unggahan yang besar/sering berubah, gunakan storage bersama seperti S3 dan backup database/storage, bukan Git sebagai media sinkronisasi utama.

## Fitur

- Beranda satu halaman mempertahankan desain lama. Rute `/profil`, `/akademik`, `/berita`, `/pengumuman`, `/ekstrakurikuler`, `/ppdb`, `/galeri`, dan `/kontak` membuka bagian yang sesuai. Artikel terbit memiliki halaman `/berita/{slug}`.
- Halaman publik membaca artikel, pengumuman, agenda, profil guru, ekstrakurikuler, prestasi, galeri, dokumen, kontak, dan pengaturan dari database. Jika belum ada data sekolah, halaman tetap menampilkan placeholder.
- Login memakai autentikasi dan sesi Laravel, username atau email, penguncian satu sesi aktif per akun di database, expiry berbasis heartbeat, rate limiting, CSRF, validasi server, serta middleware peran Admin/Guru. Registrasi publik dimatikan.
- Admin mengelola artikel semua penulis, kategori, pengumuman, agenda, guru, ekstrakurikuler, prestasi, galeri, dokumen, pesan kontak, dan pengaturan website. Admin dapat menerbitkan, membatalkan publikasi, meminta revisi, atau menolak artikel.
- Guru membuat draf dan mengirim artikel untuk persetujuan. Guru hanya dapat membaca atau mengubah artikel miliknya sendiri; artikel pending dan terbit tidak dapat diedit oleh Guru.
- Editor mendukung heading, bold/italic/underline, daftar, tautan, kutipan, undo/redo, pratinjau, gambar inline, foto sampul, teks alternatif, dan keterangan.
- Impor Word `.docx` mempertahankan teks, heading, daftar, tautan, dan gambar tertanam sesuai kemampuan konversi PHPWord. Gambar diekstrak ke Laravel Storage, bukan disimpan sebagai Base64 di database.
- HTML artikel disanitasi dengan HTML Purifier. Unggahan gambar divalidasi tipe dan ukuran; dokumen dibatasi ke format kantor yang didukung.

## Database dan data awal

Skema dibuat oleh Laravel migrations: pengguna/peran, kategori, artikel, konten terkelola, metadata media, pengaturan, aktivitas, pesan kontak, sesi, dan password reset. Relasi artikel mengarah ke penulis dan kategori; foreign key menggunakan cascade atau set-null yang sesuai.

Seeder hanya menambahkan kategori dasar dan akun Admin dari `.env`; tidak menambahkan berita, agenda, guru, atau identitas sekolah fiktif.

## Pengujian dan aset

```sh
php artisan test
composer audit
npm audit
```

CSS publik yang dipindahkan ke `resources/css/site.css` berasal dari desain sebelumnya. CSS panel berada di `resources/css/admin.css`; Vite membangun keduanya bersama JavaScript tanpa mengganti desain dengan Tailwind.

## Deployment

GitHub Pages hanya melayani file statis dan tidak menjalankan Laravel/PHP. Workflow penerbitan Pages lama sudah diganti dengan workflow CI Laravel. Untuk deployment paket ini gunakan MySQL/MariaDB, PHP 8.3+, Composer, dan host dengan document root ke `public/`; siapkan storage persisten. Buat database MySQL kosong dengan charset `utf8mb4`, impor `database/sinaga-mysql.sql`, lalu atur `.env` production (`DB_CONNECTION=mysql`, `DB_HOST`, `DB_PORT`, `DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD`) menggunakan kredensial dari panel host. Jangan jalankan migrasi ke database yang sudah diimpor sebelum memastikan tabel migrasi cocok; ekspor ini sudah mencakup skema dan tabel `migrations`. Jangan mengekspos root repository atau file `.env` ke web.

Pada production:

1. Set `APP_ENV=production`, `APP_DEBUG=false`, `APP_URL` HTTPS, kredensial database, dan `SESSION_SECURE_COOKIE=true`.
2. Jalankan `composer install --no-dev --optimize-autoloader`, `npm ci && npm run build`, `php artisan migrate --force`, dan `php artisan storage:link`.
3. Seed Admin pertama dari variabel rahasia `ADMIN_NAME`, `ADMIN_EMAIL`, dan `ADMIN_PASSWORD`, lalu hapus variabel kata sandi dari lingkungan deployment jika kebijakan host mengharuskan.
4. Pastikan `storage/` dan `bootstrap/cache/` dapat ditulis oleh PHP dan memiliki backup terjadwal.

File `CNAME` lama dipertahankan sebagai catatan domain. Arahkan DNS/domain ke host Laravel yang digunakan; file itu sendiri tidak mengaktifkan backend pada GitHub Pages.
