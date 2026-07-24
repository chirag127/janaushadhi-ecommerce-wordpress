#!/usr/bin/env bash
# smoke.sh — lint all theme PHP files + validate the theme zip structure.
# Usage: bash scripts/smoke.sh
# Exit 0 = all checks pass.  Non-zero = failure (safe for CI).

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
THEME_DIR="$REPO_ROOT/theme"
ZIP_FILE="$REPO_ROOT/janaushadhi-child.zip"

PASS=0
FAIL=0

log_ok()   { echo "[OK]  $*"; }
log_fail() { echo "[FAIL] $*"; FAIL=$(( FAIL + 1 )); }

# ── 1. PHP syntax lint ────────────────────────────────────────────────────────
echo "=== PHP syntax lint ==="
if ! command -v php &>/dev/null; then
    echo "[SKIP] php not found — skipping lint"
else
    while IFS= read -r -d '' f; do
        if php -l "$f" &>/dev/null; then
            log_ok "$f"
            PASS=$(( PASS + 1 ))
        else
            php -l "$f" || true
            log_fail "$f"
        fi
    done < <(find "$THEME_DIR" -name "*.php" -print0)
fi

# ── 2. Required theme files ───────────────────────────────────────────────────
echo ""
echo "=== Required theme files ==="
REQUIRED=(
    "theme/style.css"
    "theme/functions.php"
    "theme/woocommerce/product-searchform.php"
    "theme/images/placeholder.svg"
)
for rel in "${REQUIRED[@]}"; do
    f="$REPO_ROOT/$rel"
    if [ -f "$f" ]; then
        log_ok "$rel present"
        PASS=$(( PASS + 1 ))
    else
        log_fail "$rel MISSING"
    fi
done

# ── 3. style.css header fields ───────────────────────────────────────────────
echo ""
echo "=== style.css theme header ==="
STYLE="$THEME_DIR/style.css"
for field in "Theme Name:" "Template:" "Version:"; do
    if grep -q "$field" "$STYLE"; then
        log_ok "style.css has '$field'"
        PASS=$(( PASS + 1 ))
    else
        log_fail "style.css missing '$field'"
    fi
done

# ── 4. Template must be 'astra' (child-theme integrity) ──────────────────────
echo ""
echo "=== Child-theme parent check ==="
if grep -q "Template:.*astra" "$STYLE"; then
    log_ok "Template is astra"
    PASS=$(( PASS + 1 ))
else
    log_fail "Template field is not 'astra'"
fi

# ── 5. functions.php must register WooCommerce placeholder filter ─────────────
echo ""
echo "=== WooCommerce placeholder filter ==="
if grep -q "woocommerce_placeholder_img_src" "$THEME_DIR/functions.php"; then
    log_ok "woocommerce_placeholder_img_src filter registered"
    PASS=$(( PASS + 1 ))
else
    log_fail "woocommerce_placeholder_img_src filter NOT found in functions.php"
fi
if grep -q "woocommerce_placeholder_img\b" "$THEME_DIR/functions.php"; then
    log_ok "woocommerce_placeholder_img filter registered"
    PASS=$(( PASS + 1 ))
else
    log_fail "woocommerce_placeholder_img filter NOT found in functions.php"
fi

# ── 6. placeholder.svg is a valid SVG (not empty, has <svg tag) ──────────────
echo ""
echo "=== Placeholder image ==="
SVG="$THEME_DIR/images/placeholder.svg"
if [ -f "$SVG" ] && grep -q "<svg" "$SVG"; then
    log_ok "placeholder.svg exists and contains <svg"
    PASS=$(( PASS + 1 ))
else
    log_fail "placeholder.svg missing or invalid"
fi

# ── 7. Theme zip integrity ────────────────────────────────────────────────────
echo ""
echo "=== Theme zip ==="
if [ ! -f "$ZIP_FILE" ]; then
    echo "[SKIP] janaushadhi-child.zip not found — skipping zip checks"
else
    if command -v unzip &>/dev/null; then
        if unzip -t "$ZIP_FILE" &>/dev/null; then
            log_ok "janaushadhi-child.zip is valid"
            PASS=$(( PASS + 1 ))
            # Check that style.css is inside the zip
            if unzip -l "$ZIP_FILE" | grep -q "style\.css"; then
                log_ok "zip contains style.css"
                PASS=$(( PASS + 1 ))
            else
                log_fail "zip does NOT contain style.css"
            fi
        else
            log_fail "janaushadhi-child.zip is corrupt"
        fi
    else
        echo "[SKIP] unzip not available — skipping zip integrity check"
    fi
fi

# ── 8. No hardcoded secrets ───────────────────────────────────────────────────
echo ""
echo "=== Secret scan ==="
SECRET_PATTERNS=(
    "rzp_live_"
    "AAAA[A-Za-z0-9_-]\{20\}"
    "sk_live_"
    "password\s*=\s*['\"][^'\"]\{6,\}"
)
SECRET_FOUND=0
while IFS= read -r -d '' f; do
    for pattern in "${SECRET_PATTERNS[@]}"; do
        if grep -qE "$pattern" "$f" 2>/dev/null; then
            log_fail "Possible secret in $f (pattern: $pattern)"
            SECRET_FOUND=1
        fi
    done
done < <(find "$THEME_DIR" -name "*.php" -o -name "*.css" -o -name "*.js" | tr '\n' '\0')
if [ "$SECRET_FOUND" -eq 0 ]; then
    log_ok "No hardcoded secrets found in theme files"
    PASS=$(( PASS + 1 ))
fi

# ── Summary ───────────────────────────────────────────────────────────────────
echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="
[ "$FAIL" -eq 0 ]
