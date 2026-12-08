A&F GREENROOTS FARMS LTD — CLOUD-READY UPDATE v1.4.1
=================================================

This is a corrected replacement package for the GreenRoots farm application.
It includes a safer JavaScript startup, an updated service-worker cache, and a
visible Sign Out control in the top bar and Settings & Backup. Sign Out ends the
Supabase session on this device but preserves locally stored farm records and
the administrator profile. Lock workspace remains a separate device passcode feature.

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

SIGN OUT
---------
Use the Sign Out button in the top bar, or Settings & Backup > Sign Out of cloud account. This signs out of the cloud account on this device. It does not delete local farm records. To sign in again, enter the cloud email and password.


PASSCODE RECOVERY UPDATE v1.4.2
On the locked screen, select “Forgot device passcode? Recover access”. Confirm only if this is your trusted device. This clears only the local optional passcode hash in afGreenRootsProfile_v1; it does not clear afGreenRoots_v1 farm records or sign out of the cloud account. After deployment, refresh the site (Ctrl+F5) or close and reopen the installed app.


LAND COST & PAYMENT TRACKING UPDATE v1.6
---------------------------------------
Expenses & Payments now includes Total cost / agreed amount, Amount paid to date,
and an automatically calculated Outstanding balance. The Phase dropdown includes
N/A, and Expense category includes Land acquisition. Existing expense records
remain compatible: older records without a total-cost value are treated as having
a total cost equal to their previously recorded amount. The app prevents saving a
payment amount greater than the total cost.

For the 14-acre purchase, enter total cost UGX 245,000,000 and amount paid
UGX 220,000,000. The app calculates UGX 25,000,000 outstanding. Keep the real
payment date and method; do not use an assumed date. This update does not modify
any existing saved farm records.


Version 1.6 improvements: employee date of joining is required; employee passport photographs can be uploaded (JPG/PNG/WebP, max 1.5 MB); Salary Advances module records employee advances, recoveries and automatically calculated balances. Existing local/cloud records are preserved through a version migration.


EMPLOYEE ADVANCE PAYMENT INTEGRATION UPDATE v1.8

Version 1.8 adds Employee salary advance to the Expenses & Payments category list. Selecting it reveals an employee selector; saving the payment creates or updates the linked Salary Advances record, so the cash payment and employee balance are visible from both sections. Employee salary advances are excluded from operating expense totals to avoid classifying an employee receivable/advance as an ordinary farm operating expense. Existing staff, salary advance, land and other farm records remain in the same local/cloud data store. The service-worker cache has been incremented to v8.

IMPORTANT: Deploy the complete folder to the existing GitHub Pages repository. Do not create a new Supabase project or change the DBKEY / cloud project. Back up the farm data before deployment.


VERSION 1.8 HR UPDATE
- Reorganised Staff & HR into a card-based dashboard inspired by the A&F Wekavera HR layout.
- Removed Teams & Team Leaders and Shift & Working Hours.
- Added daily attendance records with duplicate-day protection.
- Added monthly employee financial statement with employee photo, joining date, attendance totals, payroll entries and salary advance balances.
- Added payroll ledger entries with calculated net salary.
- Existing GreenRoots data storage and cloud workspace identifiers are preserved.
- Some HR areas (allowances, portal, roles, documents, birthdays, performance and quality/discipline) are displayed as planned sections and are not yet active.


VERSION 1.8 HR DASHBOARD UPDATE
- Staff & HR now opens as a card-based dashboard inspired by the A&F Wekavera HR layout.
- Teams & Team Leaders and Shift & Working Hours are deliberately excluded.
- Daily Attendance register supports Present, approved/unapproved absence, sick leave, annual leave, half day, rest day and public holiday. Duplicate employee/date entries are blocked.
- Payroll Ledger stores monthly salary, allowances, absence deductions, advance recovery, other deductions, net salary and amount paid. Net salary is calculated automatically.
- Employee Financial Statements show the employee photograph and profile, monthly attendance totals, payroll entries, advances and outstanding advance balance.
- Existing local/cloud storage identifiers are retained; existing GreenRoots records are not intentionally cleared or migrated.
- Allowances, performance, roles, portal, documents, birthday reminders, HR reports and quality/discipline are shown as dashboard sections but remain planned/not yet active.


UPDATE v1.10 — PERFORMANCE & RECOGNITION
See UPDATE_NOTES_v1_10.txt. This adds farm-specific monthly employee ranking and awards. It preserves the existing local/cloud data namespace.


UPDATE v1.11: Expenses & Payments now includes an Add payment workflow for paying down a selected person/supplier and exact description. It tracks instalments and updates the remaining balance. See UPDATE_NOTES_v1_11.txt.


UPDATE v1.12: Adds calendar-day attendance-based salary accrual and incremental salary payment history. See UPDATE_NOTES_v1_12.txt for calculation rules and limitations.

VERSION 1.17 SMS NOTIFICATION FOUNDATION
Phone numbers are stored on employee and supplier records; customer phone numbers can be entered in Sales & Income. Payment events queue SMS notifications for all three groups. Actual SMS delivery is not active until an SMS gateway is connected securely on the server side. See UPDATE_NOTES_v1_17.txt.

VERSION 1.18 — ORIGINAL PAYMENT EDIT FIX
The payment history now provides a clickable Edit original button for the initial payment. It edits the date, amount, method, reference and comments and recalculates the total paid and outstanding balance while preserving later instalments. See UPDATE_NOTES_v1_18.txt.


VERSION 1.19 — ACCOUNTS & REPORTS WORKSPACE
Adds date-filtered operational Books of Accounts, Ledgers, farm reports, management financial summaries, print and CSV export based on existing GreenRoots records. Read UPDATE_NOTES_v1_19.txt for available reports and important accounting limitations.

VERSION 2.0 - DOUBLE-ENTRY ACCOUNTING (7 DEC 2026)
--------------------------------------------------
This update adds a starter Chart of Accounts, a double-entry journal register,
account-level General Ledger, Trial Balance, management Profit & Loss, Balance
Sheet and journal-based cash movement report. Journal posting is blocked unless
there are at least two non-zero lines and total debits equal total credits.

IMPORTANT ACCOUNTING MIGRATION SAFEGUARD
Existing farm operational records (sales, expenses, supplier payment histories,
payroll, advances and fixed assets) are preserved in their existing registers.
They are NOT automatically posted into the new general ledger. This is deliberate:
those records need review and mapping so that original purchases and later instalments
are not double-counted. Enter a single agreed opening-balance journal as at the chosen
cut-off date, then migrate historical transactions only after reviewing each record.

The financial statements are management reports based on posted journal entries.
They are not audited or statutory statements. Depreciation, bank reconciliation,
customer/supplier subledgers, automatic postings from legacy modules, and a reviewed
historical migration are not yet complete. Do not rely on these statements for filing,
tax or lending until the accounts have been reconciled and reviewed by an accountant.

To start: open Accounts & General Ledger, review the chart of accounts, then use
New journal entry to enter opening balances. Debits must equal credits. Use Reports
to select Trial Balance, General Ledger, Profit & Loss, Balance Sheet or Cash Flow.
Keep a full backup before first use.

UPDATE v2.02 — PERSONAL INVESTMENT PORTFOLIO
-------------------------------------------
This update adds a separate Personal Investments page for the director's
personal Absa Invest Plus holding. The opening record is preloaded from the
provided November 2026 statement and account screenshots:
- UGX 5,000,000 deposit on 14 November 2026
- UGX 15,000,000 deposit on 27 November 2026
- UGX 38,596.77 interest credit on 30 November 2026
- Valuation UGX 20,038,596.77 as at 3 December 2026
- 20,038,596.7658 units; annual yield 12.12036%

PRIVACY LIMITATION: Personal investment information is stored locally on each
device and deliberately excluded from shared farm cloud sync and company
accounting. It does not synchronise between phone and laptop in this update.
Use the page's Export personal record button to keep a backup. Do not treat
this local-only storage as a substitute for a secure personal cloud vault.

To update, extract this ZIP and replace the application files at the root of
the existing GitHub Pages repository. Preserve existing browser storage; do
not clear site data or uninstall the app. After deployment, refresh the app.
