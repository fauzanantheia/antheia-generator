#!/usr/bin/env bash
# Collects the app files from the main folder into www/ (used by the website and the Android app).
# Every file in the main folder belongs to the app except the project and build files listed below,
# so new files (images, scripts, pages) are picked up automatically.
set -euo pipefail
rm -rf www
mkdir -p www
for f in *; do
  [ -f "$f" ] || continue
  case "$f" in
    package.json|package-lock.json|capacitor.config.json|firestore.rules|*.md|*.yml|*.yaml|*.sh) continue ;;
    ic_launcher.png|ic_launcher_round.png|ic_launcher_foreground.png|ic_launcher_background.xml|splash.png) continue ;;
  esac
  cp "$f" www/
done
if [ ! -f www/index.html ]; then echo "index.html is missing from the main folder"; exit 1; fi
echo "App files:"; ls -la www
