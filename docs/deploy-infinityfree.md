# Deploy the Jan Aushadhi store on InfinityFree (free live store) — with safety nets

Live, **functional** WooCommerce store (real cart/checkout) on InfinityFree —
free, no card. It's the only free host that runs a working WooCommerce store.

> ⚠️ **The catch:** InfinityFree **deletes low-traffic sites** — <5 hits/month →
> suspended → deleted after a 30–60 day grace period (web-verified 2026-07-24).
> A quiet portfolio site WILL hit this. So NEVER let InfinityFree be the only
> copy. This guide pairs it with two safety nets so deletion never costs you
> anything.

> **The 3-layer setup:**
> 1. **InfinityFree** = live functional store (this guide).
> 2. **UpdraftPlus → Google Drive** = backup; restore in minutes if deleted
>    (see `LOCALWP-BACKUP.md`).
> 3. **keep-alive GitHub Action** = pings the site every 2 days so it rarely
>    crosses the inactivity threshold (`.github/workflows/keep-alive.yml`).

---

## 1. Sign up
- **infinityfree.com → Sign Up** (email + password, no card).

## 2. Create the site
- **Create Account** (InfinityFree calls a website an "account").
- Pick a free subdomain, e.g. `janaushdhi.rf.gd` or `janaushdhi.great-site.net`.
- Wait ~5 min for it to activate.

## 3. Open the Control Panel
- Click **Control Panel** for your new site.

## 4. Install WordPress (one click)
- Panel → **Softaculous Apps Installer → WordPress → Install**.
- Set an admin **username + password** → WRITE THEM DOWN (your WP login).
- It auto-creates the MySQL database. You never touch the DB directly.

## 5. Log in to WordPress
- Visit `your-site.rf.gd/wp-admin` → log in with the admin from step 4.

## 6. Get your store on it — TWO ways

### Fast: restore from Google Drive (if you built + backed up in LocalWP)
1. WP admin → install **UpdraftPlus** → Settings → connect the **same Google
   Drive** account used for the backup.
2. **Backup / Restore** tab → your Drive backups list → **Restore** the latest →
   tick all components (DB, plugins, themes, uploads) → **Restore**.
3. Accept the URL search-replace when prompted (old LocalWP URL → this site's
   URL). Done — exact store live, no rebuild.

### Fresh build (no backup yet)
Follow the steps below (7–11), then take a Drive backup so next time is instant.

## 7. Install plugins
WP Admin → **Plugins → Add New** → install + activate: **WooCommerce**,
**Elementor**, **Razorpay for WooCommerce**, **Rank Math** (SEO), **UpdraftPlus**
(backup). Full list: `docs/plugin-list.md`.

## 8. Apply the theme
- Install **Astra** (Appearance → Themes → Add New) first.
- Appearance → Themes → Add New → **Upload Theme** → `janaushadhi-child.zip` →
  activate.

## 9. Import the 2,439 products (CHUNKED — important on free hosting)
InfinityFree times out on a 2,439-row import, so use the 5 pre-split chunks:
- WP Admin → **Products → Import** → upload `import/chunks/products-01.csv` → run.
- Repeat `-02` … `-05` in order. (WooCommerce dedupes by SKU, so re-running a
  chunk is safe.) Regenerate any time: `python scripts/split-products-csv.py`.

## 10. Configure WooCommerce + Razorpay
- WooCommerce → Settings: currency **INR (₹)**, region **India**
  (`docs/woocommerce-settings.md`).
- Razorpay plugin: paste your **TEST** Key ID + Secret, enable **Test mode**.
- Enable **Cash on Delivery** as a no-key fallback. Place a test order.

## 11. Homepage in Elementor
- Build per `docs/homepage-layout.md` (11 sections); set it as the static
  homepage (Settings → Reading → A static page → Home).

## 12. Verify
Home, /shop, a product page, /cart, /my-account load. Place a **COD** test order
and a **Razorpay test** order end to end.

## 13. Turn on the safety nets (do NOT skip)
- **Backup → Google Drive:** UpdraftPlus → Settings → connect Google Drive → set
  a **weekly** schedule (DB + files) → run **Backup Now** once. This is your real
  protection against deletion. Details: `LOCALWP-BACKUP.md`.
- **Keep-alive ping:** in the GitHub repo → **Settings → Secrets and variables →
  Actions → Variables → New repository variable**:
  `KEEPALIVE_URL = https://janaushadhi-wordpress.oriz.in` (or the `.rf.gd` URL).
  The `.github/workflows/keep-alive.yml` Action pings it every 2 days. Trigger it
  once (Actions tab → keep-alive → Run workflow) to confirm.

## 14. Custom domain (optional)
You own `oriz.in`. InfinityFree → **Addon/Custom Domain** → add
`janaushadhi-wordpress.oriz.in`, then in **Cloudflare DNS** add a **CNAME**
`janaushadhi-wordpress` → the InfinityFree target it shows. Free SSL via the
InfinityFree panel (Let's Encrypt).

---

## If InfinityFree deletes the site anyway
New InfinityFree account → step 2 → step 4 → **step 6 (restore from Google
Drive)** → back in minutes. Nothing lost. That's the whole point of the backup.

## Known limits (expect these)
- **Inactivity deletion** (the big one) — mitigated by keep-alive + Drive backup.
- **No SSH / WP-CLI** → everything via web UI; that's why the import is chunked.
- **Daily hit limits / throttling** → fine for demo, not high traffic.
- For real paying customers, a ~₹250/mo host is more reliable (not free) —
  migrates straight over via the same UpdraftPlus/Drive restore, no lock-in.

## Want a copy that's live FOREVER with zero maintenance?
Also publish the **Simply Static → GitHub Pages** snapshot (`LOCALWP-BACKUP.md`
Part C). Static = browse-only (no cart), but **never deleted**. Belt, suspenders,
and a spare belt.
