#!/bin/sh

# 1. 환경 변수 치환
# /etc/nginx/templates/ 에 있는 템플릿을 읽어 실제 설정 경로인 /etc/nginx/http.d/로 출력
# Alpine Nginx는 기본적으로 /etc/nginx/http.d/*.conf 파일을 읽습니다.
envsubst '$DOMAIN_NAME $WP_DATA_PATH' \
    < /etc/nginx/templates/default.conf.template \
    > /etc/nginx/http.d/default.conf

# 2. Nginx 실행
# -g "daemon off;" 옵션을 주어 포그라운드에서 실행 (컨테이너 유지 필수 조건)
echo "Starting Nginx on Alpine 3.22..."
exec nginx -g "daemon off;"