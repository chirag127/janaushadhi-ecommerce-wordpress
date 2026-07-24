# AGENTS.md

## Backend

WordPress runs on **MySQL** via WooCommerce. There is no separate BaaS (no InsForge, no Neon, no Supabase). The database is managed by the WordPress host (InfinityFree/LocalWP/Wasmer). Do not attempt to add or wire any external Postgres backend to this repo.

## Payments

Razorpay for WooCommerce (INR). Keys are entered in WP Admin only — never committed to git.

## What lives in this repo

- `theme/` + `janaushadhi-child.zip` — Astra child theme (config/code).
- `import/` — WooCommerce product-import CSVs (2,439 medicines, 62 categories).
- `docs/` — per-topic runbooks (deploy, Razorpay, SEO, performance, WooCommerce settings).
- `scripts/` — CSV-split helper.
- `BUILD-COMPLETE.md` / `SITE.md` / `README.md` — master build guides.

Do not touch theme code, import CSVs, or `janaushadhi-child.zip` unless the task explicitly targets them.
