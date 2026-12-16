CREATE EXTENSION IF NOT EXISTS pgcrypto;

INSERT INTO users (id, email, password_hash, role, created_at)
VALUES
    
    -- 2 AGENTS
    ('20000000-0000-0000-0000-000000000003'::uuid, 'agent3@test.com',    crypt('AgentPass123!',    gen_salt('bf', 10)), 'AGENT',    NOW()),
    ('20000000-0000-0000-0000-000000000004'::uuid, 'agent4@test.com',    crypt('AgentPass123!',    gen_salt('bf', 10)), 'AGENT',    NOW()),

    -- 2 REVIEWERS
    ('30000000-0000-0000-0000-000000000003'::uuid, 'reviewer3@test.com', crypt('ReviewerPass123!', gen_salt('bf', 10)), 'REVIEWER', NOW()),
    ('30000000-0000-0000-0000-000000000004'::uuid, 'reviewer4@test.com', crypt('ReviewerPass123!', gen_salt('bf', 10)), 'REVIEWER', NOW())

    
ON CONFLICT (email) DO NOTHING;

-- Verify inserted users
SELECT id, email, role, created_at FROM users ORDER BY role, email;