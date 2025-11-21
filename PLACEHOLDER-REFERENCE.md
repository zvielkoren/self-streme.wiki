# 🎨 Placeholder Image Reference

Visual guide to all placeholder images used in the Self-Streme wiki.

---

## 🎯 Overview

All "Coming Soon" pages use professional placeholder images from [placehold.co](https://placehold.co/) with color-coding by category.

---

## 📊 Placeholder Categories

### 🔵 Configuration Pages (Blue - #2563eb)

![Configuration](https://placehold.co/1200x600/2563eb/ffffff?text=Configuration+Guide+-+Coming+Soon&font=montserrat)

**Used in:**
- Configuration.md
- Basic-Configuration.md
- Advanced-Configuration.md
- Environment-Variables.md

**Color:** Blue (#2563eb)  
**Purpose:** Configuration and settings guides

---

### 🟣 Feature Pages (Purple - #7c3aed)

![Features](https://placehold.co/1200x600/7c3aed/ffffff?text=Feature+Guide+-+Coming+Soon&font=montserrat)

**Used in:**
- Instant-Streaming.md
- Parallel-Downloads.md
- Premium-Services.md
- Google-Drive-Integration.md
- Performance-Tuning.md

**Color:** Purple (#7c3aed)  
**Purpose:** Feature documentation and guides

---

### 🟢 Deployment Pages (Green - #059669)

![Deployment](https://placehold.co/1200x600/059669/ffffff?text=Deployment+Guide+-+Coming+Soon&font=montserrat)

**Used in:**
- Docker-Deployment.md
- Production-Setup.md
- Cloud-Deployment.md
- Monitoring.md

**Color:** Green (#059669)  
**Purpose:** Deployment and production guides

---

### 🟠 Troubleshooting Pages (Orange - #ea580c)

![Troubleshooting](https://placehold.co/1200x600/ea580c/ffffff?text=Troubleshooting+-+Coming+Soon&font=montserrat)

**Used in:**
- Troubleshooting.md
- Troubleshooting-Downloads.md
- Troubleshooting-Playback.md
- Troubleshooting-P2P.md

**Color:** Orange (#ea580c)  
**Purpose:** Troubleshooting and problem-solving guides

---

### 🔷 Developer Pages (Dark Blue - #1e40af)

![Developer](https://placehold.co/1200x600/1e40af/ffffff?text=Developer+Guide+-+Coming+Soon&font=montserrat)

**Used in:**
- API-Reference.md
- Source-Code-Guide.md
- Development-Setup.md
- Custom-Sources.md

**Color:** Dark Blue (#1e40af)  
**Purpose:** Developer and API documentation

---

### 🩷 Community Pages (Pink - #db2777)

![Community](https://placehold.co/1200x600/db2777/ffffff?text=Community+-+Coming+Soon&font=montserrat)

**Used in:**
- Contributing.md
- Contributors.md
- Code-of-Conduct.md

**Color:** Pink (#db2777)  
**Purpose:** Community and contribution guides

---

### 🩵 Use Case Pages (Teal - #0891b2)

![Use Cases](https://placehold.co/1200x600/0891b2/ffffff?text=Use+Case+Guide+-+Coming+Soon&font=montserrat)

**Used in:**
- Personal-Media-Server.md
- Stremio-Integration.md
- Seedbox-Alternative.md
- Family-Sharing.md

**Color:** Teal (#0891b2)  
**Purpose:** Use case scenarios and examples

---

### 🔵 General Pages (Default Blue - #2563eb)

![General](https://placehold.co/1200x600/2563eb/ffffff?text=Coming+Soon&font=montserrat)

**Used in:**
- Download-Sources.md
- Free-Sources.md
- Reverse-Proxy.md
- Health-Monitoring.md
- Security.md
- Caching-Strategy.md
- Version-2.0-Update.md
- Changelog.md
- Migration-Guide.md

**Color:** Blue (#2563eb)  
**Purpose:** General documentation pages

---

## 🎨 Design Specifications

### Image Dimensions
- **Width:** 1200px
- **Height:** 600px
- **Aspect Ratio:** 2:1 (perfect for wiki headers)

### Typography
- **Font:** Montserrat
- **Text Color:** White (#ffffff)
- **Background:** Category-specific color

### URL Format
```
https://placehold.co/1200x600/{color}/{text-color}?text={message}&font=montserrat
```

---

## 🔄 Updating Placeholders

### Update All Pages
```bash
# Run the update script
./fix_placeholders.sh
```

### Update Single Category
```bash
# Example: Update feature pages to new color
for file in Instant-Streaming.md Parallel-Downloads.md; do
    sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/7c3aed/ffffff?text=Feature+Guide+-+Coming+Soon\&font=montserrat|g' "$file"
done
```

### Custom Placeholder
```bash
# Create custom placeholder
https://placehold.co/1200x600/YOUR_COLOR/ffffff?text=Your+Text&font=montserrat
```

---

## 🌈 Color Palette

| Category | Color Name | Hex Code | RGB |
|----------|-----------|----------|-----|
| Configuration | Blue | #2563eb | rgb(37, 99, 235) |
| Features | Purple | #7c3aed | rgb(124, 58, 237) |
| Deployment | Green | #059669 | rgb(5, 150, 105) |
| Troubleshooting | Orange | #ea580c | rgb(234, 88, 12) |
| Developer | Dark Blue | #1e40af | rgb(30, 64, 175) |
| Community | Pink | #db2777 | rgb(219, 39, 119) |
| Use Cases | Teal | #0891b2 | rgb(8, 145, 178) |
| General | Blue | #2563eb | rgb(37, 99, 235) |

---

## 💡 Design Rationale

### Why Color-Coding?
- **Visual Navigation** - Quickly identify page category
- **Professional Appearance** - Polished, cohesive design
- **Accessibility** - High contrast for readability
- **Consistency** - Uniform style across all pages

### Why Montserrat Font?
- **Readability** - Clear and professional
- **Modern** - Contemporary design aesthetic
- **Web-Safe** - Supported by placehold.co
- **Professional** - Suitable for technical documentation

### Why 1200x600?
- **Standard Wiki Width** - Fits most wiki layouts
- **2:1 Aspect Ratio** - Professional banner proportion
- **Responsive** - Scales well on mobile devices
- **Not Too Large** - Fast loading times

---

## 🔗 External Resources

- **Placehold.co:** https://placehold.co/
- **Montserrat Font:** https://fonts.google.com/specimen/Montserrat
- **Color Palette:** Tailwind CSS color system

---

## 📋 Placeholder Checklist

When creating new wiki pages:

- [ ] Choose appropriate category
- [ ] Use correct color code
- [ ] Include category text (e.g., "Feature Guide")
- [ ] Use Montserrat font
- [ ] Set dimensions to 1200x600
- [ ] Use white text (#ffffff)
- [ ] Test image loads correctly
- [ ] Verify alt text is set

---

## 🎯 Example Usage

### In Markdown
```markdown
# 🚀 Page Title

![Coming Soon](https://placehold.co/1200x600/7c3aed/ffffff?text=Feature+Guide+-+Coming+Soon&font=montserrat)

---

## 📋 Coming Soon

This page is currently under construction and will be available soon!
```

### URL Breakdown
```
https://placehold.co/1200x600/7c3aed/ffffff?text=Feature+Guide+-+Coming+Soon&font=montserrat
                     │        │       │        │                              │
                     │        │       │        │                              └─ Font: montserrat
                     │        │       │        └─ Text: Feature Guide - Coming Soon
                     │        │       └─ Text color: white (ffffff)
                     │        └─ Background color: purple (7c3aed)
                     └─ Dimensions: 1200x600
```

---

## 🌟 Future Enhancements

Potential improvements for placeholder images:

- [ ] Add Self-Streme logo
- [ ] Include page icons
- [ ] Animated versions
- [ ] Dark mode variants
- [ ] Localized versions
- [ ] Progress indicators
- [ ] Category badges
- [ ] Custom illustrations

---

**Status:** Complete  
**Last Updated:** 2025-11-20  
**Total Placeholders:** 8 unique designs  
**Pages Using Placeholders:** 32

For questions or suggestions, visit our [GitHub repository](https://github.com/zvielkoren/self-streme).