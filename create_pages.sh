#!/bin/bash

create_page() {
    local filename="$1"
    local title="$2"
    local emoji="$3"
    
    cat > "$filename" << EOF
# $emoji $title

![Coming Soon](https://via.placeholder.com/800x400/4A90E2/FFFFFF?text=Coming+Soon)

---

## 📋 Coming Soon

This page is currently under construction and will be available soon!

---

**Status:** Coming Soon  
**Last Updated:** 2025-11-20  
**Self-Streme Version:** 2.0

For questions or to contribute to this page, visit our [GitHub repository](https://github.com/zvielkoren/self-streme).
EOF
    echo "Created: $filename"
}

# Create all remaining pages
create_page "Advanced-Configuration.md" "Advanced Configuration" "🔧"
create_page "Environment-Variables.md" "Environment Variables" "📝"
create_page "Free-Sources.md" "Free Sources" "🆓"
create_page "Custom-Sources.md" "Custom Sources" "🛠️"
create_page "Reverse-Proxy.md" "Reverse Proxy Setup" "🔀"
create_page "Troubleshooting-Downloads.md" "Troubleshooting Downloads" "📥"
create_page "Troubleshooting-Playback.md" "Troubleshooting Playback" "▶️"
create_page "Troubleshooting-P2P.md" "Troubleshooting P2P" "🔗"
create_page "Source-Code-Guide.md" "Source Code Guide" "💻"
create_page "Health-Monitoring.md" "Health Monitoring" "🏥"
create_page "Security.md" "Security" "🔐"
create_page "Development-Setup.md" "Development Setup" "👨‍💻"
create_page "Version-2.0-Update.md" "Version 2.0 Update" "🎉"
create_page "Changelog.md" "Changelog" "📜"
create_page "Migration-Guide.md" "Migration Guide" "🚚"
create_page "Contributing.md" "Contributing" "🤝"
create_page "Code-of-Conduct.md" "Code of Conduct" "📋"
create_page "Contributors.md" "Contributors" "⭐"
create_page "Personal-Media-Server.md" "Personal Media Server" "📺"
create_page "Stremio-Integration.md" "Stremio Integration" "🎬"
create_page "Seedbox-Alternative.md" "Seedbox Alternative" "🌱"
create_page "Family-Sharing.md" "Family Sharing" "👨‍👩‍👧‍👦"
create_page "Caching-Strategy.md" "Caching Strategy" "💾"
create_page "Configuration.md" "Configuration" "⚙️"

echo "All pages created!"
