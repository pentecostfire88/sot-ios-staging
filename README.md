# School of Theology — iOS app (Xcode project)

A small native iOS app: a dedicated WKWebView client for the School of
Theology's own website at https://apostolicschooloftheology.org — the same
pattern as the Kingdom Connect and Apostolic Church of Praise iOS apps,
pointed at the school site. Links to the school's own hosts
(apostolicschooloftheology.org, www.apostolicschooloftheology.org) stay in
the app; tapped external links open in Safari; tel:/mailto:/sms: go to the
system apps.

- **Bundle ID:** org.apostolicchurchofpraise.schooloftheology *(working
  pattern — see the identity note below)*
- **Display name:** School of Theology
- **Team:** 44M4TTBU95 (Apostolic Church of Praise, Inc.) *(placeholder —
  see the identity note below)*
- **Version:** 1.0.0 (build 1)
- **Deployment target:** iOS 15.0, iPhone + iPad
- **Icon:** the School of Theology dove-and-flame logo (the school's own
  `sot-logo.png` artwork), centered whole on the house navy (#0A193C — the
  same navy as the LaunchBackground colorset)
- Carries the proven KC/ACOP build fixes from day one:
  SDKROOT/SUPPORTED_PLATFORMS set explicitly in the target build settings,
  CFBundleExecutable present in Info.plist, and a UILaunchScreen backed by
  the navy LaunchBackground colorset.

## ⚠️ Identity decision still open (owner's call, before any submission)

The School of Theology is a ministry of Apostolic Tabernacle of Praise
until the state legal side (CIE / Form 113) settles, then transfers to
Apostolic Church of Praise. Which church's developer account the store
apps will be submitted under has NOT been decided. This scaffold uses the
ACOP-pattern bundle ID and the ACOP team ID purely as working
placeholders so the project builds; both must be confirmed or changed
before any signing assets are created or anything is submitted.

## Build — GitHub Actions (no Mac needed)

The workflow at `.github/workflows/build-ios.yml` runs only when started by
hand (Actions tab → "Run workflow"). Per the owner's standing rule it
selects the newest stable Xcode (`xcode-version: latest-stable`), so builds
move to the iOS 27 SDK automatically when Xcode 27 ships, ahead of Apple's
April 2027 requirement.

At this stage the workflow is a **compile proof**: it builds with signing
disabled. When signing assets are created (Apple Distribution certificate,
an "SOT App Store" provisioning profile, App Store Connect API key), the
signing/export/upload steps from the kc-ios workflow slot in, and
`ExportOptions.plist` (already present, naming the future "SOT App Store"
profile) is used for the export. No App Store Connect record exists for
this app yet, and no repository has been created for it.

## Route A — build on any Mac

1. Install Xcode (Mac App Store, free) and sign in with the developer
   account the owner designates for the school (see the identity note
   above) under Xcode → Settings → Accounts.
2. Open `SchoolOfTheology.xcodeproj`. Signing is set to Automatic with
   the team recorded in the project.
3. Product → Archive, then distribute from the Organizer when a store
   record exists.

## Honest status

Scaffolded Dec 29, 2026 on a Linux machine by mirroring the proven
Apostolic Church of Praise iOS project (plists parse; project file
balanced). It has not yet been compiled — the first GitHub Actions run
(or a Mac build) is the first compile.
