# NexCart api-gateway

Independent backend microservice.

## Requirements
- Java 21
- Maven Wrapper

## Run locally

From the backend directory:

```bash
./mvnw -pl services/api-gateway -am spring-boot:run
```

## Test

```bash
./mvnw -pl services/api-gateway -am verify
```

## Docker

Build from the backend directory:

```bash
docker build -f services/api-gateway/Dockerfile -t nexcart/api-gatewayocal .
```

Run:

```bash
docker run --rm -p 8080:8080 nexcart/api-gatewayocal
```

## Health

http://localhost:8080/actuator/health
