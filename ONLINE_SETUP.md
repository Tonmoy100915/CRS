# CR Portal: Admin + Student

- `student.html`: student-facing view-only page. Students should be given this URL only.
- `admin.html`: admin login and CRUD console.

## Current status
The admin console uses browser LocalStorage as a safe prototype. It is **not yet a shared online database**.

## To make it truly online
Create a Supabase project and a `cr_records` table with columns: `uid`, `name`, `batch`, `id`, `phone`, `email`, `photo`. Then connect Supabase Auth and Row Level Security so only the admin role can INSERT/UPDATE/DELETE, while students have SELECT-only access. Never expose a database service-role key in frontend code.

## Demo login
Username: `admin`  
Password: `ChangeMe123!`  
Change this before deployment.
