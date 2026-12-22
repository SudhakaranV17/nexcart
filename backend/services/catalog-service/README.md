# NexCart catalog-service

Independent backend microservice.

## Requirements
- Java 21
- Maven Wrapper

## Run locally

From the backend directory:

```bash
./mvnw -pl services/catalog-service -am spring-boot:run
```

## Test

```bash
./mvnw -pl services/catalog-service -am verify
```

## Docker

Build from the backend directory:

```bash
docker build -f services/catalog-service/Dockerfile -t nexcart/catalog-serviceocal .
```

Run:

```bash
docker run --rm -p 8083:8083 nexcart/catalog-serviceocal
```

## Health

http://localhost:8083/actuator/health
