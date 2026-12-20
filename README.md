# SafeGuard AI

Employee and department management • Step 5

The public demo uses fictional records. The signed-in workspace uses the existing Supabase project for facilities, reports, corrective actions and activity history. The HTML includes the frontend code, fonts and styles. No build or package installation is required.

## Employee and department directory

The signed-in workspace lets members search their company directory by name, job title, department and active status. Owners, admins and safety managers can add or rename departments and create, edit, transfer, archive or restore employee records. Directory entries do not create authentication accounts. The public demo keeps edits in memory. The database migration is tracked under `supabase/migrations` and has been applied to the existing project.

## Industrial safety dashboard

Open `?view=demo` for fictional examples or `?view=workspace` for your company dashboard. Filter by facility, report date and severity. Action totals refer to the filtered reports. The workspace uses the latest 100 records per category and refreshes after record changes. The monitoring panel shows which sources are available. CCTV and detector feeds are currently unconnected.

## Publish on GitHub Pages

1. Create a public repository named `safeguardai` at [GitHub](https://github.com/new). Leave the automatic README option unchecked.
2. Upload `index.html` and `README.md` directly to the root of the main branch and commit. Remove any download suffix such as (1) from the filenames.
3. Open **Settings → Pages**. Under **Build and deployment**, choose **Deploy from a branch**, **main**, and **/ (root)**. Save.
4. After the Pages deployment succeeds, open **Visit site**. With the suggested name, the expected URL is `https://uzairsarfraz976-png.github.io/safeguardai/`. Use the actual published address if it differs.

## Connect sign-in redirects

In the existing Supabase project, open **Authentication → URL Configuration**. If GitHub Pages is your primary site, set Site URL to the published address including the trailing slash. Add these entries to Redirect URLs, substituting your actual Pages address if different. Keep other active URLs.

- `https://uzairsarfraz976-png.github.io/safeguardai/?view=workspace`
- `https://uzairsarfraz976-png.github.io/safeguardai/?view=reset`

Save the changes. Google sign-in also requires the Google provider to be enabled in Supabase. Its Google Cloud callback is `https://zpzniogjtvfsnoosptse.supabase.co/auth/v1/callback`. Keep private keys and client secrets out of GitHub. This build contains the public Supabase URL and publishable key. The Step 3 tables are already installed.

## Check the site

Open the public demo, then try signing up with an email you control. Follow the confirmation link, register a company if needed, and verify that reloading retains your workspace. Sign out and open `?view=workspace` to check the redirect to sign-in. Test password recovery with a fresh email link.

Use the published site for authentication. If the homepage returns 404, confirm the exact lowercase filename `index.html`, the repository path and the Pages deployment status. Use query links such as `?view=demo` instead of a separate /demo/ directory.

[GitHub Pages publishing guide](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site) · [Supabase redirect guide](https://supabase.com/docs/guides/auth/redirect-urls)
