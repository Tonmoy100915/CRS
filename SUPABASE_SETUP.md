# Supabase integration

1. Run `DATABASE_MIGRATION.sql` in Supabase SQL Editor.
2. Run `DATABASE_RLS_POLICIES.sql` once to enable public viewing and admin-only CRUD permissions.
3. Ensure the `cr-photos` Storage bucket and RLS policies from the previous setup exist.
4. Open `admin.html` and sign in with the email/password user that is listed in `public.admin_users`.
5. If the CR table is empty, the admin page can import the bundled original dataset using the **Reset Demo Data / Import** button.

The browser uses only the public publishable key. Never place a service-role or secret key in these files.
