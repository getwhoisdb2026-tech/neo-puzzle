# Aero Puzzle & NeonLink — Flutter Source

Two puzzle games (see `/store_listing` for the pitch) in a single
Flutter app, with a GitHub Actions workflow that automatically builds
a downloadable APK and AAB (Android App Bundle) — **no local Flutter
install required** to get a build.

## What's in here
```
lib/
  main.dart                 # App entry point
  hub_screen.dart           # Game selection screen
  shared/                   # Shared theme + level-loading helper
  games/aero_puzzle/        # Game 1: tap-arrows-to-clear
  games/neonlink/           # Game 2: draw-one-line-through-nodes
assets/
  levels/aero_puzzle/       # 8 hand-verified, solvable levels (JSON)
  levels/neonlink/          # 8 procedurally-generated, guaranteed-solvable levels
  icon/app_icon.png         # Source app icon (1024x1024)
scripts/
  patch_gradle_signing.py   # Wires up release signing automatically in CI
store_listing/              # Play Store description drafts + privacy policy template
.github/workflows/build_apk.yml   # CI that builds the APK/AAB for you
```

Note: the `android/` and `ios/` platform folders are **not** committed
to this repo (they're boilerplate-heavy and regenerate cleanly). Both
the CI workflow and the local instructions below regenerate them with
`flutter create` before building.

## Fastest path: build via GitHub Actions (no local install needed)

1. Create a new GitHub repository and push this project to it:
   ```bash
   git init
   git add .
   git commit -m "Initial commit: Aero Puzzle & NeonLink"
   git branch -M main
   git remote add origin https://github.com/<you>/<your-repo>.git
   git push -u origin main
   ```
2. Go to your repo's **Actions** tab. The "Build Android APK & AAB"
   workflow runs automatically on push (or click **Run workflow** to
   trigger it manually).
3. When it finishes (a few minutes), open the completed run and
   download the **app-release-apk** and **app-release-aab** artifacts
   from the bottom of the page. The `.apk` is what you sideload/test
   with; the `.aab` is what Google Play requires for publishing.

By default (no signing secrets configured) the release build is
signed with Flutter's debug key — **fine for installing on your own
phone to test, but Google Play will reject it.** See the signing
section below before you actually upload to Play.

## Building locally instead (optional)

If you'd rather build on your own machine:
```bash
flutter create --platforms=android --org com.duapp.puzzle --project-name dual_puzzle_app .
flutter pub get
dart run flutter_launcher_icons
python3 scripts/patch_gradle_signing.py
flutter build apk --release
flutter build appbundle --release
```
Requires the Flutter SDK (https://docs.flutter.dev/get-started/install)
and Android SDK/command-line tools installed.

## Setting up release signing (required before Google Play upload)

Google Play requires every release to be signed with your **own**
upload key (not the default debug key). Steps:

1. Generate a keystore (do this once, keep it safe forever — losing it
   means you can never update your app again):
   ```bash
   keytool -genkey -v -keystore upload-keystore.jks \
     -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. In your GitHub repo, go to **Settings → Secrets and variables →
   Actions** and add these repository secrets:
   | Secret name | Value |
   |---|---|
   | `ANDROID_KEYSTORE_BASE64` | Output of `base64 -w0 upload-keystore.jks` |
   | `ANDROID_KEYSTORE_PASSWORD` | The password you set above |
   | `ANDROID_KEY_PASSWORD` | The key password you set above |
   | `ANDROID_KEY_ALIAS` | `upload` (or whatever alias you chose) |
3. Push again (or re-run the workflow). The build will now be signed
   with your real upload key, and the resulting `.aab` is ready for
   Google Play.

## Uploading to Google Play

1. Create (or sign in to) a [Google Play Developer account](https://play.google.com/console/) — one-time $25 registration fee.
2. In Play Console, **Create app** → fill in name, category, free/paid.
3. Under **App content**, fill in the required declarations (privacy
   policy URL, ads, content rating questionnaire, target audience,
   data safety form). Use `store_listing/privacy_policy.md` as a
   starting point — host it at a public URL first (GitHub Pages works
   well) and paste that URL in.
4. Under **Store listing**, paste in `store_listing/short_description.txt`
   and `store_listing/full_description.txt`, and upload:
   - App icon (already generated at `assets/icon/app_icon.png`)
   - Feature graphic (1024x500 — not included, you'll want something
     more polished than the app icon for this; happy to help design one)
   - At least 2 phone screenshots (take these from the running app)
5. Under **Testing → Internal testing** (recommended first step)
   or **Production → Create new release**, upload the `.aab` file
   from the CI artifact.
6. Submit for review.

## Extending this MVP

This source ships with 8 levels per game as a working foundation, per
the phased roadmap in the design doc. Natural next steps:
- Generate more levels using the same solver-verified approach in
  `gen_levels.py`/`gen_neon_levels.py` (regenerate locally, not
  included in the shipped app — ask if you'd like these added to the repo).
- Add the "double arrows", "colored gates" (Aero Puzzle) and
  "obstacles", "move limits" (NeonLink) mechanics described in the
  design doc.
- Add sound effects and the ASMR-style exit animation polish called
  out as a priority in the original brief.
- Wire up an ads/IAP SDK and analytics per the monetization section
  of the design doc.
