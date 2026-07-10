# 1. Base Image: Penultimate stable version (Alpine 3.22)
FROM alpine:3.22

# 2. MariaDB 패키지 설치 및 환경 준비 (단일 레이어 통합)
# - mariadb: 데이터베이스 서버
# - mariadb-client: 초기 설정을 위한 클라이언트 도구
RUN apk add --no-cache \
    mariadb \
    mariadb-client && \
    mkdir -p /var/run/mysqld /var/lib/mysql && \
    chown -R mysql:mysql /var/run/mysqld /var/lib/mysql

# 3. 실행 스크립트 복사
# - --chmod 옵션을 활용해 별도의 RUN 레이어 생성 방지
COPY --chmod=755 ./tools/setup.sh /usr/local/bin/setup.sh

# 4. Infrastructure 설정
EXPOSE 3306

# 5. 실행 프로세스 정의
ENTRYPOINT ["/usr/local/bin/setup.sh"]