# 📊 Monitoring

![Coming Soon](https://placehold.co/1200x600/059669/ffffff?text=Deployment+Guide+-+Coming+Soon&font=montserrat)

---

## 📋 Coming Soon

This page is currently under construction and will be available soon!

---

## 🎯 What This Page Will Cover

- **Health Checks** - Endpoint monitoring and status checks
- **Performance Metrics** - Response times, throughput, and latency
- **Resource Monitoring** - CPU, memory, disk, and network usage
- **Log Management** - Centralized logging and analysis
- **Alerting** - Setting up alerts for critical issues
- **Dashboards** - Visualizing metrics with Grafana
- **APM Tools** - Application Performance Monitoring
- **Uptime Monitoring** - External monitoring services
- **Error Tracking** - Catching and analyzing errors
- **Custom Metrics** - Application-specific monitoring

---

## 🚀 Quick Monitoring Setup

### Health Check
```bash
# Basic health check
curl http://localhost:11470/health

# Expected response
{"status":"ok"}
```

### Check All Endpoints
```bash
# Source statistics
curl http://localhost:11470/api/sources/stats | jq

# Cache statistics
curl http://localhost:11470/api/cache-stats | jq

# Cache configuration
curl http://localhost:11470/api/cache-config | jq
```

---

## 📊 Key Metrics to Monitor

### Application Metrics
- Request rate (requests/second)
- Response time (milliseconds)
- Error rate (percentage)
- Success rate (percentage)
- Active streams
- Queue depth

### System Metrics
- CPU usage (percentage)
- Memory usage (MB/GB)
- Disk usage (GB/TB)
- Disk I/O (MB/s)
- Network I/O (MB/s)
- Open connections

### Cache Metrics
- Cache hit rate
- Cache size (files/MB)
- Cache evictions
- Cache age
- Cleanup frequency

### Download Metrics
- Active downloads
- Download speed (MB/s)
- Source success rate
- Average download time
- Failed downloads

---

## 🛠️ Monitoring Tools

### Free & Open Source
- **Prometheus** - Metrics collection and storage
- **Grafana** - Metrics visualization
- **ELK Stack** - Log management (Elasticsearch, Logstash, Kibana)
- **Netdata** - Real-time performance monitoring
- **Uptime Kuma** - Self-hosted uptime monitoring

### Commercial Services
- **Datadog** - Full-stack monitoring
- **New Relic** - APM and monitoring
- **Sentry** - Error tracking
- **UptimeRobot** - Website monitoring
- **Pingdom** - Website monitoring
- **StatusCake** - Uptime monitoring

---

## 📈 Monitoring Stack Example

### Prometheus + Grafana
```yaml
# docker-compose.yml
version: '3.8'
services:
  self-streme:
    image: zvielkoren/self-streme
    ports:
      - "11470:11470"
    
  prometheus:
    image: prom/prometheus
    ports:
      - "9090:9090"
    volumes:
      - ./prometheus.yml:/etc/prometheus/prometheus.yml
      - prometheus-data:/prometheus
    
  grafana:
    image: grafana/grafana
    ports:
      - "3000:3000"
    volumes:
      - grafana-data:/var/lib/grafana
    environment:
      - GF_SECURITY_ADMIN_PASSWORD=admin

volumes:
  prometheus-data:
  grafana-data:
```

---

## 🔔 Alerting Rules

### Critical Alerts
- Service down (immediate)
- Error rate > 10% (5 minutes)
- Memory usage > 90% (5 minutes)
- Disk space < 10% (immediate)
- Success rate < 80% (10 minutes)

### Warning Alerts
- Response time > 1s (15 minutes)
- CPU usage > 80% (10 minutes)
- Memory usage > 80% (10 minutes)
- Cache hit rate < 50% (30 minutes)
- Download failures > 5 in 10 minutes

---

## 📚 Related Pages

- [Production Setup](Production-Setup) - Production deployment
- [Health Monitoring](Health-Monitoring) - Detailed health checks
- [Troubleshooting](Troubleshooting) - Fixing issues
- [Performance Tuning](Performance-Tuning) - Optimization
- [Docker Deployment](Docker-Deployment) - Container monitoring

---

## 💡 Monitoring Best Practices

### Essential Practices
1. ✅ Monitor health endpoints continuously
2. ✅ Set up alerts for critical issues
3. ✅ Track key performance metrics
4. ✅ Log all errors and warnings
5. ✅ Monitor resource usage
6. ✅ Track cache performance
7. ✅ Monitor download success rates
8. ✅ Set up uptime monitoring
9. ✅ Review logs regularly
10. ✅ Test alerting system

### Dashboard Design
- Keep it simple and focused
- Show most important metrics first
- Use color coding (green/yellow/red)
- Include trend graphs
- Add comparison charts
- Set appropriate time ranges
- Group related metrics

---

## 🔍 What to Monitor

### Availability
- Uptime percentage
- Response to health checks
- DNS resolution
- SSL certificate validity
- Port accessibility

### Performance
- Average response time
- 95th percentile response time
- Time to first byte
- Download speeds
- Cache hit rate

### Reliability
- Success rate
- Error rate
- Timeout rate
- Retry frequency
- Failover events

### Resource Usage
- CPU utilization
- Memory consumption
- Disk space used
- Network bandwidth
- File descriptors

### Business Metrics
- Active users/streams
- Total streams served
- Data transferred
- Premium service usage
- Cache efficiency

---

## 🚨 Alert Configuration Example

```yaml
# Prometheus alerting rules
groups:
  - name: self-streme
    interval: 30s
    rules:
      # Service down
      - alert: ServiceDown
        expr: up{job="self-streme"} == 0
        for: 1m
        labels:
          severity: critical
        annotations:
          summary: "Self-Streme is down"
          
      # High error rate
      - alert: HighErrorRate
        expr: rate(http_requests_total{status="500"}[5m]) > 0.1
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "High error rate detected"
          
      # Memory usage
      - alert: HighMemoryUsage
        expr: memory_usage_percent > 90
        for: 5m
        labels:
          severity: warning
        annotations:
          summary: "Memory usage above 90%"
```

---

## 📊 Sample Grafana Dashboard

### Panels to Include
1. **Service Status** - Up/down indicator
2. **Request Rate** - Requests per second
3. **Response Time** - Average and p95
4. **Error Rate** - Percentage over time
5. **Success Rate** - Download success percentage
6. **Active Streams** - Current streaming sessions
7. **CPU Usage** - Percentage over time
8. **Memory Usage** - Used vs available
9. **Disk Usage** - Cache size and free space
10. **Cache Hit Rate** - Percentage over time
11. **Download Speed** - Average MB/s
12. **Source Performance** - Success by source

---

## 🌟 Advanced Monitoring

### Application Performance Monitoring (APM)
- Request tracing
- Database query analysis
- External API calls
- Error tracking
- User session tracking

### Log Analysis
- Centralized logging
- Log aggregation
- Pattern detection
- Anomaly detection
- Search and filtering

### Custom Metrics
- Stream duration
- Popular content
- Peak usage times
- Geographic distribution
- User behavior patterns

---

## 📱 Mobile Monitoring

### Monitoring Apps
- **Grafana Mobile** - View dashboards on mobile
- **Prometheus Alertmanager** - Receive alerts
- **UptimeRobot App** - Uptime notifications
- **Datadog Mobile** - Full monitoring on mobile

---

## 🔧 Troubleshooting Monitoring Issues

### Metrics Not Appearing
- Check Prometheus scrape config
- Verify metrics endpoint accessible
- Check firewall rules
- Verify correct port
- Check Prometheus logs

### Alerts Not Firing
- Verify alert rules syntax
- Check Alertmanager configuration
- Test alert routing
- Verify notification channels
- Check alert evaluation interval

### High Monitoring Overhead
- Reduce scrape frequency
- Limit metric retention
- Optimize query complexity
- Use recording rules
- Aggregate metrics

---

## 📖 Coming Soon

This page will include:
- Complete Prometheus setup guide
- Grafana dashboard examples
- Alert rule templates
- Log aggregation setup
- Error tracking integration
- Custom metrics implementation
- Performance baseline guides
- Capacity planning tools
- SLA monitoring
- Incident response procedures

---

**Status:** Coming Soon  
**Last Updated:** 2025-11-20  
**Self-Streme Version:** 2.0

For questions or to contribute to this page, visit our [GitHub repository](https://github.com/zvielkoren/self-streme).
