# Database 

```bash
atlas migrate hash

```

```bash
atlas migrate hash

docker build -t dag-pg-migrations .
docker run --rm dag-pg-migrations migrate validate


docker run dag-pg-migrations migrate apply --url postgres://dag:dag@localhost:7432/postgres?sslmode=disable
docker run --rm dag-pg-migrations 'migrate apply --url "postgres://dag:dag@localhost:7432/postgres?sslmode=disable"'


docker run --rm -it dag-pg-migrations /bin/bash
docker run dag-pg-migrations help
 
```