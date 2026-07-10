# 1. 변수 설정
NAME          = inception
DOMAIN        = $(USER).42.fr
DATA_PATH     = /home/$(USER)/data
COMPOSE_FILE  = ./srcs/docker-compose.yml

# 2. 색상 및 메시지 설정
GREEN         = \033[0;32m
RESET         = \033[0m

# 3. 기본 실행 (권한 설정 추가)
all:  setup secrets
	@echo "$(GREEN)Building and starting $(NAME)...$(RESET)"
	docker compose -f $(COMPOSE_FILE) up -d --build

# 4. 개별 실행 타겟 (권한 설정 추가)
up: setup
	@echo "$(GREEN)Starting containers...$(RESET)"
	docker compose -f $(COMPOSE_FILE) up -d

setup:
	@echo "$(GREEN)Creating data directories...$(RESET)"
	@mkdir -p $(DATA_PATH)/mariadb
	@mkdir -p $(DATA_PATH)/wordpress

secrets:
	@mkdir -p secrets
	@if [ ! -f ./secrets/nginx_cert.txt ]; then \
		echo "$(GREEN)Generating SSL certificates for $(DOMAIN)...$(RESET)"; \
		openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
		-keyout ./secrets/nginx_key.txt \
		-out ./secrets/nginx_cert.txt \
		-subj "/C=KR/ST=Gyeongsan/L=Gyeongsan/O=42Gyeongsan/OU=Member/CN=$(DOMAIN)"; \
	fi

# 6. 정지 및 정리 타겟
down:
	@echo "$(GREEN)Stopping containers...$(RESET)"
	docker compose -f $(COMPOSE_FILE) down

clean:
	@echo "$(GREEN)Cleaning containers and networks...$(RESET)"
	docker compose -f $(COMPOSE_FILE) down --rmi all

# fclean: 이미지, 볼륨, 로컬 데이터 삭제 및 권한 복구 추가
fclean: down
	@echo "$(GREEN)Deep cleaning everything and restoring system settings...$(RESET)"
	docker compose -f $(COMPOSE_FILE) down --volumes --rmi all
	sudo rm -rf $(DATA_PATH)

re: fclean all

.PHONY: all up  setup secrets down clean fclean re 