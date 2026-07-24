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

# LocalWP → Google Drive Backup & Restore (free, no Git LFS)

How to make the Jan Aushadhi WordPress site **fully restorable forever** — build
it once in LocalWP, back it up automatically to **Google Drive** (free, no repo
bloat), and keep git for code + a forever-live static site.

> **The split (each tool for its right job):**
> - **Google Drive** = the BACKUP (full DB + files, automatic, restore anywhere).
> - **GitHub** = the CODE (theme, catalog CSV, guides) + the forever-live
>   **static site** on GitHub Pages.
>
> A WordPress site = **theme + database + uploads**. Drive holds the DB+uploads
> backup; git holds the theme+code. Don't put the backup blob in git (100 MB
> limit, needs paid Git LFS) — Drive is the better home for it.

Your local site: `http://janaushdhi-kendra.local/wp-admin/`.

---

## Why Google Drive for the backup (not git)

- **No Git LFS, no 100 MB/file limit, no repo bloat** — git's weakness for
  binaries disappears.
- **Automatic + scheduled** (set weekly once) vs a manual commit every change.
- **UpdraftPlus free** does full DB+files → Drive **and restores from Drive** —
  no paid add-on. (Duplicator + All-in-One WP Migration charge for Drive;
  UpdraftPlus is the only truly-free Drive option — web-verified 2026-07-24.)
- Uses your existing **15 GB free** Drive; Google creds already in root `.env`.

---

## PART A — Back up to Google Drive (UpdraftPlus, free)

### A1. Install + connect
1. WP admin → **Plugins → Add New** → search **UpdraftPlus** → Install →
   Activate.
2. **Settings → UpdraftPlus Backups → Settings** tab.
3. **Remote storage** → click **Google Drive**.
4. Save Changes → click the **authenticate with Google** link it shows → sign in
   → **Allow** → you're bounced back to the "Complete setup" button → click it.

### A2. Choose what + schedule + auto-delete old backups
1. Still on the Settings tab: set **Files backup schedule** = Weekly (or your
   choice) and **Database backup schedule** = Weekly.
2. **Retention (auto-delete old on new):** set **"Retain this many scheduled
   backups"** = `1` (files) and **"...and this many database backups"** = `1`.
   UpdraftPlus then **deletes the previous backup from Google Drive automatically
   after each successful new one** — Drive never fills up, you always have the
   latest. Bump to `2`–`3` if you want a couple of older ones as a safety margin.
3. **Include in files backup:** leave all checked (themes, plugins, uploads,
   others) = full site.
4. **Save Changes.**

### A3. Run the first backup
1. **Backup / Restore** tab → **Backup Now**.
2. Check "include database" + "include files" → **Backup Now**.
3. Wait for "The backup apparently succeeded and is now complete." It uploads to
   a folder in your Google Drive.

### A4. Scrub before backing up (IMPORTANT)
- **No live payment keys:** keep Razorpay keys as **test** keys (they live in the
  plugin settings inside the DB). `.env.example` stays placeholder-only.
- **No real customer data:** a portfolio backup shouldn't hold real orders/PII —
  test orders only.

---

## PART B — Restore anywhere (from Google Drive)

1. Install a fresh WordPress (LocalWP → new site, or any host).
2. Install **UpdraftPlus** → Settings → connect the **same Google Drive**
   account (A1).
3. **Backup / Restore** tab → UpdraftPlus scans Drive and lists your backups →
   click **Restore** on the latest → tick all components (DB, plugins, themes,
   uploads, others) → **Restore**.
4. If the new site URL differs, UpdraftPlus offers a search-replace during
   restore — accept it. Done: exact store back.

> Theme + plugins download free from WordPress; not stored anywhere by you. The
> `janaushadhi-child.zip` + Astra install as in `BUILD-COMPLETE.md` Step 2 if a
> fresh non-restore build is needed.

---

## PART A-alt — Local/manual backup (if you prefer, or Drive is down)
- **WP-CLI** (LocalWP ships it): open the site shell →
  `wp db export backup/db.sql` then copy `app/public/wp-content/uploads/`.
- **Adminer** (GUI): Database tab → Open Adminer → Export → SQL → save.
- Drop `db.sql` + `uploads/` in a **Google Drive folder** (or local disk). Same
  restore idea: import the SQL + copy uploads into a new WordPress.
- Only if you ever want it in git anyway: the DB is small text (few MB, no
  product images) so a plain `db.sql` commits fine — but Drive is the recommended
  home.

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
1. **UpdraftPlus → Google Drive** (Part A) → automatic full backup, restore
   anywhere from Drive. **This is your primary backup.**
2. **Static snapshot on GitHub Pages** (Part C) → forever-live browseable copy.
3. **Theme + catalog CSV in git** → rebuild from scratch via `BUILD-COMPLETE.md`
   if all else fails.

No host can delete your work; no paid service (no Git LFS, no backup add-on —
UpdraftPlus Drive is free, GitHub Pages is free).

## .gitignore note
The repo ignores `.env`, `.env.local`, and agent-skill dirs. The DB/uploads
backup lives in **Google Drive**, not git — so no large blobs in the repo. If you
ever do keep a local `backup/` folder, keep secrets out of `db.sql` (Part A4).
