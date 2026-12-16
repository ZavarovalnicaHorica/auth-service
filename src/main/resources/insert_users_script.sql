-- Run against: auth_staging (AFTER auth-service has started once so Flyway created "users")
CREATE EXTENSION IF NOT EXISTS pgcrypto;

INSERT INTO users (id, email, password_hash, role, created_at)
VALUES
    -- 2 ADMINS
    ('10000000-0000-0000-0000-000000000001'::uuid, 'admin1@test.com',    crypt('AdminPass123!',    gen_salt('bf', 10)), 'ADMIN',    NOW()),
    ('10000000-0000-0000-0000-000000000002'::uuid, 'admin2@test.com',    crypt('AdminPass123!',    gen_salt('bf', 10)), 'ADMIN',    NOW()),

    -- 2 AGENTS
    ('20000000-0000-0000-0000-000000000001'::uuid, 'agent1@test.com',    crypt('AgentPass123!',    gen_salt('bf', 10)), 'AGENT',    NOW()),
    ('20000000-0000-0000-0000-000000000002'::uuid, 'agent2@test.com',    crypt('AgentPass123!',    gen_salt('bf', 10)), 'AGENT',    NOW()),

    -- 2 REVIEWERS
    ('30000000-0000-0000-0000-000000000001'::uuid, 'reviewer1@test.com', crypt('ReviewerPass123!', gen_salt('bf', 10)), 'REVIEWER', NOW()),
    ('30000000-0000-0000-0000-000000000002'::uuid, 'reviewer2@test.com', crypt('ReviewerPass123!', gen_salt('bf', 10)), 'REVIEWER', NOW()),

    -- 2 CLIENTS
    ('40000000-0000-0000-0000-000000000001'::uuid, 'client1@test.com',   crypt('ClientPass123!',   gen_salt('bf', 10)), 'CLIENT',   NOW()),
    ('40000000-0000-0000-0000-000000000002'::uuid, 'client2@test.com',   crypt('ClientPass123!',   gen_salt('bf', 10)), 'CLIENT',   NOW())
ON CONFLICT (email) DO NOTHING;

-- Verify inserted users
SELECT id, email, role, created_at FROM users ORDER BY role, email;