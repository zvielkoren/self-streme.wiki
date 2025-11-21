# 🆘 Troubleshooting Guide

Complete guide to diagnosing and fixing common Self-Streme issues.

---

## 🎯 Quick Diagnostics

### Health Check

```bash
# Check if server is running
curl http://localhost:11470/health

# Expected: {"status":"ok"}
```

### Check Logs

```bash
# View recent logs
tail -f logs/app.log

# With filtering
tail -f logs/app.log | grep -i "error\|warn\|fail"
```

### Source Status

```bash
# Check available sources
curl http://localhost:11470/api/sources/stats | jq
```

### Debug Mode

```bash
# Enable detailed logging
echo "LOG_LEVEL=debug" >> .env
npm restart
```

---

## 🚫 Installation Issues

### "Node version too old"

**Error:**
```
Error: Self-Streme requires Node.js 18.0.0 or higher
```

**Solution:**

```bash
# Check current version
node --version

# Install Node.js 18+ (Ubuntu/Debian)
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Verify
node --version  # Should show v18.x.x or higher
```

---

### "npm install fails"

**Symptoms:**
- Errors during `npm install`
- Missing dependencies
- Permission errors

**Solutions:**

```bash
# Clear cache and retry
rm -rf node_modules package-lock.json
npm cache clean --force
npm install

# Fix permissions (Linux/Mac)
sudo chown -R $USER ~/.npm
sudo chown -R $USER node_modules

# Use Node Version Manager
nvm install 18
nvm use 18
npm install
```

---

### "Port already in use"

**Error:**
```
Error: listen EADDRINUSE: address already in use :::11470
```

**Solution 1: Use different port**

```bash
echo "PORT=12000" >> .env
npm restart
```

**Solution 2: Kill existing process**

```bash
# Find process using port
lsof -ti:11470

# Kill it
lsof -ti:11470 | xargs kill

# Or forcefully
lsof -ti:11470 | xargs kill -9

# Restart
npm start
```

**Solution 3: Find what's using the port**

```bash
# Linux/Mac
sudo netstat -tlnp | grep 11470
sudo lsof -i :11470

# Kill by PID
sudo kill -9 PID
```

---

## 🎬 Streaming Issues

### Downloads Failing

**Symptoms:**
- "Download failed from all sources"
- "No working sources found"
- Low success rate

**Solutions in order of effectiveness:**

#### 1. Add Premium Service (Best Solution)

```bash
# Add Real-Debrid
echo "REAL_DEBRID_API_KEY=your_key" >> .env
npm restart

# Success rate: 60% → 95%+
```

Get API key: https://real-debrid.com/apitoken

#### 2. Enable All Sources

```bash
# Remove source exclusions
echo "EXCLUDE_DOWNLOAD_SOURCES=\"\"" >> .env
npm restart
```

#### 3. Increase Retries

```bash
echo "HTTP_MAX_RETRIES=5" >> .env
npm restart
```

#### 4. Check Source Status

```bash
curl http://localhost:11470/api/sources/stats | jq
```

Look for:
- `enabled: true`
- `available: true`
- `successRate > 0`

#### 5. Enable Debug Logging

```bash
echo "LOG_LEVEL=debug" >> .env
npm restart
tail -f logs/app.log
```

**See detailed guide:** [Download Troubleshooting](Troubleshooting-Downloads)

---

### Playback Not Starting

**Symptoms:**
- Long wait time (>10 seconds)
- "Buffering..." forever
- Connection timeout

**Solutions:**

#### 1. Check Initial Buffer

```bash
tail -f logs/app.log | grep "Ready to stream"
```

Should see: `[StreamDownload] Ready to stream!`

#### 2. Lower Buffer Size

```bash
# Reduce from 10 MB to 5 MB
echo "INITIAL_BUFFER_SIZE=5242880" >> .env
npm restart
```

#### 3. Increase Timeout

```bash
echo "HTTP_TIMEOUT=60000" >> .env  # 60 seconds
npm restart
```

#### 4. Add Premium Service

Premium services start playback in 2-3 seconds:

```bash
echo "REAL_DEBRID_API_KEY=your_key" >> .env
npm restart
```

#### 5. Check Network Speed

```bash
# Test download speed
wget -O /dev/null http://speedtest.wdc01.softlayer.com/downloads/test100.zip

# Need at least 5-10 Mbps for HD streaming
```

**See detailed guide:** [Playback Troubleshooting](Troubleshooting-Playback)

---

### Stuttering During Playback

**Symptoms:**
- Video pauses frequently
- Buffering icons
- Inconsistent playback

**Solutions:**

#### 1. Increase Buffer Sizes

```bash
# Increase buffers
echo "INITIAL_BUFFER_SIZE=20971520" >> .env  # 20 MB
echo "BUFFER_AHEAD_SIZE=31457280" >> .env    # 30 MB
npm restart
```

#### 2. Enable Multi-Part Downloads

```bash
echo "ENABLE_MULTIPART_DOWNLOAD=true" >> .env
echo "MULTIPART_CONNECTIONS=8" >> .env
npm restart
```

#### 3. Check Network Stability

```bash
# Ping test
ping -c 100 8.8.8.8

# Look for packet loss and high latency
```

#### 4. Use Premium Service

More stable connections = less stuttering:

```bash
echo "REAL_DEBRID_API_KEY=your_key" >> .env
npm restart
```

---

### Seeking Not Working

**Symptoms:**
- Can't skip forward/backward
- Video restarts when seeking
- "Range not supported" errors

**Solutions:**

#### 1. Verify Range Request Support

```bash
curl -I "http://localhost:11470/stream/proxy/INFOHASH" | grep "Accept-Ranges"
```

Should show: `Accept-Ranges: bytes`

#### 2. Ensure Instant Streaming Enabled

```bash
# Should be enabled by default
grep ENABLE_INSTANT_STREAMING .env

# If not, add it
echo "ENABLE_INSTANT_STREAMING=true" >> .env
npm restart
```

#### 3. Check Video Player

Some players don't support range requests:
- ✅ VLC - Full support
- ✅ MPV - Full support
- ✅ Modern browsers - Full support
- ❌ Some old players - Limited support

---

## 🌐 Network & Connectivity

### Can't Connect from Other Devices

**Symptoms:**
- Works on localhost
- Fails from phone/tablet/other PC
- "Connection refused" errors

**Solutions:**

#### 1. Find Server IP

```bash
# Linux/Mac
hostname -I

# Or
ip addr show | grep inet

# Windows
ipconfig
```

#### 2. Use IP Address Instead of Localhost

```bash
# Set in .env
echo "BASE_URL=http://YOUR_IP:11470" >> .env
npm restart
```

#### 3. Allow Through Firewall

```bash
# Linux (ufw)
sudo ufw allow 11470/tcp

# Linux (firewalld)
sudo firewall-cmd --add-port=11470/tcp --permanent
sudo firewall-cmd --reload

# Check if port is open
sudo netstat -tlnp | grep 11470
```

#### 4. Test Connection

```bash
# From other device
curl http://YOUR_SERVER_IP:11470/health
```

---

### P2P Torrents Not Connecting

**Symptoms:**
- "No peers found"
- "DHT not connecting"
- P2P downloads timing out

**Quick Fix:**

```bash
# Allow BitTorrent ports
sudo ufw allow 6881:6889/tcp
sudo ufw allow 6881:6889/udp

# Restart
docker-compose restart  # If using Docker
npm restart             # If not using Docker
```

**Check DHT Status:**

```bash
curl http://localhost:11470/debug/torrent-status
```

**Better Solution: Use Premium Service**

Premium services don't need P2P:
```bash
echo "REAL_DEBRID_API_KEY=your_key" >> .env
```

**See detailed guide:** [P2P Troubleshooting](Troubleshooting-P2P)

---

### HTTPS/TLS Issues

**Symptoms:**
- Mixed content warnings
- "Not secure" in browser
- HTTPS not working with proxy

**Solutions:**

#### 1. Check URL Detection

```bash
curl http://localhost:11470/debug/url
```

#### 2. Set BASE_URL Explicitly

```bash
# For HTTPS deployments
echo "BASE_URL=https://your-domain.com" >> .env
npm restart
```

#### 3. Cloudflare SSL Settings

If using Cloudflare:
- Set SSL mode to "Full" or "Full (strict)"
- NOT "Flexible"

#### 4. Reverse Proxy Configuration

Ensure proxy sends correct headers:

**nginx:**
```nginx
proxy_set_header X-Forwarded-Proto $scheme;
proxy_set_header X-Forwarded-Host $host;
```

**See guide:** [Reverse Proxy Setup](Reverse-Proxy)

---

## 💎 Premium Service Issues

### "API Key Invalid"

**Solutions:**

#### 1. Verify Key Format

```bash
# Check key length
echo $REAL_DEBRID_API_KEY | wc -c

# Should be 32-64 characters
```

#### 2. Check for Extra Spaces

```bash
# Remove any whitespace
REAL_DEBRID_API_KEY="$(echo $REAL_DEBRID_API_KEY | tr -d '[:space:]')"
```

#### 3. Regenerate Key

1. Go to https://real-debrid.com/apitoken
2. Generate new key
3. Update in `.env`
4. Restart

#### 4. Verify Service Status

```bash
# Check if service is down
curl https://status.real-debrid.com
```

---

### "Rate Limit Exceeded"

**Solutions:**

#### 1. Wait and Retry

Premium services have rate limits. Wait 5-10 minutes.

#### 2. Reduce Concurrent Streams

```bash
# Limit parallel downloads
echo "PARALLEL_DOWNLOADS=2" >> .env
npm restart
```

#### 3. Add Another Premium Service

```bash
# Add redundancy
echo "ALLDEBRID_API_KEY=your_key" >> .env
npm restart
```

---

### Premium Service Not Being Used

**Symptoms:**
- Falls back to free sources
- Premium in logs but not used

**Solutions:**

#### 1. Check Source Stats

```bash
curl http://localhost:11470/api/sources/stats | jq
```

Look for:
```json
{
  "RealDebrid": {
    "enabled": true,
    "available": true
  }
}
```

#### 2. Verify API Key Set

```bash
grep REAL_DEBRID_API_KEY .env
```

#### 3. Check Logs

```bash
tail -f logs/app.log | grep -i "debrid"
```

Should see: `[RealDebrid] Checking availability...`

---

## 🐳 Docker Issues

### Container Won't Start

**Check logs:**

```bash
docker logs self-streme
```

**Common issues:**

#### Port Already in Use

```bash
# Change port mapping
docker run -p 12000:11470 ...
```

#### Volume Permissions

```bash
# Fix permissions
sudo chown -R 1000:1000 ./temp ./logs
```

#### Environment Variables

```bash
# Verify env vars
docker exec self-streme env | grep API_KEY
```

---

### Can't Access from Host

**Solutions:**

#### 1. Check Port Mapping

```bash
docker ps
# Look for PORT column: 0.0.0.0:11470->11470/tcp
```

#### 2. Use Host Network (Linux only)

```bash
docker run --network host ...
```

#### 3. Check Firewall

```bash
sudo ufw allow 11470/tcp
```

---

## 📊 Performance Issues

### Slow Download Speeds

**Solutions:**

#### 1. Add Premium Service

```bash
echo "REAL_DEBRID_API_KEY=your_key" >> .env
# Speed: 2-5 MB/s → 10-30 MB/s
```

#### 2. Enable All Optimizations

```bash
echo "ENABLE_PARALLEL_RACE=true" >> .env
echo "ENABLE_MULTIPART_DOWNLOAD=true" >> .env
echo "MULTIPART_CONNECTIONS=8" >> .env
npm restart
```

#### 3. Check Internet Speed

```bash
# Run speed test
speedtest-cli
```

#### 4. Verify No ISP Throttling

Try with VPN to rule out throttling.

---

### High Memory Usage

**Solutions:**

#### 1. Reduce Cache Size

```bash
echo "CACHE_MAX_DISK_MB=5000" >> .env   # 5 GB
echo "CACHE_MAX_SIZE=1000" >> .env      # 1000 files
npm restart
```

#### 2. Use SQLite/Redis Instead of Memory

```bash
echo "CACHE_BACKEND=sqlite" >> .env
npm restart
```

#### 3. Reduce Concurrent Downloads

```bash
echo "PARALLEL_DOWNLOADS=2" >> .env
echo "MULTIPART_CONNECTIONS=4" >> .env
npm restart
```

---

### Disk Space Issues

**Solutions:**

#### 1. Clean Cache

```bash
# Manual cleanup
rm -rf temp/*

# Or via API
curl -X POST http://localhost:11470/api/cache-config \
  -H "Content-Type: application/json" \
  -d '{"forceCleanup": true}'
```

#### 2. Reduce Cache Limits

```bash
echo "CACHE_MAX_DISK_MB=2000" >> .env   # 2 GB
npm restart
```

#### 3. Enable Auto-Cleanup

```bash
echo "CACHE_CLEANUP_INTERVAL=300" >> .env  # Every 5 minutes
npm restart
```

---

## 🎯 Stremio Integration

### Addon Not Showing in Stremio

**Solutions:**

#### 1. Verify Server Running

```bash
curl http://localhost:11470/manifest.json
```

#### 2. Reinstall Addon

1. Remove addon in Stremio
2. Restart Stremio
3. Add again: `http://localhost:11470/manifest.json`

#### 3. Check Logs

```bash
tail -f logs/app.log | grep -i "stremio\|manifest"
```

---

### Sources Not Appearing

**Solutions:**

#### 1. Wait for Sources

Sources may take 10-30 seconds to appear.

#### 2. Check Content Type

Self-Streme only provides sources for:
- Movies
- TV Series
- Content with available torrents

#### 3. Verify Addon Enabled

In Stremio: Addons → My Addons → Check Self-Streme is enabled

---

## 🔍 Diagnostic Commands

### Complete System Check

```bash
# Check everything
echo "=== System Info ==="
node --version
npm --version
echo ""

echo "=== Server Status ==="
curl http://localhost:11470/health
echo ""

echo "=== Source Status ==="
curl http://localhost:11470/api/sources/stats | jq
echo ""

echo "=== Cache Status ==="
curl http://localhost:11470/api/cache-stats | jq
echo ""

echo "=== Recent Errors ==="
tail -20 logs/app.log | grep -i error
```

---

### Generate Debug Report

```bash
#!/bin/bash
# Save as debug-report.sh

echo "Self-Streme Debug Report"
echo "======================="
echo "Generated: $(date)"
echo ""

echo "Environment:"
echo "  Node: $(node --version)"
echo "  NPM: $(npm --version)"
echo "  OS: $(uname -a)"
echo ""

echo "Health Check:"
curl -s http://localhost:11470/health || echo "Server not responding"
echo ""

echo "Sources:"
curl -s http://localhost:11470/api/sources/stats | jq '.[] | select(.enabled==true) | .name'
echo ""

echo "Recent Logs:"
tail -50 logs/app.log | grep -i "error\|warn"
echo ""

echo "Configuration:"
grep -v "API_KEY" .env || echo "No .env file"
```

Run:
```bash
chmod +x debug-report.sh
./debug-report.sh > debug-report.txt
```

---

## 📚 Getting More Help

### Before Asking for Help

1. ✅ Check this troubleshooting guide
2. ✅ Search [GitHub Issues](https://github.com/zvielkoren/self-streme/issues)
3. ✅ Enable debug logging
4. ✅ Generate debug report
5. ✅ Try basic solutions first

### When Asking for Help

**Include:**
- Self-Streme version
- Operating system
- Node.js version
- Error messages (sanitized, no API keys!)
- Relevant logs
- Steps to reproduce
- What you've tried

**Format:**
```markdown
**Environment:**
- Self-Streme: 2.0
- OS: Ubuntu 22.04
- Node: 18.17.0

**Problem:**
Downloads failing with "No sources available"

**Logs:**
[Paste relevant logs here]

**Tried:**
- Added Real-Debrid API key
- Increased retries to 5
- Checked source stats
```

### Where to Ask

- **GitHub Issues:** https://github.com/zvielkoren/self-streme/issues
- **Documentation:** https://github.com/zvielkoren/self-streme/tree/main/docs
- **Specific Guides:**
  - [Download Failures](Troubleshooting-Downloads)
  - [Playback Issues](Troubleshooting-Playback)
  - [P2P Problems](Troubleshooting-P2P)

---

## ✅ Common Solutions Summary

### Top 5 Quick Fixes

1. **Add Premium Service** - Fixes 90% of reliability issues
   ```bash
   echo "REAL_DEBRID_API_KEY=your_key" >> .env
   ```

2. **Enable Debug Logging** - See what's happening
   ```bash
   echo "LOG_LEVEL=debug" >> .env
   ```

3. **Increase Retries** - Give sources more chances
   ```bash
   echo "HTTP_MAX_RETRIES=5" >> .env
   ```

4. **Allow Firewall** - Fix connectivity
   ```bash
   sudo ufw allow 11470/tcp
   ```

5. **Restart Service** - Fresh start
   ```bash
   npm restart
   # or
   docker-compose restart
   ```

---

## 💡 Prevention Tips

### Avoid Common Issues

1. ✅ **Always use premium service** - 95%+ reliability
2. ✅ **Keep Node.js updated** - Security and performance
3. ✅ **Monitor logs initially** - Catch issues early
4. ✅ **Test with Big Buck Bunny** - Known working torrent
5. ✅ **Back up .env file** - Easy restoration
6. ✅ **Use Docker for production** - Consistent environment
7. ✅ **Set up monitoring** - Track health

---

**Last Updated:** 2025-11-20  
**Self-Streme Version:** 2.0  
**Coverage:** Common issues and solutions

**Can't find your issue?** [Open an issue on GitHub](https://github.com/zvielkoren/self-streme/issues/new)
