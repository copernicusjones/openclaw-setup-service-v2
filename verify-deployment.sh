#!/bin/bash
# OpenClaw Setup Verification Script
# Run this after any changes to verify deployment

echo "=== OpenClaw Setup Verification ==="

# Check if public directory exists
if [ -d "public" ]; then
    echo "[OK] Public directory exists"
else
    echo "[FAIL] Public directory missing"
    exit 1
fi

# Check for key files
for file in index.html guides.html blog.html; do
    if [ -f "public/$file" ]; then
        echo "[OK] $file exists"
    else
        echo "[WARN] $file missing"
    fi
done

echo ""
echo "=== Manual Checks ==="
echo "1. Visit: https://jadkins333.github.io/openclaw-setup-service-v2/"
echo "2. Visit: https://jadkins333.github.io/openclaw-setup-service-v2/guides.html"
echo "3. Visit: https://jadkins333.github.io/openclaw-setup-service-v2/blog.html"
echo "4. Verify Stripe payment links in incognito"
echo "5. Test post-purchase email delivery flow"
