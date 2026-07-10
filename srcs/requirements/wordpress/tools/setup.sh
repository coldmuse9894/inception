#!/bin/sh

# 1. 비밀 정보 로드 (Secrets)
SQL_PASSWORD=$(cat /run/secrets/db_password)
ADMIN_PASSWORD=$(cat /run/secrets/wp_admin_password)
USER_PASSWORD=$(cat /run/secrets/wp_user_password)

# 2. 워드프레스 초기화 (데이터가 없을 때만 실행)
if [ ! -f "$WP_DATA_PATH/wp-config.php" ]; then
    echo "WordPress: Initializing installation..."

    wp core download --allow-root --path="$WP_DATA_PATH"

    wp config create --allow-root \
        --dbname="$SQL_DATABASE" \
        --dbuser="$SQL_USER" \
        --dbpass="$SQL_PASSWORD" \
        --dbhost=mariadb:3306 \
        --path="$WP_DATA_PATH"

    wp core install --allow-root \
        --url="https://$DOMAIN_NAME" \
        --title="$SITE_TITLE" \
        --admin_user="$ADMIN_USER" \
        --admin_password="$ADMIN_PASSWORD" \
        --admin_email="$ADMIN_EMAIL" \
        --path="$WP_DATA_PATH"

    wp config set FORCE_SSL_ADMIN true --allow-root --path="$WP_DATA_PATH"

    wp user create --allow-root "$USER_ID" "$USER_EMAIL" \
        --role=author \
        --user_pass="$USER_PASSWORD" \
        --path="$WP_DATA_PATH"
fi

# 3. 런타임 환경 설정
# 소유권 변경 및 PHP-FPM 소켓 폴더 준비
chown -R www-data:www-data "$WP_DATA_PATH"
mkdir -p /run/php
chown -R www-data:www-data /run/php

# 4. PHP-FPM 실행 (Alpine 3.22 / PHP 8.3)
# exec를 사용하여 PID 1번을 유지함 (컨테이너 관리 효율화)
echo "Starting PHP-FPM 8.3 on Alpine 3.22..."
exec php-fpm83 -F