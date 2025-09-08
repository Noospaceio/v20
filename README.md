Noospace V2 - merged and prepared
Files to run:
- components/Noospace.js
- pages/index.js
- pages/api/harvest.js
- sql/noospace_v2.sql

Instructions:
1) Copy .env.example to .env.local and fill values (NEXT_PUBLIC_SUPABASE_URL, NEXT_PUBLIC_SUPABASE_ANON_KEY, SUPABASE_SERVICE_ROLE_KEY, SUPABASE_URL)
2) Run `npm install` then `npm run dev` locally.
3) Run SQL in Supabase SQL editor (sql/noospace_v2.sql).
4) Deploy to Vercel. Add env vars in Vercel dashboard (use service role key only on server/runtime).
