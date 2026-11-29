A&F GREENROOTS FARMS LTD — CLOUD-READY BUILD v1.3
=================================================

WHAT THIS BUILD FIXES
- Adds the missing cloud sign-up / sign-in screen expected by app.js.
- Keeps GreenRoots storage keys and service-worker cache separate from A&F Wekavera.
- Connects to the GreenRoots Supabase project using its browser-safe publishable key.
- Includes the SQL schema and row-level security setup required by the app.

SUPABASE PROJECT
- Project name: A&F GreenRoots Farms
- Project reference: dwayjzbobbaofzzjahea
- Project URL: https://dwayjzbobbaofzzjahea.supabase.co
- The publishable key is embedded in app.js. Publishable keys are intended for browser use; never add a secret/service-role key.

REQUIRED ONE-TIME CLOUD DATABASE STEP
1. Open the GreenRoots project in Supabase.
2. Open SQL Editor → New query.
3. Open SUPABASE_SETUP.sql from this package, copy all its contents into the SQL editor, and click Run.
4. Confirm the query completes without an error. This adds any columns missing from the existing farms, farm_members and farm_records tables and applies row-level security.
5. In Authentication → Providers / URL configuration, ensure Email sign-in is enabled. If email confirmation is on, confirm the registration email before signing in.

PUBLISH THE APPLICATION
1. Upload the CONTENTS of this folder to one HTTPS website/host (for example the existing GreenRoots GitHub Pages or Netlify site).
2. The site must contain index.html, app.js, service-worker.js, manifest.webmanifest and greenroot icon files in the same folder.
3. Open that exact HTTPS URL on the laptop.
4. Choose Create cloud account. Use an email address you control and a password of at least 8 characters.
5. If asked to confirm your email, do so, then return to the site and Sign in.
6. Complete the Director display-name setup.
7. Open the same HTTPS URL on your phone and Sign in with the SAME email and password.

FIRST TWO-DEVICE TEST
- On laptop, create one clearly labelled test record in a module (e.g. Construction & Projects: "SYNC TEST - laptop").
- Wait for the cloud status to say Synced, then refresh/open the same site on the phone.
- Confirm the test record appears on the phone.
- Create "SYNC TEST - phone" on the phone, wait for Synced, then refresh the laptop and confirm it appears.
- Only after both directions work should you start entering live farm records.

IMPORTANT
- Do not use file:// to open index.html. Cloud authentication requires the hosted HTTPS URL.
- Both devices must use the same hosted URL and same cloud account for the initial test.
- Local cache works while temporarily offline; pending changes upload when connection returns.
- This is an initial sync release. Avoid editing the same record on both devices at exactly the same time.
- Download regular backups from Settings & Backup.
- Never share passwords or secret/service-role keys.
