#!/bin/bash

# Replace all placeholder images with professional placehold.co images
find . -name "*.md" -type f -exec sed -i 's|https://via.placeholder.com/800x400/4A90E2/FFFFFF?text=Coming+Soon|https://placehold.co/1200x600/2563eb/white?text=Coming+Soon+-+Self-Streme+Wiki&font=roboto|g' {} \;

echo "Updated all placeholder images to use placehold.co!"
