# LocalWP → Git Backup & Restore (no paid services, no Git LFS)

How to make the Jan Aushadhi WordPress site **fully restorable from this repo
forever** — build it once in LocalWP, commit the database + uploads as plain
files (no Git LFS, no binary blob), and bring it back anywhere by cloning.

> **Why this exists:** a WordPress site = **theme + database + uploads**. The
> theme is already in git; this guide adds the other two so `clone → restore`
> actually rebuilds your configured store. Git becomes your free, permanent,
> never-deleted backup — no host's backup feature required.

Your local site: `http://janaushdhi-kendra.local/wp-admin/`.

---

## Why split `db.sql` + `uploads/` (not a `.wpress` blob)

- **No Git LFS needed.** `.wpress` / Duplicator archives are big binaries that
  can blow past GitHub's **100 MB/file** hard limit and force paid LFS.
- The Jan Aushadhi DB is mostly **text** (2,439 products, no product images) →
  `db.sql` is a few MB, **diff-able**, commits like any code file.
- `uploads/` here is tiny (logo + placeholder) → commits fine.
- Restore is a few steps (import SQL, copy uploads) — worth it to stay 100% free.

---

## PART A — Back up (run whenever the site changes)

### A1. Export the database

**Option 1 — WP-CLI (fastest; LocalWP ships WP-CLI):**
1. LocalWP → your site → **Open site shell** (right-click the site → "Open site
   shell", or the shell button).
2. Run:
   ```bash
   wp db export backup/db.sql
   ```
   (creates `db.sql` in a `backup/` folder in the site root).

**Option 2 — Adminer (GUI, no shell):**
1. LocalWP → your site → **Database** tab → **Open Adminer**.
2. Top-left **Export** → Format **SQL**, Output **save** → download `local.sql`.
3. Rename it `db.sql`.

### A2. Grab the uploads
Copy the site's `wp-content/uploads/` folder. Find the site root via LocalWP →
right-click site → **Show folder** → `app/public/wp-content/uploads/`.

### A3. Copy both into this repo
```
repos/own/janaushadhi-wordpress/
  backup/
    db.sql              <- from A1
    uploads/            <- copy of wp-content/uploads (A2)
```

### A4. Scrub before committing (IMPORTANT)
- **No live payment keys:** Razorpay keys live in the plugin settings (DB). If
  you entered **live** keys, either keep them as **test** keys only, or open
  `db.sql` and blank the `woocommerce_razorpay_settings` values. `.env.example`
  stays placeholder-only.
- **No real customer data:** a portfolio dump shouldn't contain real orders/PII.
  If you placed only test orders, fine; otherwise delete them in WP admin before
  exporting.

### A5. Commit + push
```bash
cd repos/own/janaushadhi-wordpress
git add backup/db.sql backup/uploads
git commit -m "chore: backup WP site (db + uploads)"
git push
```
Now the full site is in GitHub. Re-run A1–A5 whenever you change the site.

---

## PART B — Restore anywhere (clone → running site)

### B1. Clone + new WordPress
1. Clone the repo (or `git submodule update` from the workspace).
2. LocalWP → **Create a new site** (or any WordPress host). Name it, note its
   URL (e.g. `janaushdhi-kendra.local` again).

### B2. Theme + plugins
1. Install **Astra** + upload **`janaushadhi-child.zip`** → activate.
2. Install the plugins from `BUILD-COMPLETE.md` Step 3 (WooCommerce, Elementor,
   Razorpay, etc.). WordPress core + plugins are free downloads — not stored in
   git (no need).

### B3. Import the database
- **WP-CLI:** open the new site's shell →
  ```bash
  wp db import /path/to/backup/db.sql
  # fix URLs if the new site URL differs from the old one:
  wp search-replace 'http://OLD-url.local' 'http://NEW-url.local' --skip-columns=guid
  ```
- **Adminer:** Database tab → Open Adminer → **Import** → choose `db.sql` → run.
  Then in WP admin → Settings → General, fix Site URL if needed.

### B4. Restore uploads
Copy `backup/uploads/` into the new site's `wp-content/uploads/`.

### B5. Verify
Open `/wp-admin`, check pages/products/homepage, run a test order. Done — exact
store back.

---

## PART C — Forever-live copy on GitHub Pages (static snapshot)

So employers can browse it forever with zero hosting (see
[[localwp-build-static-deploy-workflow]] and
[[never-delete-hosts-only-for-portfolio]] in knowledge):

1. In WP admin install **Simply Static** → **Generate** → export as a **local
   directory** or ZIP.
2. Put the exported HTML in a `static/` folder (or a `gh-pages`-served path).
3. Commit + push; enable **GitHub Pages** on the repo (Settings → Pages → source
   = the static folder/branch). Free, never deleted, no traffic minimum.
4. Point `janaushadhi-wordpress.oriz.in` (Cloudflare CNAME) at the Pages site.

⚠️ Static = catalog/pages/design work; **cart/checkout/login do NOT** (no
server). Label it "demo store". The `db.sql` backup restores the full dynamic
store whenever you want interactivity.

---

## Recap — three safety layers, all free
1. **`backup/db.sql` + `backup/uploads/` in git** → exact-restore anywhere.
2. **Static snapshot on GitHub Pages** → forever-live browseable copy.
3. **Theme + catalog CSV in git** → rebuild from scratch via `BUILD-COMPLETE.md`
   if all else fails.

No host can delete your work; no paid service (no Git LFS, no backup add-on).

## .gitignore note
The repo ignores `.env`, `.env.local`, and agent-skill dirs. Do **not** ignore
`backup/` — that's the point. But DO keep secrets out of `db.sql` (Part A4).
