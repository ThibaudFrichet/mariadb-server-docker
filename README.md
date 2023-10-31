# MariaDB Server Docker


### First run
- Run `./mariadb-server-docker.sh`
- MariaDB is listening on port 3307 on localhost and in mariadb network
- **Data persists in ./data**
- The generated root password will be printed to stdout
- Attach to container and run `mysql_secure_installation` to set a new password for root
```shell
docker exec -ti mariadb_server mysql_secure_installation
```
- Connect to mysql and create new users
```shell
mysql -u root -p -P 3307 -h 127.0.0.1
```
```sql
CREATE USER 'newuser'@'%' IDENTIFIED BY 'user_password';
```

### Restart
- Just `./mariadb-server-docker.sh`
- User accounts and database will **not** be affected