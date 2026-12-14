# Batata

A desktop pet for macOS, starring my friend's cat. Batata loafs, naps, yawns, wanders between windows and gets the zoomies.

Needs macOS 14 or later. Batata lives in the menu bar under the paw icon. Right-click the cat for the same menu.

[Support](SUPPORT.md) · [Privacy](PRIVACY.md)

## Development build

Needs only the Swift compiler (Xcode command line tools).

```sh
./build.sh
../Batata.app/Contents/MacOS/Batata --test
open ../Batata.app
```

The app is built next to this folder, as `../Batata.app`. It is ad hoc signed, unsandboxed and uses a development bundle ID.

## Mac App Store build

`Batata.xcodeproj` (scheme `Batata`) builds the sandboxed, universal release app. It is generated from `project.yml`; after editing that file run `xcodegen generate` and commit both. Signing is automatic and needs an Apple Account with access to the team, added in Xcode Settings.

Raise `CURRENT_PROJECT_VERSION` in `project.yml` for every new upload, then:

```sh
xcodegen generate
xcodebuild -project Batata.xcodeproj -scheme Batata -destination 'generic/platform=macOS' \
  -archivePath /tmp/batata.xcarchive -allowProvisioningUpdates archive
xcodebuild -exportArchive -archivePath /tmp/batata.xcarchive -exportOptionsPlist ExportOptions.plist \
  -exportPath /tmp/batataExport -allowProvisioningUpdates
```

The second command uploads to App Store Connect. Once the build has processed, select it on the version page.

The app icon is rendered from `AppIcon.png` with `swift appicon.swift`.
