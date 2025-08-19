# Database 

```bash
atlas schema inspect -u "postgres://user:pass@host:port/db?search_path=public&sslmode=disable" --format "{{ sql . }}" -w
```


## Migrations

```bash
cd postgres
docker build -t my-image .
```