A&F GREENROOTS FARMS LTD — CLOUD-READY UPDATE v1.4
=================================================

This is a corrected replacement package for the GreenRoots farm application.
It includes a safer JavaScript startup (missing optional page elements no longer
crash the app) and a rewritten service worker that clones network responses only
once before caching them.

FILES
-----
index.html             Application page
app.js                 Farm modules and Supabase cloud sync
service-worker.js      Offline shell cache
manifest.webmanifest   Installable app settings
greenroots-icon.svg    App icon
SUPABASE_SETUP.sql     Database tables, indexes, grants and RLS policies

IMPORTANT: DEPLOY THE FILES, NOT THE ZIP
---------------------------------------
1. Keep a backup of the current GitHub repository first.
2. Extract this ZIP on your computer.
3. Open the extracted AF_GreenRoots_Farms_CloudReady_v1_4 folder.
4. Upload/replace the six application files at the ROOT of the GitHub Pages
   repository: index.html, app.js, service-worker.js, manifest.webmanifest,
   greenroots-icon.svg. Keep SUPABASE_SETUP.sql in the repo if you want it as
   a reference; it is not loaded by the browser.
5. Commit the changes to the main branch and wait for GitHub Pages to publish.
6. On the laptop, open the farm website and do a hard refresh (Ctrl+Shift+R).
   If an old page remains, close the tab and reopen the site after a minute.
7. On Android, open the same published website in Chrome and refresh it.

CLOUD DATABASE
--------------
The app is configured for the GreenRoots Supabase project already used in the
previous setup. It uses a publishable client key in the browser (not a secret
service-role key). The app expects these public tables:
  farms, farm_members, farm_records

Your earlier Supabase screenshots showed these tables and Data API exposure.
If the tables and policies were already created successfully, do NOT rerun SQL
just because you uploaded this front-end update. If cloud login reports a
missing-column, permission, or policy error, then inspect the exact message
before changing the database. Never place a service-role key in this package.

FIRST CLOUD TEST
----------------
1. Open the website on the laptop.
2. Create/sign in to the cloud account using an email and password you control.
3. Use exactly the same cloud account on the phone.
4. Add one harmless test record (for example a construction task named
   'SYNC TEST — delete after checking').
5. Wait for the status to show Synced, then refresh the phone and check whether
   the same record appears. Delete the test record after confirming.

LIMITATIONS / HONEST STATUS
---------------------------
This package has not been live-tested against your Supabase account from this
build environment. Uploading it corrects the visible startup and service-worker
failure modes, but does not by itself prove that cloud authentication, database
policies, or cross-device sync are working. The test above is required.
Offline caching covers the application shell; Supabase cloud operations still
require an internet connection. Local changes are queued in browser storage and
are uploaded when the app can reconnect.

SECURITY
--------
Use the same cloud account on both devices. Do not share your password. Do not
paste a Supabase service-role key into GitHub or this chat. A publishable key is
intended for browser use only when row-level security is correctly configured.
