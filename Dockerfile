FROM php:8.5.8-apache

RUN apt update && apt install -y unzip libzip-dev curl sendmail \
      libmemcached-dev libssl-dev zlib1g-dev libpng-dev libc-client-dev \
      libkrb5-dev libicu-dev libzip-dev libjpeg-dev libwebp-dev \
      libfreetype6-dev && \
    pecl install memcached-3.2.0 && \
    docker-php-ext-configure zip && \
    docker-php-ext-configure imap --with-imap-ssl --with-kerberos && \
    docker-php-ext-configure gd --with-freetype --with-jpeg && \
    docker-php-ext-install -j "$(nproc)" gd gettext imap intl mysqli sockets zip && \
    docker-php-ext-enable memcached opcache
