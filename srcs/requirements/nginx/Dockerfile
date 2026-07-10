# 1. Base Image: 최신 이전 안정 버전인 Alpine 3.22 사용 
FROM alpine:3.22

# 2. 패키지 설치 및 환경 설정 (단일 레이어 통합)
# - nginx: 웹 서버
# - gettext: 환경 변수 치환(envsubst)을 위한 패키지
RUN apk add --no-cache \
    nginx \
    gettext && \
    mkdir -p /etc/nginx/templates && \
    rm -f /etc/nginx/http.d/default.conf

# 3. 설정 파일 및 실행 스크립트 복사
# - 인증서는 Secrets로 관리하므로 COPY하지 않음
COPY ./conf/nginx.conf /etc/nginx/nginx.conf
COPY ./conf/default.conf /etc/nginx/templates/default.conf.template
COPY --chmod=755 ./tools/setup.sh /usr/local/bin/setup.sh

# 4. Infrastructure 설정
EXPOSE 443

# 5. 실행 프로세스 정의
ENTRYPOINT ["/usr/local/bin/setup.sh"]