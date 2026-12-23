-- ================================================================
-- SEED — Comptes de test DosTracker
-- ================================================================
-- Exécuter dans Supabase Dashboard → SQL Editor
-- ================================================================


-- ================================================================
-- ÉTAPE 1 : Créer les services
-- ================================================================

INSERT INTO services (id, nom, libelle) VALUES
  (1, 'COURRIER',     'Service Courrier'),
  (2, 'SPFEI_ADMIN',  'Service SPFEI — Administration'),
  (3, 'SPFEI_TITRE',  'Service SPFEI — Titre Foncier'),
  (4, 'SCVAA',        'Service SCVAA'),
  (5, 'CONSERVATION', 'Service Conservation')
ON CONFLICT (id) DO NOTHING;


-- ================================================================
-- ÉTAPE 2 : Créer les comptes utilisateurs de test
-- ================================================================
--  ADMIN         admin@dostracker.ci        Admin2024!
--  COURRIER      courrier@dostracker.ci     Courrier2024!
--  SPFEI ADMIN   spfei.admin@dostracker.ci  Spfei2024!
--  SPFEI TITRE   spfei.titre@dostracker.ci  Spfei2024!
--  SCVAA         scvaa@dostracker.ci        Scvaa2024!
--  CONSERVATION  conservation@dostracker.ci Conservation2024!
--  RESPONSABLE   responsable@dostracker.ci  Responsable2024!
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
    'Administrateur Système',
    'admin',
    'admin@dostracker.ci',
    '$2b$12$naDtIKAdBpijqUhNLeu/Z.w75t9JwL50ezAjDUwvWwmKgJzEKf1NS',
    1, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Agent Courrier Test',
    'courrier',
    'courrier@dostracker.ci',
    '$2b$12$bwD0RusmhTLMixYxycJfBenwvv0GNMsN1aGrGYCXzOy8BkfZ3mYQS',
    1, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Agent SPFEI Admin Test',
    'spfei_admin',
    'spfei.admin@dostracker.ci',
    '$2b$12$PfTpvDcZHYI5I7ZRIrlVGu6ru1MfP5b6xLej5FyKq0xoNqXV4PCC.',
    2, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Agent SPFEI Titre Test',
    'spfei_titre',
    'spfei.titre@dostracker.ci',
    '$2b$12$PfTpvDcZHYI5I7ZRIrlVGu6ru1MfP5b6xLej5FyKq0xoNqXV4PCC.',
    2, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Agent SCVAA Test',
    'scvaa',
    'scvaa@dostracker.ci',
    '$2b$12$EYQmLrWZjnoMkELjFcLpvOWjsTuClpRV4bVaW/9yE9wzXcINLo1IO',
    3, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Agent Conservation Test',
    'conservation',
    'conservation@dostracker.ci',
    '$2b$12$Sik6YtHJFhg0WUiJZCM5aeUwdflOnfjp8RkiR7XS/HTVtCy50HtXe',
    5, TRUE, NOW(), NOW()
),
(
    uuid_generate_v4(),
    'Responsable Service Test',
    'responsable',
    'responsable@dostracker.ci',
    '$2b$12$eh/QeHZMEL7yUZu/1QrcnOWpLnXBBngHN6lIZWBJu4FsW40Qx5BWG',
    1, TRUE, NOW(), NOW()
)
ON CONFLICT (username) DO NOTHING;


-- ================================================================
-- ÉTAPE 3 : Activer le tag responsable (accès tableau de bord)
-- ================================================================
-- Uniquement si la colonne service_tag existe dans votre table users
-- Sinon, ignorez cette ligne
-- ================================================================

UPDATE users SET service_tag = 'Bob' WHERE email = 'responsable@dostracker.ci';


-- ================================================================
-- ÉTAPE 4 : Vérification
-- ================================================================

SELECT
    u.nom_complet,
    u.username,
    u.email,
    u.is_active,
    s.libelle AS service
FROM users u
JOIN services s ON s.id = u.service_id
ORDER BY u.service_id;
