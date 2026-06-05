# Planet Padel

Planet Padel adalah salinan/migrasi dari aplikasi penyewaan lapangan lama di folder `lapangan`, disiapkan sebagai project baru dengan target Laravel 13.

## Target Stack

- PHP ^8.3
- Laravel ^13.0
- Jetstream ^5.5
- Livewire ^4.3
- Sanctum ^4.3
- PHPUnit ^12.0

## Setup

```bash
composer install
npm install
php artisan key:generate
php artisan migrate
php artisan storage:link
```

Pastikan database `.env` mengarah ke database baru:

```dotenv
DB_DATABASE=planet_padel
```

## Catatan Migrasi

Folder `vendor`, `node_modules`, `composer.lock`, dan `package-lock.json` lama tidak ikut dipakai agar dependency baru tidak terkunci ke Laravel 8. Setelah PHP dan Composer tersedia, jalankan `composer install` untuk membuat lockfile baru sesuai Laravel 13.
