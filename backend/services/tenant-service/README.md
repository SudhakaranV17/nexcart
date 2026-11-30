# NexCart Tenant Service

NexCart independent microservice.

## Requirements

- Java 21
- Maven Wrapper from the backend root

## Run locally

From the backend directory:

```bash
./mvnw -pl services/tenant-service -am spring-boot:run
```

## Test

```bash
./mvnw -pl services/tenant-service -am verify
```

## Health

http://localhost:8082/actuator/health
