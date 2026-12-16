-- Run against: auth_staging
CREATE EXTENSION IF NOT EXISTS pgcrypto;

INSERT INTO users (id, email, password_hash, role, created_at)
VALUES
    ('40000000-0000-0000-0000-000000000003'::uuid, 'client3@test.com',  crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000004'::uuid, 'client4@test.com',  crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000005'::uuid, 'client5@test.com',  crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000006'::uuid, 'client6@test.com',  crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000007'::uuid, 'client7@test.com',  crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000008'::uuid, 'client8@test.com',  crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000009'::uuid, 'client9@test.com',  crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000010'::uuid, 'client10@test.com', crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000011'::uuid, 'client11@test.com', crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW()),
    ('40000000-0000-0000-0000-000000000012'::uuid, 'client12@test.com', crypt('ClientPass123!', gen_salt('bf', 10)), 'CLIENT', NOW())
ON CONFLICT (email) DO NOTHING;

-- Verify all clients
SELECT id, email, role, created_at
FROM users
WHERE role = 'CLIENT'
ORDER BY email;