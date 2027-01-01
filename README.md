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

## Supabase setup

1. Reuse your existing Supabase project.
2. Open SQL Editor and run `supabase/migrations/202701010001_frontend_career_progress.sql`.
3. Add the project URL and publishable/anon key as GitHub repository Actions secrets:
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
4. Never add a service-role key to a frontend app or GitHub Pages build.

The table has Row Level Security. Signed-in users can read and write only the row whose `user_id` matches their authenticated Supabase user ID.

## GitHub Pages

The GitHub Actions workflow builds the Vite app and deploys `dist` to Pages on every push to `main`.

In GitHub repository Settings → Pages, choose **GitHub Actions** as the build and deployment source. After the first successful workflow, the app will be available at:

https://winnie16.github.io/frontend-career-2027/

## Progress and privacy

- Local mode stores progress in this browser's local storage.
- Sign-in enables cloud sync once Supabase is configured.
- Export progress downloads a JSON backup.
- Progress is private per authenticated account through database RLS.

## Notes

The roadmap is deliberately split into small tasks. For the two-hour phase, Session 1 introduces or deepens the concept; Session 2 applies it in React Native, checks edge cases and practises explaining trade-offs.
