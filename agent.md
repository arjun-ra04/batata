# Working on Batata

Batata is a macOS menu bar pet. Run commands from the repository root on macOS with Xcode installed. Build and release commands are in [README.md](README.md).

## Code and art

- Edit main.swift for the AppKit panel, menu, animation and rendering. The `--art` renderer is compiled out of the App Store build (`APPSTORE` flag).
- build.sh makes the lightweight development app and its Info.plist; icon.pl packs its icons. Keep this workflow working.
- project.yml is the source of Batata.xcodeproj. App/ holds the release Info.plist, the sandbox entitlement (app-sandbox only), the privacy manifest and the asset catalog. appicon.swift renders the icon set.
- Keep Batata broad and heavy with a warm ginger coat, small triangular face, tall ears, tapered cheeks, a white muzzle, white paws and a green collar. Never restore the removed floating-head popup.
- Preserve transparent backgrounds. Align loaf.png, asleep.png and yawn.png at the paws and tail so crossfades stay still. Keep leap.png facing left. Keep the whole cat visible after clicks and drags.
- AppIcon.png shows Batata asleep in a cardboard box without a collar.

## Checks

- Run `./build.sh` and `../Batata.app/Contents/MacOS/Batata --test` (jump sprite proportions, screen geometry, yawn timing).
- Inspect Batata.png on both backgrounds. Launch and check dragging, sleep, yawning, jumping in both directions and the paw menu.
- Keep generated previews, icon sets, local Swift backups, personal source photos, credentials, certificates, provisioning profiles and contact details out of commits.

## Mac App Store

- Listing: [Batata - Desktop Cat](https://appstoreconnect.apple.com/apps/6846962098/distribution/macos/version/inflight), Apple ID 6846962098, bundle ID `com.arjunraman.batata`, team Q3R3HU9ZX2, SKU BATATA-MAC-001, version 1.0, Entertainment, 4+.
- Free, in every storefront except mainland China. Do not pursue mainland China compliance (its Security Assessment and AI content notices can be ignored).
- The developer is declared a non-trader under the EU Digital Services Act.
- Privacy answer is Data Not Collected. Keep pointer and window geometry processing local, and revisit disclosures before adding any data collection. Keep the SUPPORT.md and PRIVACY.md paths stable.
- Release option is manual. Never submit for review or release without the owner's explicit approval.
- Use the Aside CLI for browser work on App Store Connect.

## Status (2026-12-13)

Done: listing text, age rating, pricing and availability, privacy, content rights, review contact and notes, five 2880×1800 screenshots, Xcode project, sandboxed universal release archive. Sandboxed checks passed for window geometry, jumping, zoomies, napping, yawning, resizing, pause, click-through and full-screen rest.

Open: upload a build (Xcode needs a signed-in Apple Account with App Store Connect access), wait for processing, select it on version 1.0, confirm no new requirements appear. Dragging and the installed build still need a hands-on check.
