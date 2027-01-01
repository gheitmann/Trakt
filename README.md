# Trakt for MediaPortal 1.39

## Original project

- Original repository: https://github.com/trakt/Trakt-for-Mediaportal
- Original author(s): Damien Haynes (ltfearme) and the Trakt for MediaPortal contributors
- Licence: GNU General Public License v3.0 (see LICENSE).
- This repository is an unofficial MediaPortal 1.39 port maintained by the
  Mediaportal-Plugin-Team. All credit for the original work remains with its authors.

Trakt plugin for MediaPortal 1.39 (x86 + x64) - unofficial port of the upstream
`trakt/Trakt-for-Mediaportal` plugin via `Mediaportal-Plugin-Team/Trakt-for-Mediaportal` (6.0.7.484).

Trakt for MediaPortal keeps a record of what TV shows and movies you watch and
syncs it with trakt.tv: watched history, ratings, collection, watch list, scrobbling
from My Videos, My TV, MP-TVSeries, Moving Pictures, My Films and OnlineVideos.

## Basis and version

* Upstream repository: https://github.com/trakt/Trakt-for-Mediaportal
* Basis: commit `a8d54f7` ("Merge pull request #50 from Mediaportal-Plugin-Team/library-count", 23 November 2026)
* Build version: **6.0.9.2** (MediaPortal 1.39 port)
* Assemblies: `TraktPlugin.dll` and `TraktAPI.dll`, both AnyCPU (one build for x86 and x64)

## Package

`dist/Trakt-6.0.9.2-MP139.mpe1` - install via MediaPortal Configuration ->
*Extensions -> File -> Install package*. SHA-256 in the `.sha256` sidecar file and
in the GitHub release.

Contents: plugin and API DLL and 39 language files. The package ships no skin
files; the Trakt window layouts and their category images are maintained by the
MediaPortal 1.39 skin projects. The configuration dialog is reachable
from MediaPortal Configuration -> Plugins -> Trakt. The standalone `Trakt.exe`
configuration launcher (upstream `ConfigLauncher` project) is not part of this
package - it only needed its own x86/x64 builds upstream.

## First start

From the MediaPortal home screen open *Trakt -> Settings -> Account Settings ->
Authorize Application*, then follow the code shown on screen on trakt.tv.

## Verification

| Check | Result |
|---|---|
| Build x64 / x86 against MediaPortal 1.39 | Release build, 0 errors, assemblies AnyCPU |
| Client x64 (1.39) | `PluginManager: '...\TraktPlugin.dll' file version: 6.0.9.2`, End loading 640 ms, 0 `SKIN: Missing` |
| Client x86 (1.39) | same, End loading 553 ms, 0 `SKIN: Missing` |
| TraktPlugin.log x64 | `Starting Trakt plugin. Version = '6.0.9.2'`, TMDB configuration fetched, `Unable to login to trakt.tv, access token is not set` (expected, not authorised), 0 exceptions |

## Building

Requirements: Visual Studio Build Tools (MSBuild) and a MediaPortal 1.39
installation.

```
msbuild TraktPlugin/TraktPlugin.csproj /t:Rebuild /p:Configuration=Release /p:Platform=AnyCPU
```

`build-tools/build_mpe1.py --config packaging/mpe1.json --output dist/Trakt-6.0.9.2-MP139.mpe1`
builds the `.mpe1` from `packaging/mpe1.json`; `build-tools/verify_mpe1.py` checks the package.

Origin and licence: see `NOTICE.md`.

<!-- final-verification-screenshots -->
## Screenshots

Curated fullscreen screenshots from the MediaPortal 1.39 end-to-end verification (Trakt, x64, 1920x1080, seeded test data):

| Skin | View | Screenshot |
| --- | --- | --- |
| Apollo | Interaction state | ![Trakt - Apollo - Interaction state](docs/screenshots/x64-Apollo-interact-02.png) |
| Apollo | Main window | ![Trakt - Apollo - Main window](docs/screenshots/x64-Apollo-main-01.png) |
| Ares | Interaction state | ![Trakt - Ares - Interaction state](docs/screenshots/x64-Ares-interact-02.png) |
| Ares | Main window | ![Trakt - Ares - Main window](docs/screenshots/x64-Ares-main-01.png) |
