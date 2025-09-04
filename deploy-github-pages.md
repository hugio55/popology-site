# Quick GitHub Pages Deployment

## Method 1: GitHub Pages (Instant & Free)

### Steps:
1. Create a new GitHub repository
2. Push your code
3. Enable GitHub Pages
4. Access from anywhere

### Commands to set it up:

```bash
# Initialize git (if not already)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - Popology site"

# Create a new repo on GitHub (via GitHub CLI)
gh repo create popology-test --public --source=. --remote=origin --push

# Or if you already created a repo on GitHub:
git remote add origin https://github.com/YOUR_USERNAME/popology-test.git
git branch -M main
git push -u origin main
```

### Enable GitHub Pages:
1. Go to your repo on GitHub
2. Settings → Pages
3. Source: Deploy from branch
4. Branch: main, folder: / (root)
5. Save

Your site will be available at:
`https://YOUR_USERNAME.github.io/popology-test/`

## Method 2: GitHub Codespaces (With Live Preview)

1. Push to GitHub
2. Open repo
3. Press `.` (period key) - opens github.dev
4. Or click "Code" → "Codespaces" → "Create codespace"
5. In terminal: `python -m http.server 8000`
6. It auto-forwards the port with a public URL

## Method 3: Using Raw GitHub URLs (Quick Test)

For quick testing without deployment:
1. Push to GitHub
2. Use: `https://raw.githack.com/YOUR_USERNAME/REPO_NAME/main/index.html`
   Or: `https://htmlpreview.github.io/?https://github.com/YOUR_USERNAME/REPO_NAME/blob/main/index.html`

## Method 4: Vercel (Alternative to Netlify - Instant)

```bash
# Install Vercel CLI
npm i -g vercel

# Deploy (one command!)
vercel

# Follow prompts, get instant URL
```

## Method 5: Surge.sh (Super Simple)

```bash
# Install and deploy in one line
npx surge --domain my-popology-test.surge.sh
```

## Method 6: GitHub + ngrok (For Local Testing)

Keep your local server running and expose it:
```bash
# Install ngrok
# Windows: choco install ngrok
# Mac: brew install ngrok

# Expose your local server
ngrok http 8000

# Get a public URL like: https://abc123.ngrok.io
```