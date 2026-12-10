mkdir -p ./data

docker stop -t 60 mariadb
docker rm mariadb

docker network rm mariadb
docker network create --driver=bridge mariadb

docker run --detach --restart always \
--name mariadb \
--env MARIADB_RANDOM_ROOT_PASSWORD=true \
-v $(pwd)/data:/var/lib/mysql \
-p 127.0.0.1:3307:3307 \
--network=mariadb \
mariadb:10.11.5 \
--port=3307 \
--max-connections=1000 \
--innodb-buffer-pool-size=2G \
--slow-query-log=1 \
--long-query-time=0.5 \
--log-output=TABLE

sleep 30

docker logs mariadb 2>&1 | grep "GENERATED ROOT PASSWORD"