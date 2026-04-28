# Deployment Instructions for OpenClaw Setup Service

## GitHub Pages Deployment

The site is configured to deploy from the `gh-pages` branch or from `/docs` or root.

### Fixing 404s on /guide/ and /blog/

The support pages in `public/guide/index.html` and `public/blog/index.html` need to be deployed.

#### Option 1: Deploy public/ to GitHub Pages

1. Copy contents of `public/` to a `docs/` directory:
   ```bash
   rm -rf docs/
   cp -r public/ docs/
   ```

2. In GitHub repo Settings > Pages:
   - Source: Deploy from `main` branch  
   - Folder: `/docs`

3. Commit and push:
   ```bash
   git add docs/
   git commit -m "deploy: support pages for /guide/ and /blog/"
   git push
   ```

#### After Deployment

Verify:
- https://jadkins333.github.io/openclaw-setup-service-v2/guide/ returns 200
- https://jadkins333.github.io/openclaw-setup-service-v2/blog/ returns 200

### Verification Script
```bash
./verify-deployment.sh
```

## Stripe Configuration

Ensure Stripe payment links in wiki/projects/openclaw-setup-kit.md are correct:
- Product: prod_UIwATIcKkqYcOw
- Prices: price_1TKKIHPZ8MUGAFmVmaDBwJTc ($29), price_1TKNaaPZ8MUGAFmVlfTzqYSE ($59), price_1TKNaiPZ8MUGAFmVB53BRej6 ($99)

## Fulfillment Automation

Post-purchase delivery should:
1. Send email to customer with download link
2. Grant access to setup kit materials
3. Create support ticket if needed
