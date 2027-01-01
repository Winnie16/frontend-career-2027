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

## Free hosting: GitHub Pages

This repository is public, so GitHub Pages is available on the GitHub Free plan. The published site is also public.

1. Open the repository **Settings** → **Pages**.
2. Under **Build and deployment**, set **Source** to **GitHub Actions**.
3. Save. The workflow in `.github/workflows/deploy.yml` builds the Vite app and deploys the `dist` folder on every push to `main`.
4. Once the first deployment succeeds, open the Pages section and choose **Visit site**.

The expected site URL is:

https://winnie16.github.io/frontend-career-2027/

The Vite base path is already set to `/frontend-career-2027/`, so project assets resolve correctly at that URL. Pull requests run a build check but do not publish the site.

**Privacy reminder:** because the GitHub repository is public, its source code, commit history and README are visible to everyone. Do not commit passwords, API secrets, service-role keys or personal information. The Supabase browser publishable/anon key is designed to be public, but database access must remain protected with Row Level Security (RLS).

## Supabase setup for cross-device progress

The app can run without Supabase, but local browser storage does **not** sync between devices. For email sign-in and cross-device sync:

1. Reuse your existing Supabase project on the Free plan (or create one if you have an available free project slot).
2. In Supabase **SQL Editor**, run `supabase/migrations/202701010001_frontend_career_progress.sql`.
3. In GitHub, open **Settings** → **Secrets and variables** → **Actions** → **New repository secret** and add:
   - `VITE_SUPABASE_URL` = your Supabase Project URL
   - `VITE_SUPABASE_ANON_KEY` = your Supabase publishable key (or legacy anon key)
4. Trigger a new deployment after adding the secrets. They are read during the Vite build.
5. In Supabase **Authentication** → **URL Configuration**, set the Site URL to `https://winnie16.github.io/frontend-career-2027/` and add that same URL to the Redirect URLs.

Never add a Supabase `service_role` key or secret key to this frontend app, repository, or GitHub Actions build.

The progress table has Row Level Security. Signed-in users can read and write only the row whose `user_id` matches their authenticated Supabase user ID.

## Free-tier notes

- GitHub Pages is available for public repositories on GitHub Free. Standard GitHub-hosted Actions runners are free for public repositories.
- Supabase Free currently includes 500 MB database size, 50,000 monthly active users and 5 GB egress, with up to two active free projects. Free projects may be paused after a week of low activity; their data is retained and the project can be restored.
- If Supabase is not configured or becomes temporarily unavailable, the dashboard's local-browser progress mode remains available. Local progress is not automatically shared across devices.

## Progress and privacy

- Local mode stores progress in this browser's local storage.
- Sign-in enables cloud sync once Supabase is configured.
- Export progress downloads a JSON backup.
- Progress is private per authenticated account through database RLS.

## Notes

The roadmap is deliberately split into small tasks. For the two-hour phase, Session 1 introduces or deepens the concept; Session 2 applies it in React Native, checks edge cases and practises explaining trade-offs.
