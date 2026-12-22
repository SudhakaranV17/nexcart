-- Load passwords from the PostgreSQL container environment.
\getenv identity_runtime_password IDENTITY_RUNTIME_DB_PASSWORD
\getenv identity_migration_password IDENTITY_MIGRATION_DB_PASSWORD

\getenv tenant_runtime_password TENANT_RUNTIME_DB_PASSWORD
\getenv tenant_migration_password TENANT_MIGRATION_DB_PASSWORD

\getenv catalog_runtime_password CATALOG_RUNTIME_DB_PASSWORD
\getenv catalog_migration_password CATALOG_MIGRATION_DB_PASSWORD


-- Create Identity roles.
CREATE ROLE nexcart_identity_runtime
    LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION
    PASSWORD :'identity_runtime_password';

CREATE ROLE nexcart_identity_migrator
    LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION
    PASSWORD :'identity_migration_password';


-- Create Tenant roles.
CREATE ROLE nexcart_tenant_runtime
    LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION
    PASSWORD :'tenant_runtime_password';

CREATE ROLE nexcart_tenant_migrator
    LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION
    PASSWORD :'tenant_migration_password';


-- Create Catalog roles.
CREATE ROLE nexcart_catalog_runtime
    LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION
    PASSWORD :'catalog_runtime_password';

CREATE ROLE nexcart_catalog_migrator
    LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION
    PASSWORD :'catalog_migration_password';


-- Create separate service databases.
CREATE DATABASE nexcart_identity OWNER nexcart_identity_migrator;
CREATE DATABASE nexcart_tenant OWNER nexcart_tenant_migrator;
CREATE DATABASE nexcart_catalog OWNER nexcart_catalog_migrator;


-- Restrict database-level access.
REVOKE ALL PRIVILEGES ON DATABASE nexcart_identity FROM PUBLIC;
REVOKE ALL PRIVILEGES ON DATABASE nexcart_tenant FROM PUBLIC;
REVOKE ALL PRIVILEGES ON DATABASE nexcart_catalog FROM PUBLIC;

GRANT CONNECT ON DATABASE nexcart_identity TO nexcart_identity_runtime;
GRANT CONNECT ON DATABASE nexcart_tenant TO nexcart_tenant_runtime;
GRANT CONNECT ON DATABASE nexcart_catalog TO nexcart_catalog_runtime;


-- Configure Identity database.
\connect nexcart_identity

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO nexcart_identity_runtime;

ALTER DEFAULT PRIVILEGES FOR ROLE nexcart_identity_migrator
    IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES
    TO nexcart_identity_runtime;

ALTER DEFAULT PRIVILEGES FOR ROLE nexcart_identity_migrator
    IN SCHEMA public
    GRANT USAGE, SELECT, UPDATE ON SEQUENCES
    TO nexcart_identity_runtime;


-- Configure Tenant database.
\connect nexcart_tenant

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO nexcart_tenant_runtime;

ALTER DEFAULT PRIVILEGES FOR ROLE nexcart_tenant_migrator
    IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES
    TO nexcart_tenant_runtime;

ALTER DEFAULT PRIVILEGES FOR ROLE nexcart_tenant_migrator
    IN SCHEMA public
    GRANT USAGE, SELECT, UPDATE ON SEQUENCES
    TO nexcart_tenant_runtime;


-- Configure Catalog database.
\connect nexcart_catalog

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO nexcart_catalog_runtime;

ALTER DEFAULT PRIVILEGES FOR ROLE nexcart_catalog_migrator
    IN SCHEMA public
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES
    TO nexcart_catalog_runtime;

ALTER DEFAULT PRIVILEGES FOR ROLE nexcart_catalog_migrator
    IN SCHEMA public
    GRANT USAGE, SELECT, UPDATE ON SEQUENCES
    TO nexcart_catalog_runtime;
