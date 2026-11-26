FROM php:8.4-cli

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        git \
        libicu-dev \
        libonig-dev \
        libsqlite3-dev \
        libzip-dev \
        unzip \
    && docker-php-ext-install intl pdo_sqlite zip \
    && (php -m | grep -qi '^mbstring$' || docker-php-ext-install mbstring) \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /app

ENV APP_ENV=dev \
    APP_DEBUG=1 \
    COMPOSER_ALLOW_SUPERUSER=1

COPY . .

# Install the versions pinned in composer.lock, including the demo's dev tools.
RUN composer install --no-interaction --prefer-dist --no-progress --optimize-autoloader --no-scripts

# Do not depend on a local hidden .env file or on Composer recipes creating one.
COPY docker/demo.env /app/.env

RUN test -r /app/.env \
    && php bin/console cache:clear --no-interaction \
    && php bin/console assets:install public --no-interaction \
    && php bin/console importmap:install --no-interaction \
    && chown -R www-data:www-data var public/uploads

USER www-data

EXPOSE 8000

CMD ["php", "-S", "0.0.0.0:8000", "-t", "public"]
