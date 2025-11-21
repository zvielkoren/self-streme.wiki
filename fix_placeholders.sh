#!/bin/bash

# Fix double slashes first
find . -name "*.md" -type f -exec sed -i 's|placehold.co//|placehold.co/|g' {} \;

# Now let's create category-specific placeholder images
# Configuration pages - Blue
for file in Configuration.md Basic-Configuration.md Advanced-Configuration.md Environment-Variables.md; do
    if [ -f "$file" ]; then
        sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/2563eb/ffffff?text=Configuration+Guide+-+Coming+Soon\&font=montserrat|g' "$file"
    fi
done

# Feature pages - Purple
for file in Instant-Streaming.md Parallel-Downloads.md Premium-Services.md Google-Drive-Integration.md Performance-Tuning.md; do
    if [ -f "$file" ]; then
        sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/7c3aed/ffffff?text=Feature+Guide+-+Coming+Soon\&font=montserrat|g' "$file"
    fi
done

# Deployment pages - Green
for file in Docker-Deployment.md Production-Setup.md Cloud-Deployment.md Monitoring.md; do
    if [ -f "$file" ]; then
        sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/059669/ffffff?text=Deployment+Guide+-+Coming+Soon\&font=montserrat|g' "$file"
    fi
done

# Troubleshooting pages - Orange
for file in Troubleshooting.md Troubleshooting-Downloads.md Troubleshooting-Playback.md Troubleshooting-P2P.md; do
    if [ -f "$file" ]; then
        sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/ea580c/ffffff?text=Troubleshooting+-+Coming+Soon\&font=montserrat|g' "$file"
    fi
done

# API & Developer pages - Dark Blue
for file in API-Reference.md Source-Code-Guide.md Development-Setup.md Custom-Sources.md; do
    if [ -f "$file" ]; then
        sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/1e40af/ffffff?text=Developer+Guide+-+Coming+Soon\&font=montserrat|g' "$file"
    fi
done

# Community pages - Pink
for file in Contributing.md Contributors.md Code-of-Conduct.md; do
    if [ -f "$file" ]; then
        sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/db2777/ffffff?text=Community+-+Coming+Soon\&font=montserrat|g' "$file"
    fi
done

# Use Case pages - Teal
for file in Personal-Media-Server.md Stremio-Integration.md Seedbox-Alternative.md Family-Sharing.md; do
    if [ -f "$file" ]; then
        sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/0891b2/ffffff?text=Use+Case+Guide+-+Coming+Soon\&font=montserrat|g' "$file"
    fi
done

# Other pages - Default Blue
for file in Download-Sources.md Free-Sources.md Reverse-Proxy.md Health-Monitoring.md Security.md Caching-Strategy.md Version-2.0-Update.md Changelog.md Migration-Guide.md; do
    if [ -f "$file" ]; then
        sed -i 's|https://placehold.co/.*|https://placehold.co/1200x600/2563eb/ffffff?text=Coming+Soon\&font=montserrat|g' "$file"
    fi
done

echo "✅ All placeholder images updated with professional designs!"
echo "📊 Color-coded by category:"
echo "  🔵 Blue - Configuration"
echo "  🟣 Purple - Features"
echo "  🟢 Green - Deployment"
echo "  🟠 Orange - Troubleshooting"
echo "  🔷 Dark Blue - Developer"
echo "  🩷 Pink - Community"
echo "  🩵 Teal - Use Cases"
