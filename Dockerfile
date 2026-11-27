FROM php:8.2-apache
COPY . /var/www/html/

# Instalar extensiones necesarias
RUN docker-php-ext-install pdo pdo_mysql mysqli
RUN a2enmod rewrite

# Permisos globales para Apache y estilos CSS
RUN sed -i 's/AllowOverride None/AllowOverride All/g' /etc/apache2/apache2.conf
RUN echo '<Directory /var/www/html/>\n\tOptions Indexes FollowSymLinks\n\tAllowOverride All\n\tRequire all granted\n</Directory>' >> /etc/apache2/apache2.conf

EXPOSE 80

