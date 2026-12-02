-- Each assertion raises division-by-zero if the access rule regresses.
SELECT
  1 / (NOT has_table_privilege('anon', 'public.blog_subscribers', 'INSERT'))::integer AS anonymous_inserts_blocked,
  1 / (NOT has_table_privilege('authenticated', 'public.blog_subscribers', 'INSERT'))::integer AS signed_in_inserts_blocked,
  1 / has_table_privilege('service_role', 'public.blog_subscribers', 'INSERT')::integer AS validated_server_inserts_allowed,
  1 / (NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'blog_subscribers'
      AND cmd IN ('INSERT', 'ALL')
  ))::integer AS no_client_insert_policy,
  1 / EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'blog_subscribers'
      AND policyname = 'blog_subscribers_admin_read' AND cmd = 'SELECT'
  )::integer AS admin_read_preserved;