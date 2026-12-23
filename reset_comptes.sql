-- ================================================================
-- SUPPRESSION DE TOUS LES COMPTES — DosTracker      (IRRÉVERSIBLE)
-- Supabase Dashboard -> SQL Editor
-- ================================================================
-- Ordre : 1) ce script   2) seed_acces_services.sql
-- Sans l'étape 2, plus personne ne peut se connecter.
--
-- Effets :
--   * users : toutes les lignes supprimées
--   * dossiers, workflow_history, sms_log : conservés (colonnes agent / user -> NULL)
--   * commentaires, pieces_jointes, demandes_droits, corrections_dossier,
--     demandes_signature_apfr : lignes supprimées (clé étrangère RESTRICT,
--     elles bloqueraient la suppression des users). Les fichiers du bucket
--     Storage "pieces-jointes" ne sont PAS supprimés par ce script.
-- ================================================================

DO $$
DECLARE
  t text;
BEGIN
  FOREACH t IN ARRAY ARRAY[
    'commentaires', 'pieces_jointes', 'demandes_droits',
    'corrections_dossier', 'demandes_signature_apfr'
  ] LOOP
    IF to_regclass('public.' || t) IS NOT NULL THEN
      EXECUTE format('DELETE FROM public.%I', t);
      RAISE NOTICE 'vidée : %', t;
    END IF;
  END LOOP;

  DELETE FROM users;
END $$;

-- Vérification : doit renvoyer 0
SELECT count(*) AS comptes_restants FROM users;
