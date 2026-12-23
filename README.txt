GRAMMAR APP - project files (current version 1.1, versionCode 2)

assets/index.html      The app itself: texts, answers, design. Most changes go here.
original.html          Your first uploaded file, for reference only.
AndroidManifest.xml    App name, package (ge.grammar.app), version numbers.
res/                   Icon and light/dark styles.
src/                   Android wrapper code.
grammar-signing-key.keystore   Password: grammar2026. Alias: g. KEEP PRIVATE.
build.sh               Builds the APK.

TO MAKE AN UPDATE
1. Edit assets/index.html.
2. In AndroidManifest.xml raise versionCode (2 -> 3) and versionName.
3. Run: sh build.sh
4. Send out/grammar-app.apk to the phone and tap Update.

Do not change the package name or lose the key, or updates will not install over the app.
Or upload this whole zip to Claude and describe the change.
