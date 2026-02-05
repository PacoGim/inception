# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: pgimeno <pgimeno@student.42.fr>            +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/03/06 10:35:49 by pgimeno           #+#    #+#              #
#    Updated: 2025/10/31 12:08:15 by pgimeno          ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

DOCKER_COMPOSE_FILE = srcs/docker-compose.yml

CYN = \033[34m
GRN = \033[32m
YEL = \033[33m
RED = \033[31m
RST = \033[0m

# docker exec -it c_mariadb sh
# openssl s_client -connect localhost:443 -tls1_2

start: mkfolders up ping

up:
	docker compose -f $(DOCKER_COMPOSE_FILE) build
	docker compose -f $(DOCKER_COMPOSE_FILE) up -d

mkfolders:
	mkdir -p ${HOME}/data/redis
	mkdir -p ${HOME}/data/wordpress
	mkdir -p ${HOME}/data/mariadb
	mkdir -p ${HOME}/data/portainer



down:
	docker compose -f $(DOCKER_COMPOSE_FILE) down

fclean:
	docker ps -q | xargs -r docker stop
	docker system prune -fa
	
nuke:
	docker ps -q | xargs -r docker stop
	docker system prune -fa --volumes

42:
	-docker stop $$(docker ps -qa)  2>/dev/null
	-docker rm $$(docker ps -qa) 2>/dev/null
	-docker rmi -f $$(docker images -qa) 2>/dev/null
	-docker volume rm $$(docker volume ls -q) 2>/dev/null
	-docker network rm $$(docker network ls -q) 2>/dev/null

ping:
	@printf "$(CYN)Pinging port 443 (Nginx)$(RST) "
	@printf "$(GRN)"
	@nc -vz localhost 443 || true
	@printf "$(RST)"

	@printf "$(CYN)Pinging port 9000 (Portainer)$(RST) "
	@printf "$(GRN)"
	@nc -vz localhost 9000 || true
	@printf "$(RST)"
	
	@printf "$(CYN)Pinging port 3363 (Adminer)$(RST) "
	@printf "$(GRN)"
	@nc -vz localhost 3363 || true
	@printf "$(RST)"

	@printf "$(CYN)Pinging port 3000 (NodeJS)$(RST) "
	@printf "$(GRN)"
	@nc -vz localhost 3000 || true
	@printf "$(RST)"

	@printf "$(CYN)Pinging port 2121 (FTP)$(RST) "
	@printf "$(GRN)"
	@nc -vz localhost 2121 || true
	@printf "$(RST)"

re: down fclean up start
	
start-docker:
	@if ! docker info > /dev/null 2>&1; then \
		echo "Docker is not running. Starting Docker..."; \
		sudo systemctl start docker; \
	else \
		echo "Docker is already running."; \
	fi
