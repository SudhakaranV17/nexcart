# NexCart API Gateway

NexCart independent microservice.

## Requirements

- Java 21
- Maven Wrapper from the backend root

## Run locally

From the backend directory:

```bash
./mvnw -pl services/api-gateway -am spring-boot:run
```

## Test

```bash
./mvnw -pl services/api-gateway -am verify
```

## Health

http://localhost:8080/actuator/health
