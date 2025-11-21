# ⚙️ Basic Configuration

![Coming Soon](https://placehold.co/1200x600/2563eb/ffffff?text=Configuration+Guide+-+Coming+Soon&font=montserrat)

---

## 📋 Coming Soon

This page is currently under construction and will be available soon!

---

## 🎯 What This Page Will Cover

- **Getting Started with Configuration** - Configuration basics for beginners
- **Essential Settings** - Must-know configuration options
- **Quick Setup** - Fastest way to get started
- **Common Configurations** - Popular setup examples
- **.env File Basics** - Understanding the configuration file
- **Default Values** - What's already configured for you
- **When to Change Settings** - Knowing what to customize
- **Configuration Testing** - Verifying your settings work

---

## 🚀 Quick Configuration Preview

### Minimal Setup (Zero Configuration)
```bash
# Self-Streme works out of the box!
npm start
# That's it! All optimizations enabled by default.
```

### Recommended Setup (Best Experience)
```bash
# .env file
PORT=11470
REAL_DEBRID_API_KEY=your_key_here
```

### Complete Basic Setup
```bash
# .env file

# Server
PORT=11470
LOG_LEVEL=info

# Premium Service (Recommended!)
REAL_DEBRID_API_KEY=your_key_here

# All optimizations enabled by default:
# - Instant Streaming ✅
# - Parallel Racing ✅
# - Multi-Part Downloads ✅
```

---

## 📚 Related Pages

- [Configuration](Configuration) - Complete configuration reference
- [Advanced Configuration](Advanced-Configuration) - Power user settings
- [Environment Variables](Environment-Variables) - All variables explained
- [Quick Start Guide](Quick-Start-Guide) - 5-minute setup
- [Getting Started](Getting-Started) - Installation guide

---

## 💡 Configuration Principles

### Keep It Simple
- Default settings are already optimized
- Only configure what you need
- Start minimal, add as needed
- Test after each change

### Essential Settings Only
1. **PORT** - Only if 11470 is taken
2. **REAL_DEBRID_API_KEY** - For best reliability
3. **BASE_URL** - Only if behind proxy (auto-detected)

### Everything Else is Optional!
- Instant streaming: Already enabled
- Parallel downloads: Already enabled
- Multi-part downloads: Already enabled
- Cache settings: Defaults work great
- HTTP settings: Optimized

---

## ✅ Configuration Checklist

### Absolute Minimum (Works Great!)
- [ ] Clone repository
- [ ] Run `npm install`
- [ ] Run `npm start`
- [ ] Done! 🎉

### Recommended (Best Experience)
- [ ] Clone repository
- [ ] Run `npm install`
- [ ] Create `.env` file
- [ ] Add `REAL_DEBRID_API_KEY=your_key`
- [ ] Run `npm start`
- [ ] Enjoy 95%+ reliability! 🚀

### Optional Customization
- [ ] Change PORT if needed
- [ ] Set BASE_URL if behind proxy
- [ ] Adjust buffer sizes for your content
- [ ] Configure cache limits
- [ ] Enable debug logging

---

## 🎯 Common Scenarios

### Personal Use (Default)
```bash
# No configuration needed!
# Just run: npm start
```

### Personal Use + Best Reliability
```bash
# .env
REAL_DEBRID_API_KEY=your_key
```

### Behind Reverse Proxy
```bash
# .env
BASE_URL=https://your-domain.com
REAL_DEBRID_API_KEY=your_key
```

### Different Port
```bash
# .env
PORT=12000
REAL_DEBRID_API_KEY=your_key
```

---

## 🆘 Common Questions

### Do I need to configure anything?
**No!** Self-Streme works perfectly with defaults.

### What should I configure first?
Add a **premium service** (Real-Debrid) for 95%+ reliability.

### How do I know if my configuration works?
```bash
# Check health
curl http://localhost:11470/health

# Check sources
curl http://localhost:11470/api/sources/stats
```

### Can I break things with wrong configuration?
No! Invalid settings are ignored, defaults are used.

---

## 🌟 What's Already Configured

Self-Streme comes with optimal defaults:

✅ **Instant Streaming** - 3-5 second playback start
✅ **Parallel Racing** - Try multiple sources simultaneously  
✅ **Multi-Part Downloads** - 5-10x faster speeds
✅ **Smart Caching** - Intelligent file management
✅ **HTTP Optimization** - Retries and timeouts
✅ **Logging** - Appropriate log levels
✅ **Port** - 11470 (standard port)

**You get all of this without any configuration!**

---

## 📖 Next Steps

After basic configuration:

1. **Test it works** - Stream a test video
2. **Add premium service** - Get 95%+ reliability
3. **Learn advanced options** - [Advanced Configuration](Advanced-Configuration)
4. **Optimize further** - [Performance Tuning](Performance-Tuning)
5. **Deploy to production** - [Production Setup](Production-Setup)

---

**Status:** Coming Soon  
**Last Updated:** 2025-11-20  
**Self-Streme Version:** 2.0

For questions or to contribute to this page, visit our [GitHub repository](https://github.com/zvielkoren/self-streme).