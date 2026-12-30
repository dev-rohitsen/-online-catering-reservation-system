FROM php:8.2-apache

# Enable Apache modules required by .htaccess
RUN a2enmod rewrite headers

# Allow .htaccess overrides in /var/www/html
RUN sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf

# Configure recommended PHP settings
RUN { \
    echo 'date.timezone = Asia/Manila'; \
    echo 'display_errors = Off'; \
    echo 'log_errors = On'; \
    echo 'upload_max_filesize = 20M'; \
    echo 'post_max_size = 25M'; \
} > /usr/local/etc/php/conf.d/app.ini

WORKDIR /var/www/html

COPY . /var/www/html/
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN sed -i 's/\r$//' /usr/local/bin/docker-entrypoint.sh \
    && chmod +x /usr/local/bin/docker-entrypoint.sh \
    && mkdir -p /var/www/html/uploads \
    && chown -R www-data:www-data /var/www/html/uploads /var/www/html/about.html /var/www/html/privacy_policy.html

EXPOSE 10000

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
