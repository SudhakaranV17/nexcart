# NexCart tenant-service

Independent backend microservice.

## Requirements
- Java 21
- Maven Wrapper

## Run locally

From the backend directory:

```bash
./mvnw -pl services/tenant-service -am spring-boot:run
```

## Test

```bash
./mvnw -pl services/tenant-service -am verify
```

## Docker

Build from the backend directory:

```bash
docker build -f services/tenant-service/Dockerfile -t nexcart/tenant-serviceocal .
```

Run:

```bash
docker run --rm -p 8082:8082 nexcart/tenant-serviceocal
```

## Health

http://localhost:8082/actuator/health
