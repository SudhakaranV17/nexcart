# NexCart Catalog Service

NexCart independent microservice.

## Requirements

- Java 21
- Maven Wrapper from the backend root

## Run locally

From the backend directory:

```bash
./mvnw -pl services/catalog-service -am spring-boot:run
```

## Test

```bash
./mvnw -pl services/catalog-service -am verify
```

## Health

http://localhost:8083/actuator/health
