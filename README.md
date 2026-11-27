# janaushadhi-wordpress

> Jan Aushadhi generic-medicine store — WordPress + WooCommerce theme, catalog, and complete build guide.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=flat)](./LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/chirag127/janaushadhi-ecommerce-wordpress?style=flat)](https://github.com/chirag127/janaushadhi-ecommerce-wordpress/stargazers)
[![Last commit](https://img.shields.io/github/last-commit/chirag127/janaushadhi-ecommerce-wordpress?style=flat)](https://github.com/chirag127/janaushadhi-ecommerce-wordpress/commits/main)
[![Test](https://github.com/chirag127/janaushadhi-ecommerce-wordpress/actions/workflows/test.yml/badge.svg)](https://github.com/chirag127/janaushadhi-ecommerce-wordpress/actions/workflows/test.yml)
[![WordPress](https://img.shields.io/badge/WordPress-WooCommerce-21759B?style=flat&logo=wordpress&logoColor=white)](https://woocommerce.com)

## What it is / why it exists

A production-ready **WordPress + WooCommerce + Elementor** e-commerce site for selling generic medicines under the Pradhan Mantri Bhartiya Janaushadhi Pariyojana (PMBJP). Unlike the sibling code repos, this is a **theme + catalog + build-guide** deliverable: you stand the site up by installing WordPress and applying the config, not by compiling code. It ships an installable Astra child theme, a ready-to-import catalog of **2,439 medicines across 62 categories**, helper scripts to regenerate that catalog, and one self-contained guide ([`BUILD-COMPLETE.md`](./BUILD-COMPLETE.md)) that takes a store from zero to live on free hosting.

**Repo:** https://github.com/chirag127/janaushadhi-ecommerce-wordpress · **Live:** pending deploy (planned `https://janaushadhi-wordpress.oriz.in`, self-hosted WordPress — see `BUILD-COMPLETE.md` Step 12)

⭐ If this is useful, please star the repo — it helps others find it.

## Setup flow

```mermaid
flowchart TD
    H[InfinityFree / any WP host] --> WP[Install WordPress]
    WP --> TH[Install Astra + upload\njanaushadhi-child.zip]
    TH --> PL[Install plugins:\nWooCommerce, Elementor, Razorpay,\nRank Math, TI Wishlist ...]
    PL --> WC[Configure WooCommerce\nINR / India / tax / shipping]
    WC --> IMP[Import 5 chunked CSVs\nimport/chunks/products-01..05.csv]
    IMP --> PG[Build Elementor pages\nhome + About/Contact/FAQ]
    PG --> PAY[Razorpay test keys + COD]
    PAY --> GO[SEO + caching + custom domain\ngo live]
```

## Features

- **Catalog:** 2,439 generic medicines across 62 categories under one `Medicines` parent (INR / India).
- **Theme:** installable Astra child theme (`theme/` + `janaushadhi-child.zip`) with design tokens, WooCommerce/pharmacy styles, INR currency symbol, a branded product search override, and a dark-mode toggle.
- **Payments:** Razorpay (test mode) + Cash on Delivery.
- **Build guide:** `BUILD-COMPLETE.md` — every step inline (host, WordPress, theme, plugins, WooCommerce settings, chunked import, payments, Elementor pages, SEO, performance, custom domain, go-live).
- **Catalog tooling:** Python scripts to regenerate `products.csv` and the 5 import chunks from the source medicine data.

## Tech stack

| Layer | Choice |
|---|---|
| Platform | WordPress + WooCommerce |
| Theme | Astra + Jan Aushadhi child theme (PHP, CSS) |
| Page builder | Elementor |
| Database | WordPress MySQL (standard WP — no external Postgres/BaaS) |
| Payments | Razorpay + COD |
| Catalog tooling | Python (CSV generation / splitting) |
| Host | InfinityFree (free MySQL WordPress host) or any WP host |

## Repository structure

```
janaushadhi-wordpress/
├── BUILD-COMPLETE.md          # THE complete build guide — start here
├── LICENSE                    # MIT
├── .env.example               # placeholder Razorpay key NAMES (never real keys)
├── theme/                     # installable Astra child theme
│   ├── style.css              # design tokens + WooCommerce/pharmacy styles + dark mode
│   ├── functions.php          # enqueue, WooCommerce support, INR symbol, dark-mode toggle
│   ├── woocommerce/product-searchform.php   # branded search override
│   └── images/placeholder.svg
├── janaushadhi-child.zip      # the theme, zipped ready to upload in WP admin
├── import/
│   ├── products.csv           # 2,439 WooCommerce-importable products
│   ├── chunks/products-01..05.csv   # 5×~500-row chunks (free hosts time out on the full file)
│   └── build_products_csv.py  # regenerate products.csv from source meds.csv
└── scripts/
    ├── split-products-csv.py  # regenerate the 5 chunks
    └── smoke.sh               # smoke checks
```

## Quick start

There is no npm/compile step — you build the store in WordPress. Full detail is in [`BUILD-COMPLETE.md`](./BUILD-COMPLETE.md); the short version:

1. **Host + WordPress** — free MySQL host (InfinityFree) or any WP host; install WordPress.
2. **Theme** — install Astra, then upload `janaushadhi-child.zip` → activate.
3. **Plugins** — WooCommerce, Elementor, Rank Math, Razorpay, TI Wishlist, PDF Invoices, caching, Cloudflare.
4. **WooCommerce** — INR, India, GST tax classes, shipping, checkout, accounts.
5. **Import catalog** — Products → Import the 5 `import/chunks/*.csv` in order.
6. **Pages** — Elementor home (11 sections) + About/Contact/FAQ.
7. **Payments** — Razorpay test keys + COD; test an order end to end.
8. **SEO + performance + custom domain** — Rank Math, Cloudflare/caching, custom domain.

### Regenerate the product CSV / chunks (optional, Python)

```bash
python import/build_products_csv.py     # full products.csv from source meds.csv
python scripts/split-products-csv.py    # re-split into import/chunks/products-01..05.csv
```

## Configuration

WordPress reads payment keys from the plugin's DB settings (entered in WP admin), **not** from env. `.env.example` documents the key **names** only.

| Variable | Purpose |
|---|---|
| `RAZORPAY_KEY_ID` | Razorpay API key ID (entered in WP admin) |
| `RAZORPAY_KEY_SECRET` | Razorpay API key secret (entered in WP admin) |
| `RAZORPAY_WEBHOOK_SECRET` | Razorpay webhook signing secret |

## Part of the oriz family

This is one of ~80 sites in the **oriz** family, by the same author. More at [blog.oriz.in](https://blog.oriz.in). Standing WordPress up requires a host, so the store is self-hosted (free MySQL hosts work) rather than edge/serverless like the sibling variants.

## Contributing

Issues and PRs welcome. Improvements to the build guide, theme, or catalog tooling are especially useful.

## Security

Never commit API keys — Razorpay keys live in WP admin only; `.env.example` lists names as placeholders, and `.env` is gitignored.

## Notes

- WooCommerce uses its own WordPress MySQL database (standard WP). Catalog parity with the sibling storefronts is via `import/products.csv`.
- Product images aren't in the source data; add a placeholder or image URLs later (see `import/README.md`).
- Verify current GST rates for medicines with a tax professional before launch.

## License

MIT © 2026 Chirag Singhal — see [LICENSE](./LICENSE).

## Author

Chirag Singhal · chirag@oriz.in

## Status

Build-guide complete; live deploy pending. Conventional commits are the changelog.
