-- Run this after DATABASE_MIGRATION.sql in Supabase SQL Editor.
-- These policies allow public viewing, while only verified admins can modify CR data.

ALTER TABLE public.crs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.admin_users ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='public' AND tablename='admin_users' AND policyname='Admins can read their own admin record') THEN
    CREATE POLICY "Admins can read their own admin record"
      ON public.admin_users FOR SELECT TO authenticated
      USING (user_id = auth.uid());
  END IF;

  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='public' AND tablename='crs' AND policyname='Anyone can view CRs') THEN
    CREATE POLICY "Anyone can view CRs"
      ON public.crs FOR SELECT TO anon, authenticated
      USING (true);
  END IF;

  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='public' AND tablename='crs' AND policyname='Admins can insert CRs') THEN
    CREATE POLICY "Admins can insert CRs"
      ON public.crs FOR INSERT TO authenticated
      WITH CHECK (EXISTS (SELECT 1 FROM public.admin_users WHERE user_id = auth.uid()));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='public' AND tablename='crs' AND policyname='Admins can update CRs') THEN
    CREATE POLICY "Admins can update CRs"
      ON public.crs FOR UPDATE TO authenticated
      USING (EXISTS (SELECT 1 FROM public.admin_users WHERE user_id = auth.uid()))
      WITH CHECK (EXISTS (SELECT 1 FROM public.admin_users WHERE user_id = auth.uid()));
  END IF;

  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='public' AND tablename='crs' AND policyname='Admins can delete CRs') THEN
    CREATE POLICY "Admins can delete CRs"
      ON public.crs FOR DELETE TO authenticated
      USING (EXISTS (SELECT 1 FROM public.admin_users WHERE user_id = auth.uid()));
  END IF;
END $$;

-- Storage policies for the public cr-photos bucket.
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='storage' AND tablename='objects' AND policyname='Public can view CR photos') THEN
    CREATE POLICY "Public can view CR photos"
      ON storage.objects FOR SELECT TO anon, authenticated
      USING (bucket_id = 'cr-photos');
  END IF;

  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname='storage' AND tablename='objects' AND policyname='Admins can upload CR photos') THEN
    CREATE POLICY "Admins can upload CR photos"
      ON storage.objects FOR INSERT TO authenticated
      WITH CHECK (bucket_id = 'cr-photos' AND EXISTS (SELECT 1 FROM public.admin_users WHERE user_id = auth.uid()));
  END IF;
END $$;
