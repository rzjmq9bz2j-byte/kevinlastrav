# -------------------------------
# Dockerfile para proyecto PHP/HTML/CSS con MySQL
# -------------------------------

# 1️⃣ Imagen base de PHP con Apache
FROM php:8.2-apache

# 2️⃣ Instalar extensiones necesarias para MySQL y PHP
RUN docker-php-ext-install mysqli pdo pdo_mysql

# 3️⃣ Copiar todo el proyecto a la carpeta de Apache
COPY . /var/www/html/

# 4️⃣ Renombrar archivo principal si es necesario
# Apache por defecto busca index.php o index.html
# Si tu archivo principal se llama "inicio.html":
RUN mv /var/www/html/inicio.html /var/www/html/index.html || true

# 5️⃣ Dar permisos correctos
RUN chown -R www-data:www-data /var/www/html

# 6️⃣ Activar mod_rewrite de Apache (opcional, útil para URLs amigables)
RUN a2enmod rewrite

# 7️⃣ Exponer el puerto 80
EXPOSE 80

# 8️⃣ Comando por defecto de Apache
CMD ["apache2-foreground"]
x