FROM php:8.2-apache

# Enable mod_rewrite
RUN a2enmod rewrite

# Copy custom Apache directory override config
COPY allow-override.conf /etc/apache2/conf-available/allow-override.conf
RUN a2enconf allow-override

# Set working directory
WORKDIR /var/www/html

# Copy project files
COPY public/ /var/www/html/

# Permissions
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html
