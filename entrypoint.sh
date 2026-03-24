#!/bin/bash

echo "🚀 Starting Laravel..."

cd /var/www

# Wait for DB
echo "⏳ Waiting for DB..."
sleep 10

# Run setup
php artisan key:generate --force
php artisan migrate --force

# Clear cache
php artisan config:clear
php artisan cache:clear

# Permissions
chown -R www-data:www-data storage bootstrap/cache
chmod -R 775 storage bootstrap/cache

echo "✅ Starting PHP-FPM..."

exec php-fpm
