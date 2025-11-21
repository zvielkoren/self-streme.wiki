# 📚 API Reference

![Coming Soon](https://placehold.co/1200x600/1e40af/ffffff?text=Developer+Guide+-+Coming+Soon&font=montserrat)

---

## 📋 Coming Soon

This page is currently under construction and will be available soon!

---

## 🎯 What This Page Will Cover

- **REST API Endpoints** - Complete API documentation
- **Streaming Endpoints** - Stream and playback APIs
- **Management Endpoints** - Configuration and control
- **Cache API** - Cache management endpoints
- **Source API** - Download source information
- **Health & Status** - Monitoring endpoints
- **Authentication** - API key and security
- **Rate Limiting** - Usage limits and quotas
- **Error Handling** - Error codes and responses
- **Code Examples** - Usage examples in multiple languages

---

## 🌐 API Endpoints Preview

### Core Endpoints
- `GET /health` - Health check
- `GET /status` - Server status
- `GET /manifest.json` - Stremio manifest
- `GET /debug/url` - URL detection info
- `GET /debug/torrent-status` - P2P status

### Streaming Endpoints
- `GET /stream/{type}/{id}` - Get sources
- `GET /play/{type}/{id}/{fileIdx}` - Play source
- `GET /stream/proxy/{infoHash}` - Direct streaming
- `POST /api/magnet-to-http` - Convert magnet to stream

### Management Endpoints
- `GET /api/sources/stats` - Source statistics
- `GET /api/cache-stats` - Cache statistics
- `GET /api/cache-config` - Cache configuration
- `POST /api/cache-config` - Update cache settings

### Subtitle Endpoints
- `GET /subtitles/{type}/{id}` - Get subtitles
- `GET /subtitles/{type}/{id}/{season}/{episode}` - Episode subtitles

---

## 📖 Quick Examples

### Health Check
```bash
curl http://localhost:11470/health
# Response: {"status":"ok"}
```

### Get Stream URL
```bash
curl -X POST http://localhost:11470/api/magnet-to-http \
  -H "Content-Type: application/json" \
  -d '{"magnetUri": "magnet:?xt=urn:btih:HASH"}'
```

### Check Sources
```bash
curl http://localhost:11470/api/sources/stats | jq
```

### Get Cache Stats
```bash
curl http://localhost:11470/api/cache-stats | jq
```

---

## 🔧 Authentication

```bash
# Optional API key authentication
curl -H "X-API-Key: your_key" http://localhost:11470/api/endpoint
```

---

## 📚 Related Pages

- [Configuration](Configuration) - API configuration settings
- [Troubleshooting](Troubleshooting) - API troubleshooting
- [Source Code Guide](Source-Code-Guide) - Understanding the code
- [Development Setup](Development-Setup) - Development environment

---

## 💡 API Features

- **RESTful Design** - Standard REST conventions
- **JSON Responses** - Easy to parse
- **Error Messages** - Detailed error information
- **CORS Support** - Cross-origin requests
- **Rate Limiting** - Configurable limits
- **Health Checks** - Built-in monitoring
- **Stream Support** - HTTP range requests
- **WebSocket Support** - Real-time updates (planned)

---

## 📊 Response Formats

### Success Response
```json
{
  "success": true,
  "data": { /* result data */ }
}
```

### Error Response
```json
{
  "success": false,
  "error": "Error message",
  "code": "ERROR_CODE"
}
```

---

## 🌟 Coming Features

- GraphQL API
- WebSocket streaming
- API versioning
- OpenAPI/Swagger documentation
- SDK libraries (JavaScript, Python)
- Webhook support
- Batch operations
- API analytics

---

**Status:** Coming Soon  
**Last Updated:** 2025-11-20  
**Self-Streme Version:** 2.0

For questions or to contribute to this page, visit our [GitHub repository](https://github.com/zvielkoren/self-streme).
