set -e

# cap parallel compile jobs so low-memory builders don't OOM-kill cc1
PIE_MAKE_JOBS="${PIE_MAKE_JOBS:-2}"

# Install php-redis via PIE
echo "Installing redis extension..."
# phpredis 6.3.0 doesn't build on PHP 8.6 and corrupts the heap under ZTS
# (phpredis/phpredis#2976); the 8.6 fpm images are ZTS. Pin the 6.4.0 release
# candidate and move to 6.4.0 once it ships.
PHPREDIS_VERSION="${PHPREDIS_VERSION:-6.4.0RC3}"
pie install -j"${PIE_MAKE_JOBS}" "phpredis/phpredis:${PHPREDIS_VERSION}"

# Install the php extensions needed by the app
echo "Installing core PHP extensions..."
docker-php-ext-install zip \
                       pdo_mysql \
                       ldap \
                       gd

echo "All PHP extensions installed successfully!"