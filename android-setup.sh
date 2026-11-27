#!/usr/bin/env bash
# Runs after "npx cap add android": app icon, splash screen, version number and Android SDK location.
set -euo pipefail
RES=android/app/src/main/res
for f in ic_launcher.png ic_launcher_round.png ic_launcher_foreground.png; do
  if [ -f "$f" ]; then rm -f "$RES"/mipmap-*/"$f"; cp "$f" "$RES/mipmap-xxxhdpi/$f"; fi
done
if [ -f ic_launcher_background.xml ]; then cp ic_launcher_background.xml "$RES/values/ic_launcher_background.xml"; fi
if [ -f splash.png ]; then rm -f "$RES"/drawable*/splash.png; cp splash.png "$RES/drawable/splash.png"; fi
NAME="$(node -p "require('./package.json').version")"
# Build number = minutes since 1 Jan 2025: it always goes up, even in a new repository,
# so a new APK installs over an older one signed with the same key.
CODE="$(( ($(date +%s) - 1735689600) / 60 ))"
sed -i "s/versionCode 1$/versionCode ${CODE}/; s/versionName \"1.0\"/versionName \"${NAME}\"/" android/app/build.gradle
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
if [ -n "$SDK" ]; then echo "sdk.dir=$SDK" > android/local.properties; fi
grep -n "versionCode\|versionName" android/app/build.gradle
