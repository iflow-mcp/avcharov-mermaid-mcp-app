#!/bin/bash
# Rebuild with proper shebang
npm run build
# Add shebang to main.js
sed -i '1s/^/#!\/usr\/bin\/env node\n/' dist/main.js
chmod +x dist/main.js
# Copy main.js to index.js
cp dist/main.js dist/index.js
echo "Build complete with shebang"
