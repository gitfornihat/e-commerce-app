# MiniShop — Laravel + MySQL + Stripe Test Mode + Docker Compose

Bu layihə Bulud və DevOps fənni üçün sadə e-commerce praktik nümunəsidir. Sayt 3 məhsul göstərir, istifadəçi məhsulu səbətə əlavə edir və Stripe Checkout test mode ilə ödəniş axınına keçir.

## Texnologiyalar

- Backend: PHP 8.3 + Laravel
- Database: MySQL 8.4
- Payment: Stripe Checkout test mode
- Container: Docker Compose, Nginx, PHP-FPM, MySQL
- Frontend: Blade templates + custom CSS

## İşə salma

```bash
cp .env.example .env
# .env daxilində STRIPE_KEY və STRIPE_SECRET dəyərlərini Stripe test keys ilə dəyiş

docker compose up -d --build
docker compose exec app php artisan migrate --seed
```

Sayt: http://localhost:8080

## Stripe test kartı

Kart nömrəsi: `4242 4242 4242 4242`
Tarix: istənilən gələcək tarix, məsələn `12/34`
CVC: `123`

## Demo axını

1. `/` səhifəsində 3 məhsul görünür.
2. İstifadəçi məhsulu “Səbətə at” düyməsi ilə səbətə əlavə edir.
3. `/cart` səhifəsində məhsul sayı, cəmi məbləğ və silmə funksiyası görünür.
4. “Stripe ilə ödə” düyməsi Stripe Checkout test səhifəsinə yönləndirir.
5. Test kartı ilə ödəniş tamamlandıqda `/checkout/success` səhifəsi açılır və səbət təmizlənir.

## Fayl strukturu

- `app/Models/Product.php` — məhsul modeli
- `app/Http/Controllers/ProductController.php` — məhsul siyahısı
- `app/Http/Controllers/CartController.php` — səbət əməliyyatları
- `app/Http/Controllers/CheckoutController.php` — Stripe checkout session yaradılması
- `database/migrations` — `products` cədvəli
- `database/seeders/DatabaseSeeder.php` — 3 demo məhsul
- `resources/views` — Blade UI səhifələri
- `public/css/app.css` — dizayn
- `docker-compose.yml` — app, nginx və mysql servisləri

## Qeyd

Bu layihə tədris və demo məqsədlidir. Real production mühitində əlavə olaraq autentifikasiya, order cədvəli, webhook doğrulaması, inventory yoxlaması, HTTPS, rate limiting və secret management tətbiq edilməlidir.
