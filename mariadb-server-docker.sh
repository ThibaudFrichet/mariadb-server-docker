mkdir -p ./data

docker pull mariadb:10.10

docker stop mariadb
docker rm mariadb

docker network rm mariadb
docker network create --driver=bridge mariadb

docker run --detach --restart always \
--name mariadb \
--env MARIADB_RANDOM_ROOT_PASSWORD=true \
-v $(pwd)/data:/var/lib/mysql \
-p 3307:3307 \
--network=mariadb \
mariadb:10.11.5 --port 3307 # 10.11 LTS

sleep 10

docker logs mariadb_server 2>&1 | grep "GENERATED ROOT PASSWORD"