# NexCart identity-service

Independent backend microservice.

## Requirements
- Java 21
- Maven Wrapper

## Run locally

From the backend directory:

```bash
./mvnw -pl services/identity-service -am spring-boot:run
```

## Test

```bash
./mvnw -pl services/identity-service -am verify
```

## Docker

Build from the backend directory:

```bash
docker build -f services/identity-service/Dockerfile -t nexcart/identity-serviceocal .
```

Run:

```bash
docker run --rm -p 8081:8081 nexcart/identity-serviceocal
```

## Health

http://localhost:8081/actuator/health
