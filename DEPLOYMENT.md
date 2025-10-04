# 🚀 Deployment Guide

Complete guide to deploying your portfolio website to various platforms.

## 📋 Pre-Deployment Checklist

Before deploying, make sure you've completed these steps:

- [ ] Added your CV file to `assets/` folder
- [ ] Updated email address in all locations
- [ ] Updated LinkedIn URL
- [ ] Updated GitHub URL
- [ ] Tested the website locally
- [ ] Verified all links work
- [ ] Checked mobile responsiveness
- [ ] Tested dark/light mode toggle
- [ ] Proofread all content
- [ ] Optimized images (if needed)

## 🌐 Deployment Options

### Option 1: GitHub Pages (Recommended) ⭐

**Cost**: Free
**Custom Domain**: Supported
**SSL**: Automatic
**Build Time**: ~1 minute

#### Steps:

1. **Create GitHub Account** (if you don't have one)
   - Go to [github.com](https://github.com)
   - Sign up for free

2. **Create New Repository**
   ```bash
   # Navigate to your portfolio folder
   cd /path/to/portfolio-website

   # Initialize git repository
   git init

   # Add all files
   git add .

   # Commit
   git commit -m "Initial commit: Add portfolio website"
   ```

3. **Push to GitHub**
   - Create a new repository on GitHub (e.g., `portfolio`)
   - Run these commands:
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/portfolio.git
   git branch -M main
   git push -u origin main
   ```

4. **Enable GitHub Pages**
   - Go to repository Settings
   - Scroll to "Pages" section
   - Under "Source", select `main` branch and `/root` folder
   - Click Save
   - Your site will be live at: `https://YOUR_USERNAME.github.io/portfolio`

5. **Custom Domain (Optional)**
   - In Pages settings, add your custom domain
   - Update your domain's DNS settings to point to GitHub Pages
   - Enable HTTPS (automatic)

---

### Option 2: Netlify

**Cost**: Free
**Custom Domain**: Supported
**SSL**: Automatic
**Build Time**: ~30 seconds

#### Steps:

1. **Sign Up**
   - Go to [netlify.com](https://netlify.com)
   - Sign up with GitHub/Email

2. **Deploy via Drag & Drop**
   - Click "Add new site" → "Deploy manually"
   - Drag the `portfolio-website` folder to the upload area
   - Wait for deployment (~30 seconds)
   - Your site will be live at: `https://random-name.netlify.app`

3. **Or Deploy via GitHub**
   - Click "Add new site" → "Import an existing project"
   - Connect to GitHub
   - Select your repository
   - Click "Deploy site"

4. **Custom Domain (Optional)**
   - Go to Site settings → Domain management
   - Add custom domain
   - Follow DNS configuration instructions

5. **Environment Variables** (if needed)
   - Go to Site settings → Environment variables
   - Add any necessary variables

---

### Option 3: Vercel

**Cost**: Free
**Custom Domain**: Supported
**SSL**: Automatic
**Build Time**: ~20 seconds

#### Steps:

1. **Sign Up**
   - Go to [vercel.com](https://vercel.com)
   - Sign up with GitHub/Email

2. **Deploy via GitHub**
   - Click "Add New" → "Project"
   - Import your GitHub repository
   - Click "Deploy"
   - Your site will be live at: `https://your-project.vercel.app`

3. **Or Deploy via CLI**
   ```bash
   # Install Vercel CLI
   npm i -g vercel

   # Navigate to your project
   cd portfolio-website

   # Deploy
   vercel
   ```

4. **Custom Domain (Optional)**
   - Go to Project settings → Domains
   - Add your custom domain
   - Configure DNS as instructed

---

### Option 4: Cloudflare Pages

**Cost**: Free
**Custom Domain**: Supported
**SSL**: Automatic
**Build Time**: ~1 minute

#### Steps:

1. **Sign Up**
   - Go to [pages.cloudflare.com](https://pages.cloudflare.com)
   - Sign up for free

2. **Connect GitHub**
   - Click "Create a project"
   - Connect your GitHub account
   - Select repository

3. **Configure Build**
   - Build command: (leave empty for static site)
   - Build output directory: `/`
   - Click "Save and Deploy"

4. **Custom Domain**
   - Already using Cloudflare for DNS? Automatic!
   - Otherwise, follow the DNS setup guide

---

### Option 5: Traditional Web Hosting

**Cost**: Varies ($5-20/month)
**Examples**: GoDaddy, Bluehost, HostGator, SiteGround

#### Steps:

1. **Purchase Hosting**
   - Choose a hosting provider
   - Select a plan (basic shared hosting is sufficient)
   - Purchase domain (if needed)

2. **Upload via FTP**
   - Get FTP credentials from your hosting provider
   - Use an FTP client (FileZilla, Cyberduck, etc.)
   - Upload all files to `public_html` or `www` directory

3. **Configure Domain**
   - Point your domain to hosting nameservers
   - Wait for DNS propagation (24-48 hours)

---

## 🔒 Custom Domain Setup

### Buying a Domain

**Recommended Registrars**:
- [Namecheap](https://namecheap.com) - ~$10-15/year
- [Google Domains](https://domains.google) - ~$12/year
- [Cloudflare](https://cloudflare.com) - At cost pricing

### DNS Configuration

For GitHub Pages:
```
Type: A
Name: @
Value: 185.199.108.153
       185.199.109.153
       185.199.110.153
       185.199.111.153

Type: CNAME
Name: www
Value: YOUR_USERNAME.github.io
```

For Netlify/Vercel:
```
Type: CNAME
Name: @
Value: (provided by Netlify/Vercel)
```

---

## 📊 Post-Deployment

### 1. Verify Deployment

Test these after deployment:
- [ ] Homepage loads correctly
- [ ] All links work
- [ ] Images display properly
- [ ] CV downloads successfully
- [ ] Dark mode toggle works
- [ ] Mobile responsive
- [ ] Contact links functional

### 2. SEO & Analytics

**Google Search Console**:
1. Go to [search.google.com/search-console](https://search.google.com/search-console)
2. Add your property (website)
3. Verify ownership
4. Submit sitemap (create one at [xml-sitemaps.com](https://xml-sitemaps.com))

**Google Analytics** (Optional):
1. Create account at [analytics.google.com](https://analytics.google.com)
2. Get tracking ID
3. Add to `index.html` before `</head>`:
```html
<!-- Google Analytics -->
<script async src="https://www.googletagmanager.com/gtag/js?id=YOUR_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'YOUR_ID');
</script>
```

### 3. Performance Testing

Test your site with:
- [PageSpeed Insights](https://pagespeed.web.dev/)
- [GTmetrix](https://gtmetrix.com/)
- [WebPageTest](https://webpagetest.org/)

Aim for:
- ✅ Lighthouse score: 90+
- ✅ Load time: <2 seconds
- ✅ Mobile-friendly

### 4. Social Media

Share your portfolio:
- LinkedIn profile (update website field)
- GitHub profile (add to bio)
- Twitter/X bio
- Email signature
- Resume/CV

---

## 🔄 Updating Your Portfolio

### For GitHub Pages:

```bash
# Make changes to your files
# Then:
git add .
git commit -m "Update: description of changes"
git push origin main

# Changes will be live in ~1 minute
```

### For Netlify/Vercel:

Changes pushed to GitHub automatically deploy (if connected to GitHub).

Or redeploy manually:
- Netlify: Drag & drop updated folder
- Vercel: Run `vercel --prod`

---

## 🐛 Troubleshooting

### Issue: Site not loading after deployment

**Solutions**:
- Check DNS propagation (use [dnschecker.org](https://dnschecker.org))
- Clear browser cache
- Wait 24-48 hours for DNS changes
- Verify all files uploaded correctly

### Issue: CSS/JS not loading

**Solutions**:
- Check file paths (should be relative: `css/style.css`, not `/css/style.css`)
- Clear CDN cache if using one
- Check browser console for errors

### Issue: Images not showing

**Solutions**:
- Verify images are in correct folder
- Check image file names (case-sensitive on Linux servers)
- Ensure image paths are correct in HTML

### Issue: CV download not working

**Solutions**:
- Verify CV file exists in `assets/` folder
- Check filename matches exactly in `index.html`
- Try absolute path if relative doesn't work

---

## 📞 Support Resources

- **GitHub Pages Docs**: [docs.github.com/pages](https://docs.github.com/pages)
- **Netlify Docs**: [docs.netlify.com](https://docs.netlify.com)
- **Vercel Docs**: [vercel.com/docs](https://vercel.com/docs)
- **DNS Help**: [support.google.com](https://support.google.com/domains)

---

## ✅ Quick Start (Fastest Method)

**For immediate deployment (< 5 minutes)**:

1. Go to [netlify.com](https://netlify.com)
2. Sign up (free)
3. Drag & drop your `portfolio-website` folder
4. Done! Your site is live

**Your URL**: `https://random-name.netlify.app`

You can customize the subdomain in settings or add a custom domain later.

---

## 🎯 Recommended Workflow

**For Job Hunting**:

1. Deploy to **Netlify** (fastest, free)
2. Get a custom domain (optional but professional)
3. Add to LinkedIn, resume, GitHub
4. Set up Google Analytics to track visitors
5. Update regularly with new projects/skills

**For Long-term**:

1. Deploy to **GitHub Pages** (reliable, version controlled)
2. Use custom domain
3. Set up automatic deployments
4. Monitor with analytics
5. Regular content updates

---

Good luck with your deployment! 🚀

**Questions?** Check the main README.md or consult platform-specific documentation.
