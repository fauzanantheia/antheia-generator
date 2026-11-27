# The Antheia Label Generator

Generator mockup kemasan dan apparel (box, food packaging, pouch, tote bag, t-shirt, vest, manta charm) dengan editor dieline 2D, tampilan 2D realistic, 3D, dan link 3D untuk klien. Satu kode untuk dua bentuk:

- **Website:** dipublikasikan otomatis oleh workflow *Publish website* (GitHub Pages).
- **Aplikasi Android (APK):** dibuat otomatis oleh workflow *Build Android APK*. Ambil di tab **Actions** › run terbaru › **Artifacts** › `antheia-label-apk`.
- **Akun & penyimpanan:** Firebase project `antheia-generator`, paket gratis Spark.

Semua file aplikasi ada di folder utama, tanpa subfolder. Saat build, `arrange-web.sh` menyalin file-file itu ke folder `www` untuk website dan APK.

## Peta file

| File | Fungsi | Kapan diganti |
|---|---|---|
| `index.html` | Seluruh aplikasi: katalog, editor, 3D, akun, link 3D | Setiap ada fitur baru atau perbaikan |
| `firebase-config.js` | Pengaturan Firebase (akun, penyimpanan, link 3D) | Hanya kalau pindah project Firebase |
| `firestore.rules` | Salinan aturan keamanan Firestore; isinya ditempel di Firebase console | Kalau ada fitur yang butuh aturan baru |
| `manifest.webmanifest`, `icon-192.png`, `icon-512.png`, `maskable-512.png` | Ikon dan data "Add to Home screen" untuk website | Jarang |
| `three.min.js`, `OrbitControls.js` | Library 3D | Tidak perlu |
| `firebase-*-compat.js` | Library Firebase | Tidak perlu |
| `capacitor*.js` | Penghubung aplikasi Android (simpan/bagikan file) | Tidak perlu |
| `ic_launcher*.png`, `ic_launcher_background.xml`, `splash.png` | Ikon aplikasi Android dan layar pembuka | Kalau ganti logo |
| `package.json` | Nomor versi aplikasi Android (`"version"`) dan library Capacitor | Saat menaikkan nomor versi |
| `capacitor.config.json` | Nama dan ID aplikasi Android | Tidak perlu |
| `arrange-web.sh`, `android-setup.sh`, `android-build.sh` | Langkah build website dan APK | Hanya kalau proses build berubah |
| `.github/workflows/*.yml` | Pemicu build otomatis di GitHub | Hampir tidak pernah |

## Cara update

1. Di folder utama repository: **Add file › Upload files**.
2. Seret file yang berubah (biasanya hanya `index.html`). File lama otomatis tertimpa. Klik **Commit changes**.
3. Website dan APK baru dibuat otomatis. APK ada di tab **Actions**.

File baru (misalnya gambar atau halaman baru) cukup di-upload ke folder utama juga. File itu otomatis ikut ke website dan APK.

- `firestore.rules` baru: upload ke folder utama, lalu tempel isinya di Firebase console › Firestore Database › **Rules** › **Publish**.
- File `.yml` baru: upload ke folder `.github/workflows`.
- Nomor versi yang tampil di Android: ubah `"version"` di `package.json`. Nomor build internal naik otomatis, jadi APK baru selalu bisa dipasang di atas yang lama.
- Mengubah file `.md` tidak memicu build APK.

Panduan lengkap (setup dari awal, kunci tanda tangan, masalah umum) ada di `PANDUAN.md` yang dikirim bersama paket ini.
