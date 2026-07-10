#!/bin/sh

# 1. Secrets 파일에서 비밀번호 읽기
DB_PASSWORD=$(cat /run/secrets/db_password)
DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

# 2. 데이터 디렉토리 권한 설정
# 볼륨이 마운트된 이후이므로 런타임에 소유권을 변경해야 합니다.
chown -R mysql:mysql "$DB_DATA_PATH"

# 3. 데이터베이스 초기화 (데이터가 없는 경우에만 실행)
# $DB_DATA_PATH 내부에 mysql 시스템 테이블이 있는지 확인합니다.
if [ ! -d "$DB_DATA_PATH/mysql" ]; then
    echo "MariaDB: Initializing database at $DB_DATA_PATH..."
    
    # Alpine의 mariadb-install-db 사용
    mariadb-install-db --user=mysql --datadir="$DB_DATA_PATH" --auth-root-authentication-method=normal
    
    # 초기 유저 및 DB 구성 (부트스트랩 모드)
    echo "MariaDB: Configuring users and databases..."
    mariadbd --user=mysql --datadir="$DB_DATA_PATH" --bootstrap << EOF
USE mysql;
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${SQL_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO '${SQL_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');
DELETE FROM mysql.user WHERE User='';
DROP DATABASE IF EXISTS test;
DELETE FROM mysql.db WHERE Db='test' OR Db='test\\_%';
FLUSH PRIVILEGES;
EOF
fi

# 4. MariaDB 서버 실행
# --datadir에 $DB_DATA_PATH를 명시하여 실행합니다.
echo "MariaDB: Starting server with data at $DB_DATA_PATH..."
exec mariadbd --user=mysql --datadir="$DB_DATA_PATH" --bind-address=0.0.0.0 --port=3306 --skip-networking=0