# 🚀 Quick Start Guide

Get your portfolio running in under 5 minutes!

## ⚡ Fastest Way to View

### Option 1: Direct Open (Instant)
```bash
# Just double-click index.html in your file browser
# Or from terminal:
open index.html
```

### Option 2: Local Server (Recommended)
```bash
# Navigate to the portfolio folder
cd portfolio-website

# Run the start script
./start.sh

# Or manually with Python:
python3 -m http.server 8000

# Then open: http://localhost:8000
```

## ✅ Before You Share

**Update these 3 things in `index.html`:**

1. **Email** (appears 3 times):
   ```html
   your.email@example.com → your.actual@email.com
   ```

2. **LinkedIn** (appears 2 times):
   ```html
   https://linkedin.com/in/yourprofile → https://linkedin.com/in/your-actual-profile
   ```

3. **GitHub** (appears 2 times):
   ```html
   https://github.com/yourprofile → https://github.com/your-actual-username
   ```

**Quick Find & Replace:**
- Open `index.html` in any text editor
- Use Find (Cmd+F or Ctrl+F)
- Search for the placeholder text
- Replace with your actual info

## 📁 Add Your CV

Place your CV file here:
```
portfolio-website/assets/Davit_Goginashvili_CV.docx
```

Or update the filename in `index.html`:
```html
<a href="assets/YOUR_CV_FILENAME.docx" download>
```

## 🎨 Customization (Optional)

### Change Colors
Edit in `index.html` around line 25:
```javascript
primary: '#3b82f6',  // Change to your preferred color
```

Popular color schemes:
- Blue: `#3b82f6` (current)
- Green: `#10b981`
- Purple: `#8b5cf6`
- Red: `#ef4444`
- Orange: `#f59e0b`

### Change Photo
Replace this file:
```
portfolio-website/assets/images/profile.jpg
```

## 🌐 Deploy (Choose One)

### Netlify (Easiest - 2 minutes)
1. Go to [netlify.com](https://netlify.com)
2. Sign up (free)
3. Drag & drop the `portfolio-website` folder
4. Done! You get: `https://yourname.netlify.app`

### GitHub Pages (Best for developers)
```bash
cd portfolio-website
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/yourusername/portfolio.git
git push -u origin main

# Then enable Pages in GitHub repo settings
# You get: https://yourusername.github.io/portfolio
```

### Vercel (Alternative)
1. Go to [vercel.com](https://vercel.com)
2. Sign up (free)
3. Import GitHub repo or upload folder
4. Done! You get: `https://yourname.vercel.app`

## 📱 Testing Checklist

Test these before deploying:
- [ ] Website opens in browser
- [ ] Profile photo shows
- [ ] Dark/light mode toggle works
- [ ] All navigation links work
- [ ] Mobile view works (resize browser)
- [ ] Contact links work
- [ ] CV download works (if added)

## 🐛 Common Issues

**Problem**: CV download doesn't work
- **Fix**: Make sure CV file is in `assets/` folder with correct name

**Problem**: Image doesn't show
- **Fix**: Check that `profile.jpg` is in `assets/images/` folder

**Problem**: Website looks broken
- **Fix**: Make sure you have internet connection (loads Tailwind CSS from CDN)

**Problem**: Dark mode doesn't work
- **Fix**: Clear browser cache, ensure JavaScript is enabled

## 📞 Need Help?

1. Check `README.md` for detailed documentation
2. Check `DEPLOYMENT.md` for deployment guides
3. View browser console (F12) for errors

## ⚡ Next Steps

1. [ ] Update personal info (email, LinkedIn, GitHub)
2. [ ] Add your CV file
3. [ ] Test locally
4. [ ] Deploy to Netlify/Vercel/GitHub Pages
5. [ ] Share your portfolio link!

## 🎯 Example URLs After Deployment

- **Netlify**: `https://davit-goginashvili.netlify.app`
- **GitHub Pages**: `https://yourusername.github.io`
- **Vercel**: `https://davit-portfolio.vercel.app`
- **Custom Domain**: `https://davitgoginashvili.com`

---

**Pro Tip**: Bookmark this page for quick reference!

Good luck! 🚀
