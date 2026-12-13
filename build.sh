#!/bin/zsh
set -eu
cd "$(dirname "$0")"
app=../Batata.app/Contents
mkdir -p "$app/MacOS" "$app/Resources"
cat > "$app/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict>
<key>CFBundleExecutable</key><string>Batata</string>
<key>CFBundleIdentifier</key><string>local.batata.cat</string>
<key>CFBundleName</key><string>Batata</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleVersion</key><string>1</string>
<key>CFBundleIconFile</key><string>Cat.icns</string>
<key>LSUIElement</key><true/>
</dict></plist>
PLIST
cp -X yawn.png leap.png reference.png loaf.png asleep.png "$app/Resources/"
swiftc -module-cache-path /tmp/batataModules main.swift -o "$app/MacOS/Batata"
"$app/MacOS/Batata" --art
perl icon.pl > "$app/Resources/Cat.icns"
xattr -dr com.apple.FinderInfo ../Batata.app 2>/dev/null || true
xattr -dr com.apple.ResourceFork ../Batata.app 2>/dev/null || true
codesign -fs - ../Batata.app
