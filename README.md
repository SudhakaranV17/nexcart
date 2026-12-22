# NexCart

NexCart is a multi-seller e-commerce marketplace built using
Next.js and Java Spring Boot microservices.

## Architecture

- Frontend: Next.js App Router, React 19, TypeScript
- Backend: Spring Boot WebFlux
- Backend build: Maven Wrapper
- Frontend build: pnpm workspaces + Turborepo
- Database: PostgreSQL
- Messaging: Kafka (introduced in Phase 9)
- Cache: Redis (introduced in Phase 12)
- Repository: Git monorepo

## Prerequisites

- Git
- Node.js 24.19.0
- pnpm 12.23.0
- Java 21
- Docker Desktop
- Docker Compose

## Repository Structure

- `frontend/apps/web`: Customer storefront
- `frontend/apps/seller`: Seller portal
- `frontend/apps/admin`: Admin portal
- `frontend/shared`: Shared frontend packages and configurations
- `backend/services`: Independent Spring Boot services
- `backend/infrastructure`: Backend infrastructure configuration
- `infra/postgres`: Local PostgreSQL Docker Compose configuration
- `contracts`: API, event and gRPC contracts
- `scripts`: Development automation
- `docs`: Requirements and architecture documentation

## Documentation

- Master BRD: `docs/brd/NexCart_Master_BRD.md`
- Appendix A: `docs/architecture/Appendix_A_Service_Architecture.md`
- Appendix B: `docs/architecture/Appendix_B_Data_Design.md`
- Appendix C: `docs/architecture/Appendix_C_API_and_Event_Contracts.md`
- Appendix D: `docs/architecture/Appendix_D_Phase_Implementation_Plan.md`

## Local Development

### 1. Install frontend dependencies

Run from the repository root:

```bash
corepack enable
pnpm install --frozen-lockfile
