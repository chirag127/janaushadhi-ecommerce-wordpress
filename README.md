# Jan Aushadhi Generic Medicines — WordPress / WooCommerce Store

> **🔗 Live:** _(pending deploy — will be `https://janaushadhi-wordpress.oriz.in`,
> hosted on InfinityFree; see [`BUILD-COMPLETE.md`](./BUILD-COMPLETE.md) Step 12)_

A production-ready **WordPress + WooCommerce + Elementor** e-commerce site for
selling generic medicines under the Pradhan Mantri Bhartiya Janaushadhi
Pariyojana (PMBJP). This repo is a **theme + catalog + build-guide** deliverable —
you stand the site up by installing WordPress and applying the config, not by
compiling code.

- **Catalog:** 2,439 generic medicines across **62 categories** under one
  `Medicines` parent.
- **Currency:** Indian Rupee (₹, INR). **Region:** India.
- **Payments:** Razorpay (test mode) + Cash on Delivery.

---

## 👉 Build it: [`BUILD-COMPLETE.md`](./BUILD-COMPLETE.md)

**One self-contained guide, every step inline** — host + WordPress install,
theme, all plugins, WooCommerce settings, category structure, the chunked
2,439-product import, Razorpay + COD, Elementor pages (home + About/Contact/FAQ),
SEO, performance, custom domain, and go-live. Nothing else to open.

---

## Repository structure

```
janaushadhi-ecommerce-wordpress/
├── BUILD-COMPLETE.md          <- THE complete build guide (start here)
├── README.md                  <- this file
├── LICENSE                    <- MIT
├── .env.example               <- placeholder Razorpay key names (never real keys)
├── theme/                     <- installable Astra child theme
│   ├── style.css              <- design tokens + WooCommerce/pharmacy styles + dark mode
│   ├── functions.php          <- enqueue, WooCommerce support, INR symbol, dark-mode toggle
│   ├── woocommerce/product-searchform.php  <- branded search override
│   └── README.md              <- theme install notes
├── janaushadhi-child.zip      <- the theme, zipped ready to upload in WP admin
├── import/
│   ├── products.csv           <- 2,439 WooCommerce-importable products
│   ├── chunks/products-01..05.csv  <- 5×~500-row chunks (free hosts time out on the full file)
│   ├── build_products_csv.py  <- regenerate products.csv from source meds.csv
│   └── README.md              <- import steps + category mapping
└── scripts/
    └── split-products-csv.py  <- regenerate the 5 chunks
```

---

## Quick reference (full detail in BUILD-COMPLETE.md)

1. **Host + WordPress** — free MySQL host (InfinityFree) or any WP host.
2. **Theme** — install Astra, then upload `janaushadhi-child.zip` → activate.
3. **Plugins** — WooCommerce, Elementor, Rank Math, Razorpay, TI Wishlist, PDF
   Invoices, a caching plugin, Cloudflare (+ recommended: image optimizer,
   Wordfence, UpdraftPlus, contact form, FiboSearch).
4. **WooCommerce** — INR, India, GST tax classes, shipping, checkout, accounts.
5. **Import catalog** — Products → Import the 5 `import/chunks/*.csv` in order.
6. **Pages** — Elementor home (11 sections) + About/Contact/FAQ.
7. **Payments** — Razorpay test keys + COD; test an order end to end.
8. **SEO + performance + custom domain** — Rank Math, Cloudflare/caching,
   `janaushadhi-wordpress.oriz.in`.

> **Never commit API keys.** Razorpay keys are entered in WP admin only;
> `.env.example` lists names as placeholders.

---

## Regenerate the product CSV / chunks

```bash
python import/build_products_csv.py     # full products.csv from source meds.csv
python scripts/split-products-csv.py    # re-split into import/chunks/products-01..05.csv
```

## Notes
- WooCommerce uses its own WordPress MySQL database (standard WP) — no external
  Postgres/BaaS. Catalog parity with the sibling storefronts (astro/nextjs/
  laravel) is via `import/products.csv`.
- Product images aren't in the source data; add a placeholder or image URLs later
  (see `import/README.md`).
- Verify current **GST** rates for medicines with a tax professional before launch.
