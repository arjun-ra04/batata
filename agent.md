# Working on Batata

Batata is a macOS menu bar pet. Run commands from the repository root on macOS with Xcode installed.

- Edit main.swift for the AppKit panel, menu, animation and rendering. build.sh generates the bundle and its Info.plist. icon.pl packs the rendered icons.
- Keep Batata broad and heavy with a warm ginger coat, small triangular face, tall ears, tapered cheeks, a white muzzle, white paws and a green collar. Preserve transparent backgrounds. Align loaf.png, asleep.png and yawn.png at the paws and tail so crossfades stay still. Keep leap.png facing left. Keep the whole cat visible after clicks and drags. Use AppIcon.png for the cardboard box app icon showing Batata asleep without a collar. Batata is intended for free distribution on the Mac App Store.
- Run ./build.sh to replace the sibling ../Batata.app development build. Run ../Batata.app/Contents/MacOS/Batata --test for screen geometry and yawn timing.
- Inspect Batata.png on both backgrounds. Launch with open ../Batata.app and check dragging, sleep, yawning, jumping in both directions and the paw menu. The preview omits the leap.
- Keep generated previews, icon sets, local Swift backups and personal source photos out of commits. The development build is ad hoc signed. Use a separate distribution archive for the Mac App Store.
