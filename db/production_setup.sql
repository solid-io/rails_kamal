-- Production PostgreSQL initialization script
-- This runs automatically when the PostgreSQL container starts for the first time

-- Create the database if it doesn't exist
SELECT 'CREATE DATABASE rails_kamal_production'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'rails_kamal_production')\gexec

-- Grant all privileges to the rails_admin user
GRANT ALL PRIVILEGES ON DATABASE rails_kamal_production TO rails_admin;

-- Connect to the database and set up extensions
\c rails_kamal_production

-- Enable commonly used PostgreSQL extensions
CREATE EXTENSION IF NOT EXISTS "pg_stat_statements";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Grant schema privileges
GRANT ALL ON SCHEMA public TO rails_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO rails_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO rails_admin;

-- Set default privileges for future objects
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO rails_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO rails_admin;
