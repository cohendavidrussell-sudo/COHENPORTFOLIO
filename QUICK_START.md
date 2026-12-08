# 🚀 Quick Start Guide

## Launching the Website Locally

### Option 1: Python (Easiest)
```bash
cd /Users/cohenrussell/Documents/Portfolio0
python3 -m http.server 8000
```
Then open: **http://localhost:8000**

### Option 2: Node.js
```bash
cd /Users/cohenrussell/Documents/Portfolio0
npx http-server
```
Then open: **http://localhost:8080** (or as indicated)

### Option 3: Use VS Code Live Server
1. Install the "Live Server" extension in VS Code
2. Right-click on `index.html`
3. Select "Open with Live Server"

---

## ✏️ Customizing Your Portfolio

### STEP 1: Replace Placeholder Images

All placeholder images are **SVG files** in `assets/images/`. Replace them with your actual work:

**Homepage Images** (5 total):
```
assets/images/
├── lichen/lichen-homepage.svg          → Your best editorial work
├── parasite/parasite-homepage.svg      → Your best web/digital work
├── vitality/vitality-homepage.svg      → Your best brand work
├── design-collective/design-collective-homepage.svg → Your best systems work
└── personal/personal-homepage-01.svg   → Your experimental work
```

**Project Page Images:**
Each project folder contains 6-7 images. Replace each SVG with your actual project images.

**About Page Image:**
```
assets/images/portrait.svg  → Replace with your photo (600x800px recommended)
```

---

### STEP 2: Update Project Information

Edit each project HTML file with your actual content:

**lichen.html** (Editorial Design Example)
- Change project title
- Update year, discipline, role
- Write your project description
- Add your project goals and outcomes
- Update project narrative

**projects/parasite.html, vitality.html, design-collective.html, personal.html**
- Follow the same process for each project
- Customize the meta information
- Write compelling project descriptions
- Add your process and outcomes

---

### STEP 3: Update About Page

Edit `about.html`:
```html
<p>Cohen Russell is a...</p>  <!-- Update your bio -->
```

Add your actual disciplines, experience, and contact info:
```html
<a href="mailto:your.email@example.com">Email</a>
<a href="https://instagram.com/yourhandle">Instagram</a>
<a href="resume.pdf">Resume PDF</a>
```

---

### STEP 4: Customize Colors (Optional)

Edit `css/style.css` to change the color scheme:
```css
:root {
  --color-black: #000000;      /* Change black */
  --color-grey: #808080;       /* Change grey */
  --color-off-white: #F2F2F0;  /* Change off-white */
}
```

---

### STEP 5: Adjust Typography (Optional)

Modify font sizes and spacing in `css/style.css`:
```css
h1 {
  font-size: clamp(2.5rem, 8vw, 5rem);  /* Adjust heading sizes */
}

:root {
  --spacing-lg: 32px;  /* Adjust spacing scale */
}
```

---

## 🖼️ Image Optimization Tips

Before uploading images to your site:

1. **Resize to recommended dimensions** (see README.md)
2. **Compress for web:**
   - JPG: Use ImageOptim, TinyJPG, or Squoosh
   - PNG: Use Pngquant or TinyPNG
   - WebP: Use Squoosh for modern compression

3. **Keep file sizes reasonable:**
   - Homepage images: 50-200KB each
   - Project images: 100-300KB each
   - Target total site size: <5MB

4. **Use SVG for graphics/illustrations** (scales perfectly)

---

## 🔗 Important File Paths

Remember: All paths should be **relative**:

**From homepage (`index.html`):**
```html
<img src="assets/images/lichen/lichen-homepage.svg">
<a href="projects/lichen.html">
<link href="css/style.css">
```

**From project pages (`projects/lichen.html`):**
```html
<img src="../assets/images/lichen/lichen-01-hero.svg">
<a href="../index.html">
<link href="../css/style.css">
```

**From about page (`about.html`):**
```html
<img src="assets/images/portrait.svg">
<link href="css/style.css">
```

---

## 📤 Deploying to GitHub Pages

1. **Create GitHub repository:** `cohenrussell.github.io`

2. **Copy all files to repo:**
   ```bash
   cd portfolio
   git init
   git add .
   git commit -m "Initial portfolio commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/cohenrussell.github.io.git
   git push -u origin main
   ```

3. **Enable GitHub Pages** (usually automatic for `.github.io` repos)

4. **Your site is live at:** `https://cohenrussell.github.io`

---

## ✅ Testing Checklist

Before launching publicly:

- [ ] All images replaced with your work
- [ ] All project content updated
- [ ] About page customized with your info
- [ ] Contact links working (email, Instagram, resume)
- [ ] All internal links working
- [ ] Project carousel navigation works (Previous/Next)
- [ ] Homepage hover effects working
- [ ] Mobile responsiveness tested (try at 375px, 768px, 1200px)
- [ ] All text proofread for typos
- [ ] Images loading properly and sized correctly
- [ ] Navigation highlighting current page correctly

---

## 🎨 Design Customization Ideas

**Want to make it even more unique?**

1. **Add custom fonts** to `assets/fonts/`
   - Update `@font-face` in `css/style.css`

2. **Change hover effects** in `css/style.css`
   - Modify brightness, scale, or animation duration

3. **Add project videos** in `assets/videos/`
   - Add `<video>` tags to project pages

4. **Customize animations** in `js/main.js`
   - Modify scroll animations and transitions

5. **Adjust grid layout** in `css/style.css`
   - Change column spans for different asymmetry

6. **Add dark mode** (advanced)
   - Create alternate CSS with dark colors
   - Add toggle script in JavaScript

---

## 🐛 Troubleshooting

**Images not showing?**
- Check file paths (use `../` to go up directories)
- Verify image file extensions match (`.svg`, `.jpg`, `.png`)
- Check browser console for 404 errors

**Links not working?**
- Verify relative paths from each file
- Check `.html` extensions
- Test on local server (some paths don't work with `file://`)

**Layout looks broken on mobile?**
- Refresh browser (clear cache with Cmd+Shift+R on Mac)
- Check viewport meta tag in HTML head
- Test in browser's device emulation mode

**Hover effects not working?**
- Check that JavaScript is enabled
- Verify `js/main.js` is loading correctly
- Check browser console for JavaScript errors

---

## 📞 Support Resources

- **CSS Grid:** https://css-tricks.com/snippets/css/complete-guide-grid/
- **Responsive Design:** https://web.dev/responsive-web-design-basics/
- **Web Accessibility:** https://www.w3.org/WAI/WCAG21/quickref/
- **GitHub Pages:** https://docs.github.com/en/pages

---

## 🎯 Next Steps

1. ✅ Gather all your design work images
2. ✅ Optimize images for web
3. ✅ Replace placeholders in `assets/images/`
4. ✅ Update project descriptions in HTML
5. ✅ Customize About page
6. ✅ Test thoroughly on different devices
7. ✅ Deploy to GitHub Pages or your own server
8. ✅ Share your beautiful portfolio! 🎉

---

**Questions or issues?** Check `README.md` for detailed documentation.

Happy designing! 🎨
