# Laporan Pengujian SINAGA

**Tanggal:** 7 Desember 2026  
**Sumber kasus uji:** `Test Case .xlsx` (100 kasus, Sheet1)  
**Lingkungan:** aplikasi lokal, SQLite lokal untuk HTTP smoke test, PHPUnit dengan SQLite in-memory, Chrome headless.

## Ringkasan setelah perbaikan

- Suite PHPUnit: **77 tes, 77 lulus** (1.456 assertion).
- Build aset produksi `npm run build`: **lulus**.
- Smoke test 12 URL publik: **semua HTTP 200**.
- Pemeriksaan tautan internal: **21 target, tidak ditemukan respons 4xx**.
- Satu referensi gambar sampul yang filenya hilang sekarang menampilkan placeholder, tanpa broken image.
- Chrome pada lebar 320 dan 390 px: **tidak ditemukan overflow horizontal** pada halaman yang diperiksa.
- Beban lokal ringan: **20 GET dengan 8 worker dan 10 reload, semuanya HTTP 200**. Ini bukan uji kapasitas hosting.

Kolom “Hasil Aktual” dan “Bukti Pengujian / URL” di workbook masih kosong. Status `DONE` yang sudah tertulis di workbook tidak dipakai sebagai bukti; hasil di laporan ini berasal dari pengujian yang dijalankan sekarang.

## Perbaikan yang diterapkan

- Menambahkan breadcrumb pada halaman detail konten publik, termasuk tautan kembali ke Beranda dan bagian terkait.
- Membatasi item grid kontak agar panel tidak memaksa lebar halaman pada viewport sempit.
- `Article::cover_url` kini memeriksa file pada disk publik. Jika file sampul tidak ada, halaman memakai placeholder yang sudah tersedia. Referensi untuk artikel ID 6 masih ada di database lokal, tetapi file sumbernya belum dipulihkan.
- Memperbarui tes footer agar memeriksa isi footer, bukan spasi/urutan atribut HTML; juga menyesuaikan ekspektasi dengan watermark aktif `Boundless Crew`.
- Memperbarui tes SPMB agar mengikuti label dan field yang dipakai form saat ini, termasuk `title` yang memang wajib.

## Pemeriksaan yang lulus

- URL publik `/`, `/profil`, `/akademik`, `/informasi`, `/berita`, `/pengumuman`, `/ekstrakurikuler`, `/galeri`, `/kontak`, `/ppdb`, `/spmb`, dan `/login` memberi HTTP 200.
- 21 tautan internal yang ditemukan mengarah ke respons tanpa 4xx.
- URL pengelolaan Admin/Guru tanpa login mengalihkan ke `/login` (HTTP 302).
- `/.env` dan `/.git/config` tidak dapat diakses (HTTP 404).
- Detail berita tidak tersedia dan URL acak memberi HTTP 404.
- POST formulir kontak tanpa token CSRF ditolak (HTTP 419).
- Chrome pada viewport 320 dan 390 px tidak lagi menunjukkan overflow di Beranda, Kontak, Profil, Akademik, Galeri, dan detail berita.
- Detail artikel dengan referensi sampul yang tidak memiliki file menampilkan placeholder tanpa meminta URL gambar yang rusak.
- 20 permintaan berbarengan (8 worker) dan 10 reload Beranda berhasil tanpa respons selain HTTP 200.
- `npm run build` berhasil menghasilkan manifest dan aset Vite.
- Seluruh 77 tes PHPUnit lulus.

## Belum dapat diverifikasi secara lokal

Kasus berikut memerlukan lingkungan/perangkat/akses yang tidak tersedia di workspace ini atau belum dijalankan sebagai operasi produksi:

- TC-055: pemutusan jaringan saat formulir dikirim.
- TC-059–060: masa sesi habis dan akses kembali melalui tab browser lama.
- TC-065: perilaku error pada konfigurasi produksi sebenarnya.
- TC-066–070: seluruh aturan duplikasi, penghapusan kategori terpakai, dan siklus file gambar artikel secara end-to-end di UI.
- TC-074–078: uji lengkap Firefox, Edge, Android, dan iPhone. Chrome headless saja yang dipakai untuk ukuran layar.
- TC-080–082: zoom browser 200%, semua rasio gambar, dan konten teks panjang.
- TC-088–089: HTTPS, DNS, dan pengalihan www/non-www; belum ada domain hosting yang diuji.
- TC-093–100: backup/restore, deployment dan rollback, log produksi, kapasitas, serta izin pada hosting.

TC-086 hanya diuji secara ringan di server lokal; hasil tersebut tidak mewakili kapasitas hosting.

## Kesimpulan

Masalah aplikasi dan kegagalan tes lokal yang ditemukan pada putaran awal telah diperbaiki; seluruh suite otomatis lulus dan overflow 320 px sudah hilang. File gambar sampul pada database lokal masih tidak tersedia, tetapi halaman kini menampilkan fallback dengan aman. Karena uji hosting, konfigurasi produksi, browser/perangkat lain, dan prosedur backup/rollback belum dilakukan, **hasil ini belum menjadi kelulusan penuh atas 100 kasus uji**.
