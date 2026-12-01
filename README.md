# NinMod v1 — initial source release

Private, manual Discord moderation tracker. Next.js / TypeScript / Supabase. This is an unverified initial implementation, not a production-tested release. Do not enter real moderation records until the security and device tests below pass and external evidence retention is permitted by your community policies.

## Setup (PC recommended)
1. Extract this archive. Upload the **contents** of the ninmod folder to the root of your private GitHub repository (not the outer folder or ZIP). Include hidden files. Never upload credentials.
2. In your Supabase project, Authentication > Users, create your own email/password user. Disable public signups in Authentication settings. Copy your user UUID (not your Discord ID).
3. In SQL Editor, run `supabase/setup.sql` once in a fresh project. Then run `insert into public.ninmod_owners values ('YOUR-USER-UUID');` with your actual UUID. Do not grant any other account access. If rerunning after a partial failure, inspect existing objects first.
4. In Vercel import your GitHub repository as a Next.js project. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` from Supabase project settings (publishable/anon key only, NEVER service role or secret key). Deploy. For local development copy `.env.example` to `.env.local`, fill values, run `npm install`, `npm run typecheck`, `npm run build`, then `npm run dev`.
5. Open the Vercel HTTPS URL and sign in. On iPhone Safari use Share > Add to Home Screen. No Discord connection is needed. The app requires internet; it does not cache private records offline.

## Included
Three isolated workspace views, 53 recruitment channels, 56 infraction definitions, 33 action definitions, 32 outcomes, 13 observation tags, five monitoring statuses, 13 saved responses. Case and observation forms, editable timelines, manual monitoring, search, deadlines, basic related-case counts, monthly statistics, private screenshot uploads, short-lived signed evidence links, modular composer, CSV/JSON exports, JSON-based workspace customization, responsive layout and installable manifest/icons. Records refresh every 30 seconds and on demand. Last workspace is remembered per browser. All records are owned by the authenticated allowlisted user. Images are restricted to PNG/JPEG/WebP/GIF, 10 MB each. No automatic Discord enforcement.

## Known limitations / follow-up work
Dependencies could not be installed in the generation environment; no full typecheck, Next build, SQL execution, browser or device testing was possible. This package is an initial implementation, not the complete production-ready specification. Settings use a JSON editor rather than dedicated controls; favorites are represented by the first three templates, not a separate favorite manager. Channel IDs can be entered manually in composer but automatic extraction, recent/favorite channels and channel-specific overrides are not implemented. Deadline defaults are based on occurrence time, not an independently editable ping time; manually adjust deadline and log extensions. Escalation count is advisory; reset-after-timeout, per-group breakdown and editable expiration are not implemented. Evidence has file selection and clipboard paste, but no thumbnails, drag/drop, redaction, storage meter, or binary export. One message link per record; related members are text rather than relational links. No offline drafts, automatic observation conversion, or dedicated review queue. Concurrent editing is last-write-wins. No Tailwind; CSS implements the chosen design. No service worker. Dashboard ordering is partial (summary cards remain at top). No external integrations. Keep sensitive evidence only as long as needed, and avoid collecting unrelated personal information.

## Acceptance checklist (use fictional records)
- Build/typecheck successfully; resolve any dependency or framework warnings before deployment.
- Sign in with owner; confirm a second non-allowlisted account cannot read/write records or storage, including direct API calls. Confirm anonymous requests fail. Disable signup and delete test account.
- Verify private bucket, signed URL expiration, upload size/type restrictions, removal, and no public image access.
- Create a case in each workspace; confirm records and counts do not leak between workspaces. Test 12-hour deadline, manual override, closure and reopening, related cases and 180-day cutoff.
- Test observation, monitoring, suspected/confirmed/cleared outcomes, member history and template copying.
- Check iPhone photo upload, clipboard paste, signed image opening and home-screen installation. Check PC paste and mobile layout.
- Check cloud refresh on two devices. Avoid simultaneous edits of the same record. Test CSV/JSON export (images not included).
- Verify policy compliance and establish a retention/deletion routine before entering real data.
