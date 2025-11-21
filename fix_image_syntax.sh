#!/bin/bash

# Fix missing closing parentheses in all markdown image links
find . -name "*.md" -type f -exec sed -i 's|\(!\[Coming Soon\](https://placehold\.co/[^)]*\)$|\1)|g' {} \;

# Also fix any that might have the text cut off
find . -name "*.md" -type f -exec sed -i 's|\(!\[Coming Soon\](https://placehold\.co/[^)]*font=montserrat\)$|\1)|g' {} \;

echo "✅ Fixed all markdown image syntax!"
