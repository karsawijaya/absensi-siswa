FROM php:8.2-apache

ENV DEBIAN_FRONTEND=noninteractive

# Install system deps & PHP extensions
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    unzip \
    curl \
    libicu-dev \
    libzip-dev \
    zip \
  && docker-php-ext-install intl mysqli pdo pdo_mysql \
  && a2enmod rewrite \
  && rm -rf /var/lib/apt/lists/*

# Install Composer (global)
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Copy custom Apache vhost to set DocumentRoot -> public/
COPY ./apache.conf /etc/apache2/sites-available/000-default.conf

WORKDIR /var/www/html

# Set permissions (will work, mount will overwrite but permission is OK)
RUN chown -R www-data:www-data /var/www/html || true

EXPOSE 80
