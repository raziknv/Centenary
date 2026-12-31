# Conference registration form (Supabase + GitHub Pages)

## A. Supabase (database)
1. Sign up at supabase.com and create a **New project**.
2. Open `setup.sql`, replace `incharge@example.com` with the in-charge's email (small letters).
3. **SQL Editor > New query**, paste the whole file, **Run**.
4. **Authentication > Users > Add user > Create new user**: same email, a strong password, tick **Auto Confirm User**.
5. In Authentication sign-in settings, turn **off** "Allow new users to sign up".
6. Copy the **Project URL** and the **Publishable key** into `config.js`.
   Never use the secret / service_role key.

## B. GitHub (hosting)
1. Create a **public** repository, e.g. `sammelanam`.
2. **Add file > Upload files**: upload `index.html`, `admin.html`, `style.css`, `config.js`. Commit.
3. **Settings > Pages > Deploy from a branch > main / (root) > Save**.
4. After a few minutes:
   - Form (share this): `https://YOURNAME.github.io/sammelanam/`
   - In-charge page: `https://YOURNAME.github.io/sammelanam/admin.html`

## Before sharing
- Submit one test entry, log in to admin.html, download the Excel.
- Delete the test entry in Supabase **Table Editor**. Corrections are also made there.

## Notes
- Free Supabase projects may be paused after about a week without activity. Check the form before announcing it; restore it from the dashboard if paused.
- Anyone who has the link can submit; membership numbers are not verified against a members list.
