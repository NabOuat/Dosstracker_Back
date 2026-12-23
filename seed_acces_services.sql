-- ================================================================
-- Accès de test par service — DosTracker
-- Supabase Dashboard -> SQL Editor
-- Mot de passe de TOUS les comptes : test1234
-- !! À SUPPRIMER avant la mise en production !!
-- ================================================================
-- Services (ids utilisés par le backend) :
--   1 = Courrier | 2 = SPFEI (admin + titre) | 3 = SCVAA | 4 = Admin
--   5 = Conservation (géré côté front uniquement)
-- ================================================================

INSERT INTO services (id, nom, libelle) VALUES
  (1, 'SERVICE_COURRIER', 'Service Courrier'),
  (2, 'SERVICE_SPFEI',    'Service SPFEI'),
  (3, 'SERVICE_SCVAA',    'Service SCVAA'),
  (4, 'ADMIN',            'Administration'),
  (5, 'SERVICE_CONSERVATION', 'Service Conservation')
ON CONFLICT (id) DO NOTHING;

-- Idempotent : relancer le script réinitialise le mot de passe et réactive le compte
INSERT INTO users (nom_complet, username, email, hashed_password, service_id)
VALUES
  ('Agent Courrier Test', 'test_courrier', 'test_courrier@dostracker.ci', '$2b$12$O4SRZNMOLSRyzOsFxRTAzOkB/H9e11foReyEHMj4N36ef4HYsJ.1q', 1),
  ('Agent SPFEI Test', 'test_spfei', 'test_spfei@dostracker.ci', '$2b$12$O4SRZNMOLSRyzOsFxRTAzOkB/H9e11foReyEHMj4N36ef4HYsJ.1q', 2),
  ('Agent SCVAA Test', 'test_scvaa', 'test_scvaa@dostracker.ci', '$2b$12$O4SRZNMOLSRyzOsFxRTAzOkB/H9e11foReyEHMj4N36ef4HYsJ.1q', 3),
  ('Administrateur Test', 'test_admin', 'test_admin@dostracker.ci', '$2b$12$O4SRZNMOLSRyzOsFxRTAzOkB/H9e11foReyEHMj4N36ef4HYsJ.1q', 4),
  ('Agent Conservation Test', 'test_conservation', 'test_conservation@dostracker.ci', '$2b$12$O4SRZNMOLSRyzOsFxRTAzOkB/H9e11foReyEHMj4N36ef4HYsJ.1q', 5),
  ('Responsable SPFEI Test', 'test_responsable', 'test_responsable@dostracker.ci', '$2b$12$O4SRZNMOLSRyzOsFxRTAzOkB/H9e11foReyEHMj4N36ef4HYsJ.1q', 2)
ON CONFLICT (username) DO UPDATE
  SET hashed_password = EXCLUDED.hashed_password,
      service_id      = EXCLUDED.service_id,
      is_active       = TRUE,
      updated_at      = NOW();

-- Tableau de bord « responsable » : service_tag = 'Bob' (ignoré si la colonne n'existe pas)
DO $$
BEGIN
  UPDATE users SET service_tag = 'Bob' WHERE username = 'test_responsable';
EXCEPTION WHEN undefined_column THEN
  RAISE NOTICE 'colonne service_tag absente : tag responsable ignoré';
END $$;

-- Vérification
SELECT u.username, s.libelle AS service, u.is_active
FROM users u JOIN services s ON s.id = u.service_id
WHERE u.username LIKE 'test\_%'
ORDER BY u.service_id;
