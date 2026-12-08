# Deployment Guide

Complete instructions for launching your portfolio website online.

---

## 🚀 Option 1: GitHub Pages (Recommended - Free & Easy)

### Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: **`cohenrussell.github.io`** (must be exact format)
3. Description: "Visual Communication Designer Portfolio"
4. Choose "Public"
5. Click "Create repository"

### Step 2: Upload Files to GitHub

**Using GitHub Desktop (Easiest):**

1. Download & install [GitHub Desktop](https://desktop.github.com/)
2. Click "Clone a repository"
3. Select your new `cohenrussell.github.io` repository
4. Choose local path: `/Users/cohenrussell/Documents/Portfolio0`
5. Copy all portfolio files into this folder
6. GitHub Desktop will show changes
7. Commit: "Initial portfolio commit"
8. Click "Push origin"

**Using Command Line:**

```bash
cd /Users/cohenrussell/Documents/Portfolio0
git init
git add .
git commit -m "Initial portfolio commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/cohenrussell.github.io.git
git push -u origin main
```

### Step 3: Verify Deployment

1. Wait 1-2 minutes for GitHub Pages to build
2. Visit: https://cohenrussell.github.io
3. Your portfolio is now live!

**Note:** Every time you push changes to GitHub, the site updates automatically.

---

## 🚀 Option 2: Custom Domain with GitHub Pages

### Add Custom Domain

1. Go to your repository settings on GitHub
2. Scroll to "Pages" section
3. Under "Custom domain", enter: `cohenrussell.com` (or your domain)
4. Click "Save"

### Configure Domain Provider

**If using GoDaddy, Namecheap, etc.:**

1. Log into your domain registrar
2. Find DNS settings
3. Add these records:

```
Type: A
Name: @
Value: 185.199.108.153

Type: A
Name: @
Value: 185.199.109.153

Type: A
Name: @
Value: 185.199.110.153

Type: A
Name: @
Value: 185.199.111.153

Type: CNAME
Name: www
Value: cohenrussell.github.io
```

4. Wait 24-48 hours for DNS to propagate
5. Your custom domain now points to your GitHub Pages site

---

## 🚀 Option 3: Netlify Hosting (Alternative - Free)

### Step 1: Connect GitHub Repository

1. Go to https://app.netlify.com/
2. Sign up with GitHub
3. Click "New site from Git"
4. Select GitHub, choose your portfolio repository
5. Build settings:
   - Build command: (leave blank)
   - Publish directory: (leave blank)
6. Click "Deploy site"

### Step 2: Configure Site Name

1. Click "Site settings"
2. Under "Site details", click "Change site name"
3. Enter: `cohenrussell` (creates cohenrussell.netlify.app)
4. Save

### Step 3: Optional - Add Custom Domain

1. Click "Domain management"
2. Add custom domain
3. Configure DNS records (similar to GitHub Pages)
4. Done!

---

## 🚀 Option 4: Traditional Web Hosting (cPanel/FTP)

### Step 1: Purchase Hosting

Recommended hosts:
- Bluehost
- SiteGround
- HostGator
- DreamHost

### Step 2: Connect via FTP

1. Get FTP credentials from hosting provider
2. Download FTP client:
   - Cyberduck (Mac, free)
   - FileZilla (Windows/Mac, free)
   - Transmit (Mac, paid)

3. Connect to server with FTP credentials
4. Navigate to public_html/ or www/ folder
5. Upload all portfolio files maintaining folder structure:
   ```
   public_html/
   ├── index.html
   ├── about.html
   ├── projects/
   ├── css/
   ├── js/
   └── assets/
   ```

### Step 3: Verify

Visit your domain: `cohenrussell.com`

---

## 📋 Pre-Deployment Checklist

Before going live, verify everything:

**Content:**
- [ ] All project descriptions accurate
- [ ] About page completed and customized
- [ ] Contact information correct
- [ ] Resume PDF linked and accessible
- [ ] Social media links working

**Images:**
- [ ] All 44 placeholder images replaced
- [ ] All images optimized (< 200KB each)
- [ ] Homepage images displaying correctly
- [ ] Project images at correct sizes
- [ ] About page portrait included

**Links:**
- [ ] All internal links working
- [ ] Project carousel navigation working
- [ ] Back-to-index links working
- [ ] External links (Instagram, email, etc.) working
- [ ] Resume PDF link working

**Responsive Design:**
- [ ] Tested on desktop (1920px)
- [ ] Tested on tablet (768px)
- [ ] Tested on mobile (375px)
- [ ] Typography readable at all sizes
- [ ] Images don't overflow
- [ ] Navigation accessible

**Browser Testing:**
- [ ] Chrome (desktop & mobile)
- [ ] Firefox (desktop)
- [ ] Safari (desktop & mobile)
- [ ] Edge (desktop)

**Performance:**
- [ ] Page loads in < 3 seconds
- [ ] Images load efficiently
- [ ] Hover animations smooth (60 FPS)
- [ ] No console errors
- [ ] All JavaScript working

**Accessibility:**
- [ ] Alt text on all images
- [ ] Keyboard navigation working
- [ ] Focus states visible
- [ ] Color contrast adequate
- [ ] Skip-to-content link working
- [ ] Screen reader compatible

---

## 🔧 Post-Deployment Updates

### Update Homepage Images

To swap images:
1. Replace SVG/image files in `assets/images/`
2. Keep the same filename
3. GitHub/Netlify auto-deploys

### Update Project Content

1. Edit HTML file in projects folder
2. Commit changes to GitHub
3. Site updates within minutes

### Check Site Status

**GitHub Pages:**
- Status: https://www.githubstatus.com
- Monitor: Repository Actions tab

**Netlify:**
- Status: https://www.netlify.com
- Monitor: Deploys section

---

## 🛡️ Security Best Practices

### Keep It Safe

1. **Enable HTTPS** (automatic with GitHub Pages & Netlify)
2. **Don't commit secrets** (passwords, API keys, etc.)
3. **Keep dependencies minimal** (you have none!)
4. **Regular backups** (commit to Git)
5. **Monitor changes** (GitHub tracks all edits)

### Git Best Practices

```bash
# Before uploading, verify your changes
git status

# See what changed
git diff

# Commit with descriptive message
git commit -m "Update project descriptions"

# Push to live
git push origin main
```

---

## 📊 Analytics & Tracking (Optional)

### Add Google Analytics

1. Go to https://analytics.google.com
2. Create new property for your domain
3. Copy tracking code
4. Add to `<head>` section of all HTML files:

```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-XXXXXXXXXX"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'G-XXXXXXXXXX');
</script>
```

### Track Visits

1. Check Google Analytics Dashboard
2. See traffic sources, user behavior, etc.
3. Identify popular projects

---

## 🆘 Troubleshooting Deployment

### Site Not Showing

**GitHub Pages:**
- Wait 2-5 minutes for build to complete
- Check "Actions" tab for build status
- Verify repository is public
- Check Settings > Pages is enabled

**Netlify:**
- Check "Deploys" for failed builds
- Verify files uploaded correctly
- Check build logs for errors

### Images Not Showing

- Verify files uploaded to correct folders
- Check file paths in HTML are relative
- Confirm image file extensions match
- Check file naming conventions (no spaces)

### CSS/JavaScript Not Working

- Verify `css/` and `js/` folders created
- Check file paths are relative
- Ensure files aren't being minified incorrectly
- Clear browser cache (hard refresh)

### Domain Not Working

- Wait 24-48 hours for DNS to propagate
- Verify DNS records added correctly
- Check domain registrar settings
- Use online DNS checker: https://whatsmydns.net/

---

## 📈 Optimization Tips

### Faster Loading

1. **Compress images:**
   - Target: 50-150KB per image
   - Use: TinyPNG, ImageOptim, Squoosh

2. **Use modern formats:**
   - WebP with JPG fallback
   - 30% smaller than JPG

3. **Lazy load images:**
   - Add `loading="lazy"` to img tags
   - Prevents loading off-screen images

4. **Minify CSS/JS:**
   - Only if deploying to production
   - Use: cssnano, Terser, or online tools

### Better SEO

1. **Update meta descriptions** in HTML
2. **Add descriptive alt text** (already done)
3. **Create sitemap.xml** (optional)
4. **Submit to Google Search Console**

```html
<meta name="description" content="Cohen Russell — Multidisciplinary visual communication designer...">
```

---

## 🎯 Maintenance Checklist

### Daily/Weekly
- [ ] Check site loads properly
- [ ] Verify all links working
- [ ] Monitor for broken images

### Monthly
- [ ] Review analytics if enabled
- [ ] Update project descriptions if needed
- [ ] Check for performance issues
- [ ] Test on new browser versions

### Quarterly
- [ ] Update portfolio with new work
- [ ] Refresh About page if needed
- [ ] Optimize images if needed
- [ ] Backup repository locally

### Annually
- [ ] Renew domain registration
- [ ] Review and update design if desired
- [ ] Audit accessibility compliance
- [ ] Plan major updates

---

## 📞 Getting Help

### GitHub Pages Support
- Docs: https://docs.github.com/pages
- Help: https://github.community
- Status: https://www.githubstatus.com

### Netlify Support
- Docs: https://docs.netlify.com
- Community: https://github.com/netlify
- Status: https://www.netlify.com

### Web Hosting Support
- Contact your hosting provider
- Check their documentation
- Review control panel guides

---

## ✅ You're Live!

Congratulations! Your portfolio website is now live and accessible to the world.

**Next Steps:**
1. Share your URL with potential employers/clients
2. Add link to LinkedIn, resume, etc.
3. Start showcasing your work
4. Update with new projects as you complete them

---

**Remember:** With Git and GitHub Pages, updating your portfolio is as simple as:
1. Make changes locally
2. Commit to Git
3. Push to GitHub
4. Your site updates automatically!

**Happy deploying!** 🚀
