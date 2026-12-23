#!/bin/sh
# Ubuntu/Debian (or WSL on Windows). Install the tools once:
#   sudo apt install aapt apksigner zipalign android-sdk-platform-23 dalvik-exchange default-jdk-headless
# Then run: sh build.sh
set -e
cd "$(dirname "$0")"
J=/usr/lib/android-sdk/platforms/android-23/android.jar
rm -rf out && mkdir -p out/obj
javac --release 8 -cp $J -d out/obj src/ge/grammar/app/Main.java
dalvik-exchange --dex --output=out/classes.dex out/obj
aapt package -f -M AndroidManifest.xml -S res -A assets -I $J -F out/u.apk
(cd out && aapt add u.apk classes.dex)
zipalign -f 4 out/u.apk out/a.apk
apksigner sign --ks grammar-signing-key.keystore --ks-pass pass:grammar2026 --out out/grammar-app.apk out/a.apk
apksigner verify out/grammar-app.apk && echo "Ready: out/grammar-app.apk"
