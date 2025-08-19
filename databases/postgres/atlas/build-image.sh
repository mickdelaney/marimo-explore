atlas migrate hash
docker build -t dag-pg-migrations .
docker run --rm dag-pg-migrations migrate validate