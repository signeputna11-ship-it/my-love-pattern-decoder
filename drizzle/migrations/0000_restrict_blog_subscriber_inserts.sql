DROP POLICY IF EXISTS "blog_subscribers_public_insert" ON public.blog_subscribers;
REVOKE INSERT ON TABLE public.blog_subscribers FROM PUBLIC, anon, authenticated;
GRANT INSERT ON TABLE public.blog_subscribers TO service_role;
