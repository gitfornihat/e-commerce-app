FROM composer:2 AS vendor
WORKDIR /app
COPY composer.json composer.json
RUN composer install --no-interaction --prefer-dist --optimize-autoloader --no-dev --no-scripts
COPY . .
RUN composer dump-autoload --optimize

FROM php:8.3-fpm-alpine
WORKDIR /var/www/html
RUN docker-php-ext-install pdo pdo_mysql
COPY --from=vendor /app /var/www/html
RUN chown -R www-data:www-data storage bootstrap/cache
EXPOSE 9000
CMD ["php-fpm"]
