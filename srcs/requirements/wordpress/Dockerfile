# 1. Base Image: Penultimate stable version (Alpine 3.22)
FROM alpine:3.22

# 2. 시스템 환경 통합 구축 (패키지 설치 + 유저 생성 + WP-CLI 설치)
# - apk: 패키지 설치 (PHP 8.3)
# - adduser: PHP-FPM 실행을 위한 유저/그룹 생성
# - curl: WP-CLI 설치 및 바이너리 이동
RUN apk add --no-cache \
    php83 \
    php83-fpm \
    php83-mysqli \
    php83-phar \
    php83-mbstring \
    php83-tokenizer \
    mariadb-client \
    curl && \
    adduser -S www-data -G www-data || true && \
    curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp && \
    echo "memory_limit = 512M" > /etc/php83/conf.d/docker-php-memlimit.ini

# 3. 설정 파일 및 실행 스크립트 복사
# - --chmod 옵션을 활용해 별도의 RUN 레이어 생성 방지
COPY ./conf/www.conf /etc/php83/php-fpm.d/www.conf
COPY --chmod=755 ./tools/setup.sh /usr/local/bin/setup.sh

# 4. Infrastructure 설정
EXPOSE 9000

# 5. 실행 프로세스 정의
ENTRYPOINT ["/usr/local/bin/setup.sh"]