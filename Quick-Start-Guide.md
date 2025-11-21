# ⚡ Quick Start Guide

Get Self-Streme running in just 5 minutes!

---

## 🎯 Goal

By the end of this guide, you'll have Self-Streme installed, configured, and streaming torrents instantly.

---

## ⏱️ 5-Minute Setup

### Step 1: Install Node.js (1 minute)

**Check if you have Node.js 18+:**
```bash
node --version
```

If not, install it:

**Linux/Ubuntu:**
```bash
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
```

**macOS:**
```bash
brew install node@18
```

**Windows:**
Download from https://nodejs.org

---

### Step 2: Clone and Install (2 minutes)

```bash
# Clone repository
git clone https://github.com/zvielkoren/self-streme.git
cd self-streme

# Install dependencies
npm install
```

---

### Step 3: Configure (1 minute)

```bash
# Create config file
cp .env.example .env
```

**Optional but recommended:** Add a premium service for 95%+ reliability:

```bash
echo "REAL_DEBRID_API_KEY=your_key_here" >> .env
```

Get your API key from: https://real-debrid.com/apitoken

---

### Step 4: Start (30 seconds)

```bash
npm start
```

You should see:
```
[INFO] Self-Streme starting...
[INFO] Server listening on port 11470
[INFO] Ready to stream!
```

---

### Step 5: Test (30 seconds)

Open your browser to:
```
http://localhost:11470
```

Or test with curl:
```bash
curl http://localhost:11470/health
```

**✅ Success!** You're now running Self-Streme!

---

## 🎬 Your First Stream

### Method 1: Using the API

Test with Big Buck Bunny (a free, legal test video):

```bash
# Get the magnet link
MAGNET="magnet:?xt=urn:btih:dd8255ecdc7ca55fb0bbf81323d87062db1f6d1c"

# Convert to stream URL
curl -X POST http://localhost:11470/api/magnet-to-http \
  -H "Content-Type: application/json" \
  -d "{\"magnetUri\": \"$MAGNET\"}" | jq
```

Response will include a `streamUrl` - open that in your video player!

### Method 2: Direct Stream

```bash
# Format: http://localhost:11470/api/stream/INFOHASH/FILE_INDEX
curl "http://localhost:11470/api/stream/dd8255ecdc7ca55fb0bbf81323d87062db1f6d1c/0" \
  --output video.mp4
```

Or open directly in VLC, MPV, or your browser!

---

## 🚀 What Just Happened?

When you started streaming:

1. **Self-Streme received the request** for the torrent
2. **Tried multiple sources in parallel** (Real-Debrid, AllDebrid, WebTor, etc.)
3. **Started downloading** the largest video file
4. **Buffered 10 MB instantly** for immediate playback
5. **Began streaming** while continuing to download in background
6. **Result:** Playback starts in 3-5 seconds!

---

## 💡 What's Enabled by Default?

### ✅ Instant Streaming
- Buffer: 10 MB
- Start Time: 3-5 seconds
- Status: **ENABLED**

### ✅ Parallel Source Racing
- Tries multiple sources simultaneously
- Uses the fastest one
- Status: **ENABLED**

### ✅ Multi-Part Downloads
- Downloads file in parallel chunks
- 5-10x faster speeds
- Status: **ENABLED**

### ✅ Smart Caching
- Keeps recently streamed content
- Instant re-watching
- Status: **ENABLED**

**No configuration needed - it all just works!**

---

## 📊 Performance Without Premium

| Metric | Value |
|--------|-------|
| Success Rate | 60-70% |
| Time to Playback | 5-10 seconds |
| Download Speed | 2-5 MB/s |
| Reliability | Good |

---

## 📊 Performance With Premium Service

| Metric | Value |
|--------|-------|
| Success Rate | 95-100% |
| Time to Playback | 3-5 seconds |
| Download Speed | 10-30 MB/s |
| Reliability | Excellent |

**Recommendation:** Add a premium service (costs ~€0.13/day)

---

## 🎯 Next Steps

### Improve Reliability (Highly Recommended)

Add a premium service for 95%+ success rate:

1. **Sign up:** https://real-debrid.com (€16 for 180 days)
2. **Get API key:** https://real-debrid.com/apitoken
3. **Add to config:**
   ```bash
   echo "REAL_DEBRID_API_KEY=your_key_here" >> .env
   ```
4. **Restart:**
   ```bash
   npm restart
   ```

See: [Premium Services Guide](Premium-Services)

---

### Learn Key Features

- [Instant Streaming](Instant-Streaming) - How the 3-5 second start works
- [Parallel Downloads](Parallel-Downloads) - Understanding the speed boost
- [Download Sources](Download-Sources) - Available sources and how they work

---

### Optimize Performance

- [Performance Tuning](Performance-Tuning) - Get maximum speed
- [Configuration](Configuration) - All available settings
- [Advanced Configuration](Advanced-Configuration) - Power user settings

---

### Deploy to Production

- [Docker Deployment](Docker-Deployment) - Containerized deployment
- [Production Setup](Production-Setup) - Best practices
- [Monitoring](Monitoring) - Health checks and metrics

---

## 🆘 Common Issues

### "Port 11470 already in use"

**Solution:**
```bash
# Change port in .env
echo "PORT=12000" >> .env
npm restart
```

### "Downloads failing"

**Solutions:**
1. **Add premium service** (best solution)
2. **Enable debug logs:**
   ```bash
   echo "LOG_LEVEL=debug" >> .env
   npm restart
   ```
3. **Check sources:**
   ```bash
   curl http://localhost:11470/api/sources/stats
   ```

### "Playback stuttering"

**Solutions:**
1. **Increase buffer size:**
   ```bash
   echo "INITIAL_BUFFER_SIZE=20971520" >> .env  # 20 MB
   npm restart
   ```
2. **Check network speed**
3. **Try with premium service**

See [Troubleshooting](Troubleshooting) for more solutions.

---

## 🐳 Quick Start with Docker

Prefer Docker? Here's a one-liner:

```bash
docker run -d \
  --name self-streme \
  -p 11470:11470 \
  -e REAL_DEBRID_API_KEY=your_key_here \
  zvielkoren/self-streme
```

Or with Docker Compose:

```yaml
# docker-compose.yml
version: '3.8'
services:
  self-streme:
    image: zvielkoren/self-streme
    ports:
      - "11470:11470"
    environment:
      - REAL_DEBRID_API_KEY=your_key_here
    volumes:
      - self-streme-cache:/app/temp
    restart: unless-stopped

volumes:
  self-streme-cache:
```

Start:
```bash
docker-compose up -d
```

See: [Docker Deployment](Docker-Deployment)

---

## 📱 Integration Examples

### Stremio

Use Self-Streme with Stremio for a Netflix-like experience:

1. Install Stremio
2. Add Self-Streme addon
3. Browse and watch instantly

See: [Stremio Integration](Stremio-Integration)

### Custom Apps

Use the API to integrate with your own apps:

```javascript
// Example: Get stream URL
const response = await fetch('http://localhost:11470/api/magnet-to-http', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ magnetUri: 'magnet:?xt=...' })
});

const { streamUrl } = await response.json();
console.log('Stream at:', streamUrl);
```

See: [API Reference](API-Reference)

---

## ⚙️ Configuration Quick Reference

Here are the most important settings:

```bash
# .env file

# Basic
PORT=11470
LOG_LEVEL=info

# Instant Streaming (enabled by default)
ENABLE_INSTANT_STREAMING=true
INITIAL_BUFFER_SIZE=10485760        # 10 MB

# Speed Optimizations (enabled by default)
ENABLE_PARALLEL_RACE=true           # Race multiple sources
ENABLE_MULTIPART_DOWNLOAD=true      # Parallel chunks
PARALLEL_DOWNLOADS=3                # Sources to try simultaneously
MULTIPART_CONNECTIONS=8             # Parallel connections

# Premium Services (highly recommended)
REAL_DEBRID_API_KEY=your_key        # Get from real-debrid.com
ALLDEBRID_API_KEY=your_key          # Alternative
PREMIUMIZE_API_KEY=your_key         # Alternative

# HTTP Settings
HTTP_MAX_RETRIES=5                  # Retry attempts
HTTP_TIMEOUT=30000                  # 30 seconds
```

Full reference: [Configuration](Configuration)

---

## ✅ Success Checklist

After following this guide, you should have:

- [x] Node.js 18+ installed
- [x] Self-Streme cloned and dependencies installed
- [x] Service running on port 11470
- [x] Health check passing
- [x] Successfully streamed a test video
- [ ] (Optional) Premium service added
- [ ] (Optional) Optimizations configured

---

## 🎓 Learning Path

Now that you're up and running:

1. **Understand features:** [Instant Streaming](Instant-Streaming)
2. **Improve reliability:** [Premium Services](Premium-Services)
3. **Optimize performance:** [Performance Tuning](Performance-Tuning)
4. **Deploy properly:** [Production Setup](Production-Setup)
5. **Master configuration:** [Advanced Configuration](Advanced-Configuration)

---

## 📚 Additional Resources

### Documentation
- [Getting Started](Getting-Started) - Detailed installation guide
- [Configuration](Configuration) - All settings explained
- [FAQ](FAQ) - Common questions

### Guides
- [Docker Deployment](Docker-Deployment)
- [Performance Tuning](Performance-Tuning)
- [Troubleshooting](Troubleshooting)

### Community
- [GitHub Repository](https://github.com/zvielkoren/self-streme)
- [Issue Tracker](https://github.com/zvielkoren/self-streme/issues)

---

## 💡 Pro Tips

1. **Always add a premium service** - Makes success rate go from 60% to 95%+
2. **Use Docker in production** - Easier to manage and update
3. **Monitor the logs initially** - Watch for any issues
4. **Test with Big Buck Bunny first** - Known working test video
5. **Keep Node.js updated** - Get latest features and security fixes
6. **Enable all optimizations** - They're stable and tested
7. **Back up your .env file** - Especially with API keys

---

## 🎉 Congratulations!

You now have a working Self-Streme installation!

**What you can do:**
- ✅ Stream any torrent instantly
- ✅ 3-5 second playback start time
- ✅ Automatic source selection
- ✅ Resume interrupted downloads
- ✅ Seek anywhere in videos

**What's next:**
- 🚀 Add premium service for 95%+ reliability
- ⚡ Optimize for maximum performance
- 🐳 Deploy to production with Docker
- 📱 Integrate with Stremio or other apps

---

**Time to complete:** 5 minutes  
**Difficulty:** Beginner  
**Prerequisites:** Node.js 18+

**Questions?** Check the [FAQ](FAQ) or open an [issue](https://github.com/zvielkoren/self-streme/issues)

---

**Last Updated:** 2025-11-20  
**Self-Streme Version:** 2.0

**Next:** [Configuration Guide](Configuration)
