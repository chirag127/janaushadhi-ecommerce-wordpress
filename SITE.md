# Jan Aushadhi — Complete WordPress Website Build (single-file guide)

One self-contained MD to build the entire janaushadhi.oriz.in WooCommerce store
on WordPress. Everything you need is in this repo; this file is the master
runbook. Detailed per-topic docs live in `docs/` and are cross-referenced.

- **Product:** Jan Aushadhi generic-medicine e-commerce store (PMBJP), India, INR.
- **Stack:** WordPress + WooCommerce + Elementor + Astra child theme.
- **Catalog:** 2,439 medicines / 62 categories under one `Medicines` parent.
- **Payments:** Razorpay (test mode) + Cash on Delivery.
- **Host:** Wasmer (`janaushdhi.wasmer.app`) or InfinityFree (free MySQL) — see §8.

---

## 1. Site map (pages)

| Page | Source | Notes |
|---|---|---|
| **Home** | Elementor (`docs/homepage-layout.md`) | 11-section landing; set as static homepage |
| **Shop** | WooCommerce archive | all products |
| **Categories** | WooCommerce | 62 archives under `Medicines` |
| **Single product** | WooCommerce | price, pack size, add-to-cart, reviews |
| **Cart / Checkout** | WooCommerce | Razorpay + COD |
| **My Account** | WooCommerce | login/register, orders, tracking, addresses |
| **About / Contact / FAQ** | Elementor | outlines in `docs/homepage-layout.md` |
| **Wishlist** | TI Wishlist plugin | |
| **Legal** | pages | Privacy, Terms, Refund/Return |

## 2. Theme

- **Astra** (parent) + **Jan Aushadhi Child** (this repo's `theme/`, zipped as
  `janaushadhi-child.zip`). Install Astra first, then upload+activate the child.
- Palette/typography/dark-mode: `docs/theme-config.md`. Accent `#F5A623`,
  primary green.

## 3. Required plugins (`docs/plugin-list.md`)

- **WooCommerce** (store engine)
- **Elementor** (page builder — homepage/about/contact/faq)
- **Razorpay for WooCommerce** (payments)
- **TI WooCommerce Wishlist**
- **Rank Math** (SEO — `docs/seo.md`)
- **PDF Invoices & Packing Slips**
- A caching plugin + Cloudflare (`docs/performance.md`)

## 4. WooCommerce settings (`docs/woocommerce-settings.md`)

- Currency **INR (₹)**, region **India**, Asia/Kolkata timezone.
- Shipping: India zone (flat/free/pickup). Tax: GST classes (verify rates).
- Payments: **Razorpay** (test keys first) + **COD** fallback.
- Accounts: enable registration, order tracking.

## 5. Product import (2,439 rows — CHUNKED for free hosts)

Free hosts time out on a 2,439-row import. Use the pre-split chunks:
- `import/chunks/products-01.csv` … `products-05.csv` (500 rows each).
- WP Admin → **Products → Import** → upload each in order (WooCommerce dedupes
  by SKU, so re-running is safe).
- Regenerate chunks any time: `python scripts/split-products-csv.py`.
- Full CSV: `import/products.csv`. Columns/mapping: `import/README.md`.

## 6. Homepage (Elementor — `docs/homepage-layout.md`)

11 sections: announcement bar → header (logo+menu+search) → hero ("Shop
Medicines" CTA) → prominent search → category grid → featured products → trust
badges → how-it-works → testimonials → newsletter/helpline → footer. Then
**Settings → Reading → A static page → Home**.

## 7. Razorpay (test mode — `docs/razorpay-integration.md`)

1. Razorpay Dashboard → **Test mode** → API Keys → generate Key ID + Secret.
2. WooCommerce → Settings → Payments → Razorpay → paste keys → enable test mode.
3. Set the webhook URL Razorpay shows; place a test-mode order (test cards/UPI).
4. Switch to Live keys only after a successful live test. COD is the fallback.

## 8. Hosting / deploy (§ pick one)

### Wasmer (`janaushdhi.wasmer.app`) — WASM PHP + SQLite
```powershell
winget install wasmer.wasmer   # or  iwr https://win.wasmer.io -useb | iex
wasmer login
wasmer deploy --template wordpress   # app name: janaushdhi
```
⚠️ Wasmer runs PHP+SQLite in WASM — WordPress core + this theme work, but some
WooCommerce add-ons warn ("64-bit PHP", plugin incompatibility). If the store
misbehaves, fall back to InfinityFree.

### InfinityFree — free MySQL (more reliable for WooCommerce)
Full runbook: `docs/deploy-infinityfree.md`. Sign up → Softaculous 1-click
WordPress → then §2–§7 above.

> No fully-free host runs a heavy WooCommerce store perfectly; for real paying
> traffic a ~₹250/mo shared host is the reliable step up (everything here
> migrates straight over — standard WP+MySQL, no lock-in).

## 9. SEO + performance + go-live

- SEO: Rank Math wizard, sitemaps, Product/LocalBusiness/FAQ schema (`docs/seo.md`).
- Performance: Cloudflare CDN + caching, image optimization (`docs/performance.md`).
- Custom domain: point `janaushadhi.oriz.in` (Cloudflare) at the host; free SSL.
- Pre-launch: test a full order (COD + Razorpay test), check mobile, check SEO.

## 10. This repo's deliverables (all committed)

- `theme/` + `janaushadhi-child.zip` — installable Astra child theme
- `import/products.csv` + `import/chunks/*` — the catalog (full + chunked)
- `docs/*` — per-topic runbooks (this file consolidates them)
- `scripts/split-products-csv.py` — regenerate chunks

## 11. Backend portability note

This is a config/theme/CSV deliverable, not app code — so the "backend-portable"
rule (Firebase/Supabase/InsForge/Neon) does NOT apply; WordPress owns its own
MySQL. Parity with the sibling storefronts (astro/nextjs/laravel) is maintained
via the shared `products.csv`, not a shared DB.
