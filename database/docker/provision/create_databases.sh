#!/bin/bash
# This script is executed by docker-entrypoint-initdb.d
# It has access to all environment variables passed to the MySQL container

mysql -u root -p"$MYSQL_ROOT_PASSWORD" <<-EOSQL
    CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
    CREATE DATABASE IF NOT EXISTS \`${OPENEMR_DATABASE}\`;

    GRANT ALL PRIVILEGES ON \`${OPENEMR_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
    FLUSH PRIVILEGES;
EOSQL
