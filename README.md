# Frontend Career OS · 2027

A six-month learning dashboard for a React Native engineer targeting senior-level roles.

## Study cadence

- **Days 1–30:** one 60-minute session every day.
- **Day 31 onward:** two separate 60-minute sessions on each study day.
- Every session has a concept, hands-on exercise, interview question and concrete deliverable.
- The first 30 days are mapped day-by-day. The remaining roadmap covers React/RN internals, app architecture, automated testing, coverage, performance, system design, DSA, machine coding and interview preparation.

## Run locally

```bash
npm install
cp .env.example .env
npm run dev
```

The dashboard works without Supabase and stores progress in the current browser. To sync progress between devices, configure Supabase as described below.

## Free hosting: Cloudflare Pages

This repository stays **private**. GitHub Pages on GitHub Free requires a public repository, so this project uses Cloudflare Pages Free, which supports private GitHub repositories.

1. Create or sign in to a Cloudflare account on the Free plan.
2. Open **Workers & Pages** → **Create application** → **Pages** → **Import an existing Git repository**.
3. Connect GitHub. In the GitHub authorization screen, grant the Cloudflare Workers & Pages app access to **only** `Winnie16/frontend-career-2027`.
4. Select this repository and configure:
   - Production branch: `main`
   - Framework preset: `Vite`
   - Build command: `npm run build`
   - Build output directory: `dist`
5. Select **Save and Deploy**.

Cloudflare will provide a public `*.pages.dev` URL. New pushes to `main` will deploy automatically. Pull requests and other branches can receive preview deployments. No paid GitHub plan, public repository, custom domain, or Cloudflare API token is required.

The GitHub Actions workflow in this repository only validates the TypeScript/Vite build. Cloudflare Pages handles hosting and deployment through its Git integration.

## Supabase setup for cross-device progress

The app can run without Supabase, but local browser storage does **not** sync between devices. For email sign-in and cross-device sync:

1. Reuse your existing Supabase project on its Free plan (or create one if you have an available free project slot).
2. In Supabase **SQL Editor**, run `supabase/migrations/202701010001_frontend_career_progress.sql`.
3. In the Cloudflare Pages project, open **Settings** → **Variables and Secrets** and add these under the **Production** environment (and Preview too, if you want preview deployments to use the backend):
   - `VITE_SUPABASE_URL` = your Supabase Project URL
   - `VITE_SUPABASE_ANON_KEY` = your Supabase publishable key (or legacy anon key)
4. Trigger a new deployment so Vite can include those build-time variables.
5. In Supabase **Authentication** → **URL Configuration**, set the Cloudflare `pages.dev` address as the Site URL and add it to the Redirect URLs.

Never use a Supabase `service_role` or secret key in this browser app.

The progress table has Row Level Security. Signed-in users can read and write only the row whose `user_id` matches their authenticated Supabase user ID.

## Free-tier notes

- Cloudflare Pages Free currently includes up to 500 builds per month.
- Supabase Free currently includes 500 MB database size, 50,000 monthly active users and 5 GB egress. Free projects with low activity over a 7-day period can be paused; their data is retained and the project can be restored.
- If Supabase is not configured or becomes temporarily unavailable, the dashboard's local-browser progress mode remains available. Local progress is not automatically shared across devices.

## Progress and privacy

- Local mode stores progress in this browser's local storage.
- Sign-in enables cloud sync once Supabase is configured.
- Export progress downloads a JSON backup.
- Progress is private per authenticated account through database RLS.

## Notes

The roadmap is deliberately split into small tasks. For the two-hour phase, Session 1 introduces or deepens the concept; Session 2 applies it in React Native, checks edge cases and practises explaining trade-offs.
