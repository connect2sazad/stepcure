FROM php:8.2-apache

RUN apt-get update && apt-get install -y --no-install-recommends \
    libpng-dev libjpeg62-turbo-dev libfreetype6-dev libonig-dev libzip-dev unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) mysqli gd mbstring zip opcache \
    && a2enmod rewrite headers \
    && rm -rf /var/lib/apt/lists/*
COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
WORKDIR /var/www/html
COPY composer/composer.json composer/composer.lock ./composer/
RUN composer install --working-dir=composer --no-dev --prefer-dist --no-interaction --optimize-autoloader
COPY . .
COPY docker/config.php config/config.php
COPY docker/apache.conf /etc/apache2/conf-available/stepcure.conf
COPY docker/php.ini /usr/local/etc/php/conf.d/stepcure.ini
RUN a2enconf stepcure && mkdir -p uploads system_generated /var/lib/php/sessions \
    && chown -R www-data:www-data uploads system_generated /var/lib/php/sessions
ENTRYPOINT ["sh", "/var/www/html/docker/entrypoint.sh"]
CMD ["apache2-foreground"]
