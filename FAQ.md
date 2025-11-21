# ❓ Frequently Asked Questions (FAQ)

Quick answers to the most common questions about Self-Streme.

---

## 🚀 Getting Started

### What is Self-Streme?

Self-Streme is a self-hosted streaming server that lets you stream torrents instantly through Stremio or directly via HTTP. It downloads and streams content in real-time, with playback starting in just 3-5 seconds.

**Key features:**
- ⚡ Instant streaming (3-5 second start)
- 🎯 95-100% success rate with premium services
- 🚀 5-10x faster downloads with optimizations
- 📦 Multiple download sources (premium + free)
- 🎬 Stremio integration
- 🔒 Self-hosted and private

---

### Do I need to download the entire torrent first?

**No!** Self-Streme streams while downloading. You can start watching in 3-5 seconds while the rest downloads in the background.

---

### Is Self-Streme free?

**Yes!** Self-Streme itself is completely free and open source.

However, for the best experience (95%+ reliability), we recommend adding a premium service like Real-Debrid which costs about €16 for 180 days (~€0.13/day).

**Free mode:** 60-70% success rate  
**With premium:** 95-100% success rate

---

### What's the difference between free and premium?

| Feature | Free | With Premium |
|---------|------|--------------|
| Success Rate | 60-70% | 95-100% |
| Download Speed | 2-5 MB/s | 10-30 MB/s |
| Playback Start | 5-10s | 3-5s |
| Reliability | Good | Excellent |
| Cost | Free | ~€0.13/day |

**Bottom line:** Free works well for testing, premium is recommended for daily use.

---

## ⚙️ Installation & Setup

### What are the system requirements?

**Minimum:**
- Node.js 18+
- 1 GB RAM
- 5 GB storage for cache
- 10 Mbps internet

**Recommended:**
- Node.js 18+
- 2+ GB RAM
- 20+ GB storage
- 50+ Mbps internet

---

### Can I run this on Windows/Mac/Linux?

**Yes!** Self-Streme works on all major platforms:
- ✅ Linux (Ubuntu, Debian, CentOS, etc.)
- ✅ macOS
- ✅ Windows (WSL recommended but not required)
- ✅ Docker (any platform)

---

### Do I need Docker?

**No.** Docker is optional but recommended for production.

**Without Docker:**
```bash
npm install
npm start
```

**With Docker:**
```bash
docker-compose up -d
```

---

### How do I update Self-Streme?

**Without Docker:**
```bash
cd self-streme
git pull
npm install
npm restart
```

**With Docker:**
```bash
docker-compose pull
docker-compose up -d
```

---

## 🎬 Streaming & Performance

### Why does playback start so fast?

Self-Streme uses **instant streaming** technology:

1. Downloads first 10 MB immediately
2. Starts streaming while downloading continues
3. Prioritizes data near playback position
4. Result: 3-5 second start time!

**Traditional approach:** Download entire file first (10+ minutes)  
**Self-Streme:** Start in 3-5 seconds ⚡

---

### Can I seek/skip in videos?

**Yes!** Self-Streme supports full range requests, so you can:
- Skip to any position
- Rewind and fast-forward
- Jump to specific timestamps

The video player will request only the needed data.

---

### Does it support subtitles?

**Yes!** Self-Streme has built-in subtitle support:

- Hebrew subtitles from Ktuvit and Subscene
- English subtitles
- SRT, VTT, ASS, SSA formats
- Automatic detection and integration

---

### Why is my download speed slow?

**Common causes:**

1. **Not using premium service** - Add Real-Debrid for 3-10x faster speeds
2. **Parallel downloads disabled** - Enable with `ENABLE_PARALLEL_RACE=true`
3. **Multi-part downloads disabled** - Enable with `ENABLE_MULTIPART_DOWNLOAD=true`
4. **Network limitations** - Check your internet connection
5. **ISP throttling** - Try a VPN

**Quick fix:**
```bash
# Enable all optimizations
echo "ENABLE_PARALLEL_RACE=true" >> .env
echo "ENABLE_MULTIPART_DOWNLOAD=true" >> .env
echo "REAL_DEBRID_API_KEY=your_key" >> .env
npm restart
```

---

### What if streaming stops or buffers?

**Solutions:**

1. **Increase buffer size:**
   ```bash
   echo "INITIAL_BUFFER_SIZE=20971520" >> .env  # 20 MB
   ```

2. **Check network speed** - Need at least 5-10 Mbps

3. **Add premium service** - More stable connections

4. **Check logs:**
   ```bash
   tail -f logs/app.log
   ```

---

## 🌐 Download Sources

### What download sources does Self-Streme use?

Self-Streme tries multiple sources automatically:

**Premium Services (95%+ success):**
- Real-Debrid
- AllDebrid
- Premiumize

**Free Services (60-70% success):**
- WebTor.io
- TorrentDrive
- Instant.io

**Self-Hosted:**
- Google Drive (if configured)
- P2P torrents (fallback)

---

### Which premium service should I use?

**Real-Debrid** is the most popular and reliable:
- €16 for 180 days (~€0.13/day)
- 95%+ success rate
- Fast speeds (10-30 MB/s)
- Easy setup

**Alternatives:**
- AllDebrid - Similar features
- Premiumize - Includes VPN

All three work great - choose based on preference and regional availability.

---

### Do I need multiple premium services?

**No.** One premium service is enough for 95%+ reliability.

However, having multiple provides redundancy:
- If one is down, another takes over
- Different services may have different cached content
- Can reach 98-100% success rate

**Recommendation:** Start with one (Real-Debrid), add more if needed.

---

### Can I use my own Google Drive?

**Yes!** You can set up Google Drive integration for 100% reliability on your cached content.

This requires:
1. Setting up a lookup API
2. Configuring the endpoint
3. Adding torrents to your drive

See: [Google Drive Integration Guide](Google-Drive-Integration)

---

## 🔧 Configuration

### Where is the configuration file?

The main configuration file is `.env` in the project root.

**Create it:**
```bash
cp .env.example .env
```

**Edit it:**
```bash
nano .env  # or vim, code, etc.
```

---

### What are the most important settings?

**Essential:**
```bash
PORT=11470                      # Server port
LOG_LEVEL=info                  # Logging level
```

**Performance (all enabled by default):**
```bash
ENABLE_INSTANT_STREAMING=true
ENABLE_PARALLEL_RACE=true
ENABLE_MULTIPART_DOWNLOAD=true
```

**Premium Service (highly recommended):**
```bash
REAL_DEBRID_API_KEY=your_key
```

See: [Configuration Guide](Configuration)

---

### Do I need to configure anything?

**No!** Self-Streme works great with default settings.

**However**, for best results:
1. Add a premium service (Real-Debrid)
2. That's it!

Everything else is already optimized.

---

### How do I enable debug logging?

```bash
echo "LOG_LEVEL=debug" >> .env
npm restart
```

Then check logs:
```bash
tail -f logs/app.log
```

---

## 🆘 Troubleshooting

### Downloads are failing - what do I do?

**Quick fixes in order:**

1. **Add premium service** (best solution):
   ```bash
   echo "REAL_DEBRID_API_KEY=your_key" >> .env
   ```

2. **Increase retries:**
   ```bash
   echo "HTTP_MAX_RETRIES=5" >> .env
   ```

3. **Enable all sources:**
   ```bash
   echo "EXCLUDE_DOWNLOAD_SOURCES=\"\"" >> .env
   ```

4. **Check source status:**
   ```bash
   curl http://localhost:11470/api/sources/stats
   ```

See: [Download Troubleshooting](Troubleshooting-Downloads)

---

### Port 11470 is already in use

**Solution 1: Use different port**
```bash
echo "PORT=12000" >> .env
npm restart
```

**Solution 2: Kill existing process**
```bash
lsof -ti:11470 | xargs kill
npm restart
```

---

### Can't connect from other devices

**Check firewall:**
```bash
sudo ufw allow 11470/tcp
```

**Find your IP:**
```bash
hostname -I
```

**Use IP address:**
```
http://YOUR_IP:11470
```

**Set in config:**
```bash
echo "BASE_URL=http://YOUR_IP:11470" >> .env
```

See: [Troubleshooting Guide](Troubleshooting)

---

### P2P torrents not connecting

**Common fixes:**

1. **Allow ports through firewall:**
   ```bash
   sudo ufw allow 6881:6889/tcp
   sudo ufw allow 6881:6889/udp
   ```

2. **Check DHT status:**
   ```bash
   curl http://localhost:11470/debug/torrent-status
   ```

3. **Use premium service instead** - Much more reliable!

See: [P2P Troubleshooting](Troubleshooting-P2P)

---

## 🐳 Docker

### How do I run with Docker?

**Quick start:**
```bash
docker run -d \
  --name self-streme \
  -p 11470:11470 \
  -e REAL_DEBRID_API_KEY=your_key \
  zvielkoren/self-streme
```

**With Docker Compose:**
```bash
docker-compose up -d
```

See: [Docker Deployment Guide](Docker-Deployment)

---

### Where is data stored in Docker?

**Cache directory:** `/app/temp`  
**Logs:** `/app/logs`

**Mount as volumes:**
```yaml
volumes:
  - self-streme-cache:/app/temp
  - self-streme-logs:/app/logs
```

---

### How do I update the Docker container?

```bash
docker-compose pull
docker-compose up -d
```

Or without compose:
```bash
docker pull zvielkoren/self-streme
docker stop self-streme
docker rm self-streme
docker run -d --name self-streme ...
```

---

## 🎯 Stremio Integration

### How do I add Self-Streme to Stremio?

1. Start Self-Streme: `npm start`
2. Open Stremio
3. Go to **Addons** → **Community Addons**
4. Click **Install from URL**
5. Enter: `http://localhost:11470/manifest.json`
6. Click **Install**

**Done!** Self-Streme sources will now appear in Stremio.

---

### Self-Streme sources not showing in Stremio

**Check:**

1. **Is server running?**
   ```bash
   curl http://localhost:11470/health
   ```

2. **Is addon installed?**
   - Check Stremio → Addons → My Addons

3. **Try reinstalling:**
   - Remove addon
   - Add again with manifest URL

4. **Check logs:**
   ```bash
   tail -f logs/app.log
   ```

---

### Can I use Self-Streme without Stremio?

**Yes!** You can use the API directly:

```bash
# Get stream URL
curl -X POST http://localhost:11470/api/magnet-to-http \
  -H "Content-Type: application/json" \
  -d '{"magnetUri": "magnet:?xt=..."}'

# Open in video player
vlc http://localhost:11470/stream/proxy/INFOHASH
```

---

## 💰 Premium Services

### How much does Real-Debrid cost?

**€16 for 180 days** (~€0.13/day or ~€3/month)

Very affordable for the massive reliability improvement!

---

### Where do I get a Real-Debrid API key?

1. Sign up at https://real-debrid.com
2. Go to https://real-debrid.com/apitoken
3. Copy your API key
4. Add to `.env`:
   ```bash
   echo "REAL_DEBRID_API_KEY=your_key" >> .env
   ```

---

### Is my API key safe?

**Yes**, as long as you:
- Keep `.env` file private
- Don't commit it to git (it's in `.gitignore`)
- Don't share logs with your key in them

Self-Streme only uses your key to download torrents on your behalf.

---

### Can I share my premium account?

**No.** Premium services are single-user accounts. Sharing may result in:
- Account suspension
- API key revocation
- Violation of terms of service

Get separate accounts for each user.

---

## 📊 Performance

### How fast will my downloads be?

**Free mode:** 2-5 MB/s  
**With premium:** 10-30 MB/s  
**With all optimizations:** 15-30 MB/s

**Actual speed depends on:**
- Your internet connection
- Premium service
- Source availability
- Configuration

---

### Can I download multiple torrents simultaneously?

**Yes!** Self-Streme can handle multiple streams at once.

**Configuration:**
```bash
PARALLEL_DOWNLOADS=3            # Sources to race per request
MULTIPART_CONNECTIONS=8         # Connections per download
```

**Limits:**
- System resources (RAM, CPU)
- Network bandwidth
- Disk I/O speed

---

### How much disk space do I need?

**Application:** ~100 MB  
**Cache:** Configurable (default 5 GB)

**Configure cache size:**
```bash
CACHE_MAX_DISK_MB=10000  # 10 GB cache
```

**Cache is automatically cleaned** when limit is reached.

---

## 🔒 Privacy & Security

### Is Self-Streme private?

**Yes!** Self-Streme is self-hosted, meaning:
- No data sent to third parties
- No telemetry or tracking
- Your streams stay private
- You control the server

**However:** Premium services can see what you download (same as using them directly).

---

### Should I use a VPN?

**It depends:**

**With premium services:** VPN not required (premium services already provide privacy)

**With P2P torrents:** VPN recommended for privacy

**Local network only:** VPN not needed

---

### Can others access my server?

**By default: No.** Server only listens on localhost.

**To allow network access:**
```bash
# Set public URL
echo "BASE_URL=http://YOUR_IP:11470" >> .env

# Allow through firewall
sudo ufw allow 11470/tcp
```

**For internet access:** Use reverse proxy + HTTPS (see Production Setup).

---

## 🚀 Advanced

### Can I run multiple instances?

**Yes!** Run on different ports:

**Instance 1:**
```bash
PORT=11470 npm start
```

**Instance 2:**
```bash
PORT=11471 npm start
```

---

### Can I customize download sources?

**Yes!** You can:

1. **Exclude sources:**
   ```bash
   EXCLUDE_DOWNLOAD_SOURCES="WebTor.io,Instant.io"
   ```

2. **Add custom sources:** See [Custom Sources Guide](Custom-Sources)

3. **Priority order:** Sources are tried in configured order

---

### How do I monitor performance?

**Check logs:**
```bash
tail -f logs/app.log
```

**API endpoints:**
```bash
curl http://localhost:11470/health
curl http://localhost:11470/api/sources/stats
curl http://localhost:11470/api/cache-stats
```

**Full guide:** [Monitoring Guide](Monitoring)

---

## 📚 Resources

### Where can I find more help?

- **Documentation:** [Full Docs](https://github.com/zvielkoren/self-streme/tree/main/docs)
- **Troubleshooting:** [Troubleshooting Guide](Troubleshooting)
- **GitHub Issues:** [Report Problems](https://github.com/zvielkoren/self-streme/issues)
- **API Reference:** [API Docs](API-Reference)

---

### How can I contribute?

See [Contributing Guide](Contributing) for:
- Reporting bugs
- Suggesting features
- Contributing code
- Improving documentation

---

### Is there a community?

- **GitHub Discussions:** Coming soon
- **Issue Tracker:** [GitHub Issues](https://github.com/zvielkoren/self-streme/issues)
- **Sponsorship:** [Support Development](https://github.com/sponsors/zvielkoren)

---

## ❓ Still Have Questions?

**Can't find your answer?**

1. **Check documentation:** [Full Docs](https://github.com/zvielkoren/self-streme/tree/main/docs)
2. **Search issues:** [GitHub Issues](https://github.com/zvielkoren/self-streme/issues)
3. **Ask a question:** [Open New Issue](https://github.com/zvielkoren/self-streme/issues/new)

We're here to help! 🙂

---

**Last Updated:** 2025-11-20  
**Self-Streme Version:** 2.0

**Related Pages:**
- [Getting Started](Getting-Started)
- [Quick Start Guide](Quick-Start-Guide)
- [Troubleshooting](Troubleshooting)
- [Configuration](Configuration)
