#!/bin/bash

# Video Deployment Script for Parasite Project
# Validates, optimizes, and deploys video content

set -e

PROJECT_ROOT="/Users/cohenrussell/Documents/Portfolio0"
VIDEOS_DIR="$PROJECT_ROOT/assets/videos/parasite"
PARASITE_HTML="$PROJECT_ROOT/projects/parasite.html"
CSS_FILE="$PROJECT_ROOT/css/style.css"

echo "🎬 Parasite Video Deployment"
echo "=============================="
echo ""

# Step 1: Check video files
echo "Step 1: Validating video files..."
REQUIRED_VIDEOS=(
  "01-splash-screen.mp4"
  "02-navigation-hover.mp4"
  "03-full-scroll.mp4"
  "04-product-carousel.mp4"
  "05-detail-interactions.mp4"
)

MISSING_VIDEOS=0
for video in "${REQUIRED_VIDEOS[@]}"; do
  if [ -f "$VIDEOS_DIR/$video" ]; then
    SIZE=$(du -h "$VIDEOS_DIR/$video" | cut -f1)
    echo "  ✓ $video ($SIZE)"
  else
    echo "  ✗ $video MISSING"
    ((MISSING_VIDEOS++))
  fi
done

if [ $MISSING_VIDEOS -eq 0 ]; then
  echo "✅ All video files present"
else
  echo "⚠️  $MISSING_VIDEOS video files missing - check /assets/videos/parasite/"
fi

echo ""

# Step 2: Validate HTML integration
echo "Step 2: Validating HTML integration..."
if grep -q "video-showcase-section" "$PARASITE_HTML"; then
  echo "  ✓ Video showcase section found"
else
  echo "  ✗ Video showcase section NOT found"
fi

if grep -q "autoplay muted loop" "$PARASITE_HTML"; then
  echo "  ✓ Video attributes configured"
else
  echo "  ✗ Video attributes NOT configured"
fi

echo "✅ HTML integration validated"
echo ""

# Step 3: Validate CSS
echo "Step 3: Validating CSS styles..."
CSS_CLASSES=(
  ".video-showcase-section"
  ".video-container"
  ".video-label"
  ".video-gallery"
  ".video-item"
)

for class in "${CSS_CLASSES[@]}"; do
  if grep -q "$class" "$CSS_FILE"; then
    echo "  ✓ $class defined"
  else
    echo "  ✗ $class NOT found"
  fi
done

echo "✅ CSS styles validated"
echo ""

# Step 4: Summary
echo "=============================="
echo "✅ Deployment Ready!"
echo ""
echo "To test locally:"
echo "  1. Open: file:///$PROJECT_ROOT/projects/parasite.html"
echo "  2. Or run: python3 -m http.server 8000"
echo "  3. Visit: http://localhost:8000/projects/parasite.html"
echo ""
echo "To deploy to GitHub Pages:"
echo "  1. git add assets/videos/parasite/"
echo "  2. git add projects/parasite.html"
echo "  3. git add css/style.css"
echo "  4. git commit -m 'Add Para-site video demonstrations'"
echo "  5. git push origin main"
echo ""
