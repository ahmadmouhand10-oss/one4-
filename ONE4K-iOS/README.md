# ONE4K iOS — starter project

This repository is a **starter iOS project**, not a completed port of the Android ONE4K app.

## What is included
- SwiftUI iOS application shell.
- Numeric activation-code input screen.
- Placeholder service layer for future API integration.
- XcodeGen project definition.
- GitHub Actions workflow that builds an **unsigned** iOS app and packages it as an IPA artifact.

## What is not included
- No working ONE4K authentication.
- No IPTV channel, movie, series, or EPG integration.
- No VLC/FFmpeg iOS frameworks.
- No proprietary Android application code or assets.
- No subscription code, credentials, private tokens, or server secrets.

The original Android app cannot be converted directly into an iOS IPA. A real iOS implementation requires understanding the service's authorized API/protocol and using iOS-compatible playback libraries.

## Build with GitHub Actions
1. Create a **private** GitHub repository.
2. Upload the contents of this ZIP to the repository root (not the ZIP file itself).
3. Open **Actions**.
4. Select **ONE4K iOS Build**.
5. Choose **Run workflow**.
6. After a successful run, download `ONE4K-iOS-unsigned-IPA` from the run's Artifacts section.

The IPA produced by this workflow is unsigned. It must be signed with a valid Apple development/distribution signing setup before normal installation.

## Requirements for the real app
Before implementing login and IPTV playback, inspect the original APK and document:
- Authentication request/response format.
- API endpoints and required parameters.
- Channel/movie/series catalogue responses.
- Stream URL formats and authorization requirements.
- EPG format, if supported.

Do not commit subscription codes, personal account data, private keys, or tokens to GitHub.
