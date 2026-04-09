-- Backfill last_sign_in_at for existing users from audit log
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema = 'auth'
    AND table_name = 'users'
    AND column_name = 'last_sign_in_at'
  ) THEN
    UPDATE auth.users u
    SET last_sign_in_at = sub.last_sign_in
    FROM (
      SELECT DISTINCT ON (al.actor_id)
        al.actor_id AS user_id,
        al.created_at AS last_sign_in
      FROM auth.audit_log_entries al
      WHERE al.payload->>'action' IN ('login','token_refreshed')
      ORDER BY al.actor_id, al.created_at DESC
    ) sub
    WHERE u.id = sub.user_id
    AND u.last_sign_in_at IS NULL;
  END IF;
END $$;
