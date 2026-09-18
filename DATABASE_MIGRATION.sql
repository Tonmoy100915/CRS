-- Run this once in Supabase SQL Editor if section/shift columns do not exist yet.
ALTER TABLE public.crs ADD COLUMN IF NOT EXISTS section TEXT DEFAULT 'A';
ALTER TABLE public.crs ADD COLUMN IF NOT EXISTS shift TEXT DEFAULT 'Day';
