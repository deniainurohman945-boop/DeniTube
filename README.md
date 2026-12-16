# DeniTube PWA

An unofficial, independently branded web/PWA build of [OpenTubeX](https://github.com/OpenTubeX/OpenTubeX) (GNU AGPL-3.0-or-later). Original contributors retain their attribution. DeniTube is maintained independently of the upstream project.

## Build and deploy

This small repository contains the complete DeniTube changes as a binary-capable Git patch, plus a reproducible build script. It fetches the pinned OpenTubeX revision `7edc6466d543dbe9550f1283800960becb7e3ca6`, verifies its archive, applies the patch, and installs the exact lockfile using Corepack/pnpm. The build publishes `dist/web`. The site's About → Source code link provides a ZIP of the complete corresponding source, including the modifications.

Use Node.js 24 and Bash: `npm run build`. Vercel will use the checked-in `vercel.json` build configuration automatically.

## Features and limitations

- DeniTube PWA branding, home-screen icon, standalone display, Apple touch icon, and offline app-shell caching.
- Existing OpenTubeX web functionality and Media Session support.
- The initial preview uses the upstream public Invidious-compatible configuration. Search/streaming require a working backend and may fail if the upstream instance is unavailable or does not allow CORS. Offline caches are for the app interface and local library, not YouTube video/audio downloads.
- iOS background audio and Dynamic Island behavior require testing on a real iPhone; they are not guaranteed by PWA installation.

See the included license and the upstream project for more information.
