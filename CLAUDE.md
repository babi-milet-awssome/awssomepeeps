# AwssomePeeps

AWS talent meets Awssome partners -- a community-driven talent directory.

## Tech Stack
- React 19 + TypeScript
- Vite 7.2.4
- Tailwind CSS 4
- Supabase (backend)
- Cloudflare Turnstile (optional CAPTCHA)

## Development Commands
- `npm run dev` -- Start Vite dev server (localhost:5173)
- `npm run build` -- Type-check and build for production
- `npm run lint` -- Run ESLint

## Web Preview
When running in Claude Code on the web, the dev server starts automatically
on port 5173 via the SessionStart hook. The preview is available at the
URL provided by Claude Code's port forwarding.

## Environment Variables
Required environment variables (set in Claude Code environment settings):
- `VITE_SUPABASE_URL` -- Supabase project URL
- `VITE_SUPABASE_ANON_KEY` -- Supabase anonymous key
- `VITE_TURNSTILE_SITE_KEY` -- Cloudflare Turnstile site key (optional)

The app gracefully handles missing Supabase credentials by disabling
backend features.

## Project Structure
- `src/App.tsx` -- Main application component
- `src/components/` -- React components (intake forms, intro modals, UI)
- `src/lib/supabase.ts` -- Supabase client initialization
- `src/lib/api.ts` -- API functions
- `src/data/` -- Static data files
