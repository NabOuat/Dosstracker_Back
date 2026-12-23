-- ================================================================
-- SEED — Comptes testeuses DosTracker
-- ================================================================
-- Exécuter dans Supabase Dashboard → SQL Editor
-- ================================================================
--
--  AMANI PAULINE
--    amani.courrier  / Amani2024!  → Service Courrier
--    amani.scvaa     / Amani2024!  → Service SCVAA
--
--  SEKA TRACY
--    tracy.spfei        / Tracy2024!  → Service SPFEI (agent simple)
--    tracy.responsable  / Tracy2024!  → Service SPFEI (+ accès tableau de bord responsable)
-- ================================================================


INSERT INTO users (
    id,
    nom_complet,
    username,
    email,
    hashed_password,
    service_id,
    is_active,
    created_at,
    updated_at
) VALUES
(
    uuid_generate_v4(),
    'Amani Pauline',
    'amani.courrier',
    'amani.courrier@dostracker.ci',
    '$2b$12$gvDQGYerNxkbLTtMFEUydO0M4/LsBvomH7uD4g69W1pUoZswSNrgC',
    1, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Amani Pauline',
    'amani.scvaa',
    'amani.scvaa@dostracker.ci',
    '$2b$12$gvDQGYerNxkbLTtMFEUydO0M4/LsBvomH7uD4g69W1pUoZswSNrgC',
    4, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Seka Tracy',
    'tracy.spfei',
    'tracy.spfei@dostracker.ci',
    '$2b$12$h6e5sSj0zF0K96zzhSQJeeQ9WkvcZxemf02781PjCPswf6GePQcZm',
    2, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Seka Tracy',
    'tracy.responsable',
    'tracy.responsable@dostracker.ci',
    '$2b$12$h6e5sSj0zF0K96zzhSQJeeQ9WkvcZxemf02781PjCPswf6GePQcZm',
    2, TRUE, NOW(), NOW()
)
ON CONFLICT (username) DO NOTHING;


-- Accès tableau de bord responsable pour tracy.responsable uniquement
UPDATE users SET service_tag = 'Bob' WHERE username = 'tracy.responsable';


-- ================================================================
-- Vérification
-- ================================================================

SELECT
    u.nom_complet,
    u.username,
    u.email,
    u.service_tag,
    s.libelle AS service
FROM users u
JOIN services s ON s.id = u.service_id
WHERE u.username IN ('amani.courrier', 'amani.scvaa', 'tracy.spfei', 'tracy.responsable')
ORDER BY u.nom_complet;
