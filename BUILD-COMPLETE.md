# Jan Aushadhi — Complete WordPress Website Build Guide

**One file. Every step inline. No other file needed.** Build the entire
`janaushadhi.oriz.in` generic-medicine store on WordPress + WooCommerce, from
zero to live, including hosting, catalog import, payments, SEO, and performance.

- **Product:** Jan Aushadhi generic-medicine e-commerce store (PMBJP), India, INR.
- **Stack:** WordPress + WooCommerce + Elementor + Astra + Jan Aushadhi child theme.
- **Catalog:** 2,439 medicines / 62 categories under one `Medicines` parent.
- **Payments:** Razorpay (test mode) + Cash on Delivery.
- **Workflow:** build on **LocalWP** (free, offline, on your PC) → migrate to
  **InfinityFree** (free live host) with **All-in-One WP Migration**.
- **Cost:** ₹0 — LocalWP, InfinityFree, and every plugin here are free, no card.

> This repo ships the theme (`theme/` + `janaushadhi-child.zip`), the catalog
> (`import/products.csv` + `import/chunks/*`), and helper scripts. This guide
> tells you exactly what to click.

---

# STEP 0 — What you need first

1. **LocalWP** installed (free, from localwp.com) — you build the whole store
   locally first, then migrate it live. This is the recommended path: build
   offline with no time limits, then push a finished site to InfinityFree.
2. This repo checked out locally (for the theme zip + product CSVs).
3. Python installed locally (only to regenerate CSV chunks if needed — the
   pre-split chunks are already committed).
4. Your Razorpay **test** keys (Step 7). No credit card needed for anything here.

**The build path:**
`Build on LocalWP (Steps 1–11)` → `Migrate to InfinityFree (Step 12)` → live.

Site map you're building:

| Page | Built with | Notes |
|---|---|---|
| **Home** | Elementor (Step 8) | 11-section landing; set as static homepage |
| **Shop** | WooCommerce | all products |
| **Categories** | WooCommerce | 62 archives under `Medicines` |
| **Single product** | WooCommerce | price, pack size, add-to-cart, reviews |
| **Cart / Checkout** | WooCommerce | Razorpay + COD |
| **My Account** | WooCommerce | login/register, orders, tracking, addresses |
| **About / Contact / FAQ** | Elementor | Step 8 |
| **Wishlist** | TI Wishlist plugin | |
| **Legal** | plain pages | Privacy, Terms, Refund/Return |

---

# STEP 1 — Build locally on LocalWP

Build the entire store on your PC first (no host timeouts, no deletion risk while
you work), then migrate it live in Step 12.

1. Download + install **LocalWP** (localwp.com — free, Windows/Mac/Linux).
2. **+ Create a new site** → name it e.g. **janaushdhi-kendra** → LocalWP sets up
   WordPress + PHP + MySQL automatically. Set an admin **username + password** →
   **WRITE THEM DOWN**.
3. Prefer **PHP 8.1+** in the site's settings (matches production).
4. Click **WP Admin** / **Open site** → you're at
   `http://janaushdhi-kendra.local/wp-admin`. Build Steps 2–11 here.

**Why LocalWP:** free forever, real MySQL, a built-in database viewer (Adminer),
WP-CLI, and — crucially — you build with no time pressure, then ship a finished
site. LocalWP find your site files via right-click → **Show folder**
(`app/public/`).

> **Migrating live comes in Step 12** (All-in-One WP Migration → InfinityFree).
> You could also build directly on InfinityFree, but LocalWP is faster and can't
> be deleted mid-build.

---

# STEP 2 — Install the theme (Astra + Jan Aushadhi child)

**Why a child theme:** customize styles/functions without editing Astra
directly, so Astra updates never overwrite your work.

1. WP Admin → **Appearance → Themes → Add New** → search **Astra** → **Install**
   → **Activate**.
2. **Appearance → Themes → Add New → Upload Theme** → choose this repo's
   **`janaushadhi-child.zip`** → Install → **Activate "Jan Aushadhi Child"**.
   - (Alternative: copy the `theme/` folder to
     `wp-content/themes/janaushadhi-child/`.)

What the child theme provides (already built in the zip):
- `style.css` — theme header (`Template: astra`) + design tokens (CSS variables)
  + WooCommerce/pharmacy styles + light/dark mode.
- `functions.php` — enqueues parent + child styles + Google Fonts, declares
  WooCommerce support, forces the ₹ INR symbol, sets products-per-page, adds a
  product trust badge and the dark-mode toggle.
- `woocommerce/product-searchform.php` — branded search template override.

### Design tokens (already in `style.css` `:root` — reference only)

| Token | Hex (light) | Use |
|---|---|---|
| Primary (green) | `#1B7A43` | Buttons, primary actions, price accents |
| Primary dark | `#146034` | Button hover, price text |
| Primary light | `#2E9E5B` | Highlights, success |
| Secondary (blue) | `#0F6FB8` | Links, secondary CTAs, focus outline |
| Accent | `#F5A623` | Sale badges, cart count, star ratings |
| Danger | `#C0392B` | Errors |
| Text | `#1A2B22` | Body text (AA on white) |
| Background alt | `#F4F8F6` | Alternating sections, chips |

- **Typography:** Headings **Poppins** (500/600/700); body **Inter**
  (400/500/600). Base 16px, body line-height 1.65.
- **Dark mode:** automatic via `@media (prefers-color-scheme: dark)` + a manual
  `data-theme="dark"` toggle stored in `localStorage`. Every color is a CSS
  variable, so no per-component dark rules are needed.
- **Mobile-first:** breakpoints mobile ≤544px, tablet ≤921px; 44px min tap
  targets; product grid 1-col ≤544px, 2-col small tablets. Design/QA on phones
  first (most Indian pharmacy traffic is mobile).

---

# STEP 3 — Install plugins

WP Admin → **Plugins → Add New** → install + activate, in this order:

**Required (8):**
1. **WooCommerce** — store engine. Run its setup wizard (India / INR). Native
   product reviews, star ratings, and coupons are built in.
2. **Elementor** (free) — page builder for homepage + About/Contact/FAQ.
3. **Rank Math SEO** — titles/meta, XML sitemaps, product + LocalBusiness schema.
4. **Razorpay for WooCommerce** — India payments (keys entered in Step 7).
5. **TI WooCommerce Wishlist** — customer wishlists (fully free, no cap).
6. **WooCommerce PDF Invoices & Packing Slips** — auto-attach invoices to emails.
7. **One caching plugin** — **LiteSpeed Cache** if the host runs LiteSpeed,
   otherwise **W3 Total Cache**. Never run two page-cache plugins.
8. **Cloudflare** — CDN/DNS/edge cache (configured in Step 10).

**Recommended (7):**
- **ShortPixel** (bulk) or **Smush** (free) — image optimization (one only).
- **Wordfence Security** — firewall, malware scan, login protection.
- **UpdraftPlus** — scheduled backups to Drive/S3.
- **Contact Form 7** or **WPForms Lite** — contact page form.
- **CookieYes** (or similar) — cookie-consent banner.
- **FiboSearch (Ajax Search for WooCommerce)** — fast live search across 2,439
  products.
- **All-in-One WP Migration** — the migration tool. Used in **Step 12** to move
  the finished LocalWP site to InfinityFree; its free version **rewrites the URL
  automatically** on import (LocalWP → live domain). Install it on both sides.
- **Elementor Pro** *(optional, paid)* — Theme Builder for custom
  header/footer/product templates. Free tier + Astra covers the basics.

> Install caching + Cloudflare **last** (after content + catalog are in place) so
> you flush and validate cache against the finished site.

**Coupons need no plugin:** WooCommerce → Settings → General → **Enable coupons**,
then **Marketing → Coupons**.

---

# STEP 4 — WooCommerce core settings

All paths: **WooCommerce → Settings → …**

## General
- **Store address:** the Jan Aushadhi Kendra address; Country/State = India.
- **Selling location(s):** "Sell to specific countries" → **India**.
- **Enable taxes:** checked. **Enable coupons:** checked.
- **Currency:** Indian Rupee (₹) — `INR`. Position **Left** (`₹10.32`).
- Thousand separator `,` · Decimal `.` · **2** decimals.

## Products
- **Shop page:** set to the "Shop" page.
- Measurements: weight `g`/`kg`, dimensions `cm`.
- **Reviews:** enable product reviews + star ratings; check "Reviews can only be
  left by verified owners" (WooCommerce native — no plugin).
- **Placeholder image:** upload a neutral pill/medicine image (source data has no
  images).
- Enable **AJAX add-to-cart** on archives.

## Inventory
- Imported products are **In stock = 1** with stock quantity **not managed**
  (simple in-stock flag). Leave "Manage stock" off globally.

## Shipping
- Create shipping **zone "India"** with:
  - **Flat rate** (e.g. ₹40) standard.
  - **Free shipping** over a minimum (e.g. free over **₹500**).
  - **Local pickup** at the Kendra (₹0).

## Tax
> **Verify current GST rates with a tax professional before launch.** Many PMBJP
> generics are nil/exempt or **5% GST**; some differ.
- Prices entered **exclusive of tax** (enter MRP as net, show tax at checkout) —
  or inclusive if MRP already includes GST; be consistent.
- **Tax classes:** Standard (default) + a **"Medicines 5% GST"** reduced class +
  a **"Zero rate / Exempt"** class. Add India rate rows per class (Country IN,
  rate %, name "GST"). Round at subtotal level.

## Checkout
- Allow **guest checkout** + account creation during checkout.
- Set a **Terms & Conditions** page and require acceptance.
- Minimal but valid India address fields (PIN code, state). Enable order notes.

## Accounts & Privacy
- Enable **customer registration** on My Account (and optionally at checkout).
- Set **My Account** page; link the **Privacy Policy** page.

## Order statuses & tracking
- Native statuses: Pending payment → Processing → Completed, plus On hold,
  Cancelled, Refunded, Failed.
- **Customer tracking is native:** My Account → Orders shows status + history;
  status emails notify on each change. Add a carrier-tracking plugin later if
  needed.

## Emails
- Enable/customize: New order (admin), Processing, Completed, Customer invoice,
  Refunded, New account. Sender name "Jan Aushadhi", valid from-address (consider
  an SMTP plugin for deliverability). PDF invoice auto-attaches via the PDF
  Invoices plugin.

---

# STEP 5 — Category structure

The product import (Step 6) **creates categories automatically** from the
`Medicines > <Category>` syntax in the CSV — a single parent **Medicines** with
**62 subcategories** (Cardiovascular (CVS), Anti-Diabetic, Antibiotics, CNS,
Respiratory, GIT, …).

Source `Group Name` had case-variant duplicates; the CSV builder folded them into
62 canonical categories (e.g. `Anti-fungal`+`Anti-Fungal` → **Anti-Fungal**;
`Opthalmic/Otic` → **Ophthalmic/Otic**). After import, optionally add category
images/descriptions and display order under **Products → Categories**.

---

# STEP 6 — Import the 2,439 products

You're importing on **LocalWP** (your PC), which has no host timeout — so you can
import the **full** `import/products.csv` in one go. (The `.wpress` migration in
Step 12 then carries the whole catalog to InfinityFree at once — no chunked
re-import on the live host.)

The 5 pre-split chunks (`import/chunks/products-01.csv` … `products-05.csv`,
≈500 rows each) are a **fallback** only if you ever import directly on a free
host that times out.

1. WP Admin → **Products → Import** (button at top of All Products).
2. **Choose File** → `import/products.csv` (full) — or a chunk if importing on a
   timeout-prone host → **Continue**.
3. **Column mapping:** the importer auto-maps standard headers. Verify these are
   mapped: `SKU`, `Name`, `Regular price`, `Categories`, `Short description`,
   `Description`, `In stock?`, `Published`.
4. Leave **"Update existing products"** UNCHECKED on first import (check it on
   re-imports so matching SKUs update instead of duplicating).
5. **Run the importer.** (Full CSV on LocalWP finishes in a few minutes.)
6. *(Chunk fallback only)* if you imported a chunk, repeat `products-02.csv` …
   `products-05.csv` **in order**. WooCommerce dedupes by SKU (Drug Code), so
   re-running a chunk is safe.
7. Confirm: **Products → Categories** shows the `Medicines` parent + 62
   subcategories; **Products** shows the full catalog.

**CSV column mapping (already generated by `import/build_products_csv.py`):**

| CSV column | Value |
|---|---|
| `Type` | `simple` |
| `SKU` | Drug Code (unique) |
| `Name` | Generic Name |
| `Regular price` | MRP (2-decimal, INR) |
| `Categories` | `Medicines > <Category>` |
| `Short/Long description` | pack size + PMBJP description |
| `In stock?` | `1` |
| `Tax status` | `taxable` |

**Regenerate chunks any time:** `python scripts/split-products-csv.py`
(full CSV: `import/products.csv`).

**Tips:** if a chunk stalls, raise PHP `max_execution_time`/`memory_limit`.
Product images aren't in the source data — set a global placeholder in
WooCommerce → Settings → Products, or add an `Images` column of URLs to the CSV
later (the importer downloads them).

---

# STEP 7 — Payments: Razorpay (test) + COD

## Razorpay (test mode first)

1. Sign in to the **Razorpay Dashboard** (dashboard.razorpay.com).
2. **Settings → API Keys → Generate Test Key** — copy **Key ID** + **Key Secret**
   (secret shown once; store in a password manager).
3. WooCommerce → Settings → **Payments → Razorpay → Manage:**
   - **Enable** the gateway.
   - Paste **Key ID** + **Key Secret**.
   - **Payment Action:** Authorize and Capture.
   - Title: "Pay online (UPI / Cards / Netbanking)".
4. **Webhook:** the plugin shows a Webhook URL (`https://<site>/?wc-api=razorpay`).
   In Razorpay Dashboard → **Settings → Webhooks → Add New Webhook:**
   - URL = that webhook URL.
   - Secret = a strong value; paste the **same** value into the plugin's
     **Webhook Secret** field.
   - Active events: `payment.authorized`, `payment.captured`, `payment.failed`,
     `refund.created`, `order.paid`.
5. **Save.**

**End-to-end test:** add product → Checkout → **Razorpay** → test instruments:
UPI `success@razorpay`; Card `4111 1111 1111 1111`, any future expiry, any CVV,
OTP `1234`. Order should move Pending → Processing. Confirm the webhook fired
(Dashboard → Webhooks → delivery log) and the order note records the Razorpay
payment ID. Test a **refund** from WooCommerce → Orders.

**Go live:** complete Razorpay **KYC** → generate **Live** keys (`rzp_live_*`) →
swap into the plugin, switch off test mode → re-point webhook to the live URL →
place one small live order → launch.

> Currency must be **INR** — Razorpay India settles in INR only. Never put keys
> in theme code, git, or client JS; the plugin stores them server-side.

## Cash on Delivery (no keys — always available)

1. WooCommerce → Settings → **Payments → Cash on delivery → Enable**.
2. Instructions: "Pay in cash to the delivery agent on receipt."
3. Optional: restrict to specific shipping methods or a max order value.
4. Test: checkout with COD → order lands in **Processing** with no online step.

> COD keeps the store transacting before Razorpay KYC is approved. Keep it
> enabled as a permanent fallback.

---

# STEP 8 — Build the pages (Elementor)

Build with Astra + Elementor (free tier is enough). Palette uses the child-theme
tokens (green `#1B7A43`, blue `#0F6FB8`, accent `#F5A623`).

## Homepage — 11 sections

1. **Announcement bar** — full-width green bar, white text: left "Free delivery on
   orders over ₹500" | right "Helpline: 1800-XXX-XXXX (9am–9pm)".
2. **Header** — Astra header: logo (left); menu **Home, Shop, Categories, About,
   Contact, FAQ**; prominent product search bar; cart icon (`.ja-cart-count`);
   wishlist icon; My Account. Sticky on scroll; hamburger on mobile with search +
   cart visible.
3. **Hero banner** — 2 columns desktop / stacked mobile, overlay for contrast:
   - H1: "Genuine Generic Medicines — up to 50–90% Cheaper"
   - Sub: "Government-backed PMBJP quality medicines, delivered across India."
   - CTA: **"Shop Medicines"** → Shop page (green button).
   - Trust chip: "Govt. of India | PMBJP".
4. **Prominent search** — centered, max-width ~700px pill input, placeholder
   "Search medicines by name…" (WooCommerce Product Search or FiboSearch).
5. **Category grid** — 8–12 key categories with icons → their archives
   (Cardiovascular, Anti-Diabetic, Antibiotics, CNS, Respiratory, GIT,
   Analgesic, Supplement/Vitamin, Dermatology, Consumables) + "View all
   categories". Grid 4-up desktop / 2-up mobile.
6. **Featured products** — WooCommerce Products widget, 8 items (mark some "Is
   featured?"), price + add-to-cart + wishlist + rating. 4 cols desktop / 2
   mobile → "View all" → Shop.
7. **Trust / why-choose-us** — 4 icon boxes: "WHO-GMP certified quality",
   "Government-backed PMBJP", "Genuine generics — same salt, lower price",
   "Assured quality & safety". Alt background.
8. **How it works** — 4 numbered steps: Search/browse → Add to cart →
   Checkout (Razorpay/COD) → Fast delivery.
9. **Testimonials** *(optional)* — carousel, 3–5 short customer quotes.
10. **Newsletter / helpline CTA** — full-width green band: email signup "Get
    offers & health tips" + "Questions? Call 1800-XXX-XXXX".
11. **Footer** — 4 columns: About Jan Aushadhi | Quick links (Shop, About,
    Contact, FAQ, Track Order, Privacy, Terms, Refund) | Top categories | Contact
    (address, helpline, email, hours) + payment icons + social. Bottom bar
    "© Jan Aushadhi · Powered by PMBJP".

Then **Settings → Reading → A static page → Home**.

## About Us
Hero heading + alternating text/image rows + a stats counter band + closing CTA.
Content: PMBJP mission (affordable quality generics), what Jan Aushadhi is,
quality assurance (WHO-GMP), reach/impact stats, CTA to Shop.

## Contact
2 columns (form left; details + map right). WPForms/Contact Form 7 enquiry form
(name, email, phone, message) + Google Map embed + Icon List (address, helpline,
email, hours).

## FAQ
Elementor **Accordion** — or Rank Math **FAQ block** so it emits FAQ schema.
Q&As: "Are generic medicines safe/effective?", "How much can I save?", "Payment
methods?", "Delivery time & areas", "Do I need a prescription?",
"Returns/refunds", "How do I track my order?".

---

# STEP 9 — SEO (Rank Math)

1. **Rank Math → Setup Wizard** → mode **Advanced** → site type **Online store /
   eCommerce** → business name "Jan Aushadhi" + logo + default social image →
   enable the **WooCommerce** module.
2. **Titles & Meta → Global:** separator `–`; robots `index, follow`.
   - **Homepage title:** `Jan Aushadhi Generic Medicines – Affordable, Genuine,
     Govt-Backed`.
   - **Homepage description:** `Buy quality generic medicines online at up to
     50–90% less than branded prices. Government-backed PMBJP catalog, genuine
     medicines, fast delivery across India.`
   - OG image 1200×630, Twitter card `summary_large_image`.
3. **Sitemap:** enable XML sitemap; include **Products**, Pages, Posts +
   **Product categories**; exclude cart/checkout/my-account/thank-you (also set
   them `noindex`). Submit `https://<domain>/sitemap_index.xml` to **Google
   Search Console** + **Bing Webmaster Tools**.
4. **Schema** (auto via WooCommerce, verify with Rich Results Test):
   - **Product:** name, sku (Drug Code), offers.price (MRP), priceCurrency INR,
     availability InStock, brand "Jan Aushadhi".
   - **AggregateRating/Review** from native reviews once rated.
   - **LocalBusiness (Pharmacy)** in Titles & Meta → Local SEO: `@type` Pharmacy,
     name/logo/URL, full address, telephone, openingHours `Mo-Su 09:00-21:00`,
     priceRange `₹`.
   - **FAQ schema** on the FAQ page. **Breadcrumb schema** on.
5. **Breadcrumbs:** Rank Math → General → Breadcrumbs → enable; format
   `Home > Medicines > <Category> > <Product>`. Add `[rank_math_breadcrumb]` if
   the theme doesn't auto-render.
6. **Content SEO:** unique meta title/description per category (e.g.
   "Affordable Generic Cardiovascular Medicines Online | Jan Aushadhi"); image
   alt text; unique product descriptions (import already generates these).
7. **Analytics:** connect Google Search Console + GA4 (respect the consent
   banner).

**Pre-launch SEO checklist:** permalinks = Post name · sitemap live + submitted ·
unique titles on homepage + all 62 categories · cart/checkout/account/search
`noindex` · product schema validates · LocalBusiness/Pharmacy schema with correct
NAP · FAQ schema · breadcrumbs render · GA4 + GSC connected · OG image set · HTTPS
canonical.

---

# STEP 10 — Performance & Cloudflare CDN

**Core Web Vitals goals:** LCP < 2.5s · INP < 200ms · CLS < 0.1 · PageSpeed ≥90
mobile where feasible (≥80 acceptable for WooCommerce), ≥95 desktop.

## Cloudflare
1. Add the site at cloudflare.com; point the domain's **nameservers** to
   Cloudflare's two.
2. DNS records **Proxied** (orange cloud).
3. **SSL/TLS:** mode **Full (strict)**.
4. **Speed → Optimization:** enable **Brotli**; enable Auto Minify (JS/CSS/HTML)
   *only after testing* — it can break Elementor; if layout breaks, turn CSS/JS
   minify off in Cloudflare and let the caching plugin minify.
5. **Caching:** level **Standard**; Browser Cache TTL ≥4h.
6. Install the **Cloudflare** WP plugin; enable **APO** (edge-cache HTML for
   logged-out users).
7. **Cache-bypass rules** for `*/cart*`, `*/checkout*`, `*/my-account*`,
   `*/wp-admin*`, `*/wp-login*` → Cache Level **Bypass**.
8. Keep **Rocket Loader OFF** (breaks Elementor/WooCommerce JS order).

## Caching plugin (pick one — never two)
- **LiteSpeed Cache** (LiteSpeed/OpenLiteSpeed hosts — best): Page Cache + Object
  Cache (Redis) + minify/combine CSS/JS + defer JS + lazy-load + Critical CSS +
  WebP. Test Elementor pages after each toggle; disable "combine" if layout
  breaks.
- **W3 Total Cache** (Apache/Nginx): Page Cache (Disk: Enhanced) + Browser Cache;
  Object Cache only with Redis; minify cautiously (manual mode for Elementor).

**WooCommerce cache safety (both + Cloudflare):** never cache
cart/checkout/my-account; exclude `woocommerce_cart_hash`,
`woocommerce_items_in_cart`, session cookies; keep AJAX cart fragments working.

## Images / DB / Elementor
- **ShortPixel** (bulk) or **Smush** (free): bulk-optimize + WebP/AVIF +
  lazy-load below-the-fold + correctly-sized thumbnails; set catalog thumbnail
  sizes.
- **PHP 8.1+**, OPcache; Redis object cache if the host offers it (big win at
  2,439 products); real server cron (`DISABLE_WP_CRON` + server cron).
- Elementor **Experiments:** improved CSS/asset loading, Optimized DOM Output,
  load font-awesome/eicons only when used. **Self-host Google Fonts.** Minimize
  third-party scripts.
- **Catalog scale:** keep shop/category pages paginated (24/page — set in child
  theme); use FiboSearch for search; feature a small curated homepage set;
  pre-warm cache for top categories after deploys.

---

# STEP 11 — Final check on LocalWP

Before migrating, confirm the local store is complete:
- Home, /shop, a product page, /cart, /my-account all load.
- Place a **COD** test order and a **Razorpay test** order end to end.
- 2,439 products + 62 categories present; homepage set (Settings → Reading).

---

# STEP 12 — Migrate LocalWP → InfinityFree (All-in-One WP Migration)

This moves the finished local store to the free live host. Use **All-in-One WP
Migration** — its free version **rewrites the URL automatically**
(`janaushdhi-kendra.local` → your live domain). (UpdraftPlus free does NOT fix
the URL on a domain change, and InfinityFree has no WP-CLI to fix it manually —
so All-in-One is the correct free tool here.)

### 12a. Export from LocalWP
1. In the LocalWP site → Plugins → Add New → install **All-in-One WP Migration**.
2. **All-in-One WP Migration → Export → Export to → File.**
   - *(Optional but recommended for the domain change)* open **Advanced /
     Find & Replace**, set **Find** = `janaushdhi-kendra.local`, **Replace with**
     = your live URL (e.g. `janaushadhi-wordpress.oriz.in` or the `.rf.gd` one).
     On import it rewrites URLs either way, but setting it here is cleaner.
3. Download the `.wpress` file.

> If the site is large, All-in-One free is limited by the host's PHP upload size,
> not by the plugin. This catalog is small (text products, no images) so it's
> well within limits.

### 12b. Create the InfinityFree site
1. **infinityfree.com → Sign Up** (email + password, no card).
2. **Create Account** → pick a subdomain (e.g. `janaushdhi.rf.gd`) or plan to
   attach `janaushadhi-wordpress.oriz.in` (12e). Wait ~5 min to activate.
3. **Control Panel → Softaculous Apps Installer → WordPress → Install.** Set an
   admin user/pass → WRITE THEM DOWN.
4. Log in at `your-site/wp-admin`.

### 12c. Import
1. On InfinityFree WP → Plugins → Add New → install **All-in-One WP Migration**.
2. **All-in-One WP Migration → Import → Import from → File** → choose the
   `.wpress` from 12a → confirm overwrite.
3. It restores DB + files and **rewrites the URL to the InfinityFree domain**.
   When done, it prompts you to **re-save Permalinks twice** — do it
   (Settings → Permalinks → Save).
4. Log in again (your LocalWP admin credentials came across in the migration).

### 12c-fix — if import fails ("file too big" / upload limit)
All-in-One WP Migration **free** caps *import* at the host's PHP upload limit,
and InfinityFree's is low (~10 MB effective). If your `.wpress` is bigger, the
import upload fails. Two **free** fixes (no paid "Unlimited" extension):

- **Option 1 — raise the PHP upload limit.** InfinityFree Control Panel → **PHP
  Config / PHP Settings** → set `upload_max_filesize` and `post_max_size` higher
  (e.g. 128M) → save → retry the Import.
- **Option 2 — drop the file in via file manager (no upload limit).** Control
  Panel → **Online File Manager** → go to
  `htdocs/wp-content/ai1wm-backups/` (create `ai1wm-backups` if missing) →
  **upload** the `.wpress` there. Back in WP → All-in-One WP Migration →
  **Backups** tab → your file appears → click **Restore**. This bypasses the
  browser upload limit entirely.

Only if both fail is the paid extension needed — rare for this small catalog.

### 12d. Verify live
Home, /shop, a product page, /cart, /my-account load on the live URL. Re-test a
COD + Razorpay test order.

### 12e. Custom domain (optional)
You own `oriz.in`. InfinityFree → **Addon/Custom Domain** → add
`janaushadhi-wordpress.oriz.in`, then in **Cloudflare DNS** add a **CNAME**
`janaushadhi-wordpress` → the InfinityFree target shown. Free SSL via the
InfinityFree panel (Let's Encrypt). If the domain changes after import, re-run a
Find & Replace (12a) or set the Site URL in Settings → General.

### 12f. Protect it (InfinityFree deletes low-traffic sites)
InfinityFree suspends sites with **<5 hits/month**, then deletes after 30–60
days. Two safety nets:
- **Backup:** keep the `.wpress` export (and/or re-export after changes). If the
  site is ever deleted: new InfinityFree account → 12b → 12c (re-import) → back
  in minutes.
- **Keep-alive:** a free scheduled ping (e.g. an uptime monitor or a cron hitting
  the URL every couple of days) keeps it above the inactivity threshold.

### 12g. Go live
- Confirm the pre-launch **SEO** (Step 9) + **performance** (Step 10) checklists.
- Switch Razorpay to **Live** keys (Step 7) only after a successful live test.

---

# Repo deliverables (all committed here)

- `BUILD-COMPLETE.md` — this guide.
- `theme/` + `janaushadhi-child.zip` — installable Astra child theme.
- `import/products.csv` + `import/chunks/*` — catalog (full + 5 chunks).
- `import/build_products_csv.py` — regenerate the full CSV from source.
- `scripts/split-products-csv.py` — regenerate the chunks.

# Backend portability note

This is a config/theme/CSV deliverable, not app code — the "backend-portable"
rule does NOT apply; WordPress owns its own MySQL via WooCommerce. Parity with the sibling storefronts (astro/nextjs/laravel) is via the
shared `products.csv`, not a shared DB.
