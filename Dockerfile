FROM php:5.6-apache

RUN echo "deb [trusted=yes] http://archive.debian.org/debian stretch main" \
    > /etc/apt/sources.list

RUN apt-get -o Acquire::Check-Valid-Until=false update \
    && apt-get install -y \
        libpng-dev \
        libjpeg-dev \
        libfreetype6-dev \
        libmcrypt-dev \
        zip \
        unzip \
    && docker-php-ext-configure gd \
        --with-freetype-dir=/usr \
        --with-jpeg-dir=/usr \
    && docker-php-ext-install mysql mysqli gd zip mcrypt \
    && a2enmod rewrite \
    && rm -rf /var/lib/apt/lists/*
