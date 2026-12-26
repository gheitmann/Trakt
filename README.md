# Trakt for MediaPortal 1.39

Trakt plugin for MediaPortal 1.39 (x86 + x64) - unofficial port of the upstream
`trakt/Trakt-for-Mediaportal` plugin.

Trakt for MediaPortal keeps a record of what TV shows and movies you watch and
syncs it with trakt.tv: watched history, ratings, collection, watch list, scrobbling
from My Videos, My TV, MP-TVSeries, Moving Pictures, My Films and OnlineVideos.

## Basis and version

* Upstream repository: https://github.com/trakt/Trakt-for-Mediaportal
* Basis: commit `3f27ea3` ("Trakt Plugin 6.0.7.466 / Release", 30 August 2026)
* Build version: **6.0.8.0** (MediaPortal 1.39 port)
* Assemblies: `TraktPlugin.dll` and `TraktAPI.dll`, both AnyCPU (one build for x86 and x64)
* Note: upstream `master` after merge #129 (22 October 2026) does not compile -
  `TraktAPI.cs` and `TraktSettings.cs` still import the old `TraktAPI.DataStructures`
  namespace while the model classes were renamed to `TraktAPI.DataModels` and some
  type names differ in case. That merge is the reason for basing this port on the
  last release commit instead.

## Package

`dist/Trakt-6.0.9.1-MP139.mpe1` - install via MediaPortal Configuration ->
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
| Client x64 (1.39) | `PluginManager: '...\TraktPlugin.dll' file version: 6.0.8.0`, End loading 640 ms, 0 `SKIN: Missing` |
| Client x86 (1.39) | same, End loading 553 ms, 0 `SKIN: Missing` |
| TraktPlugin.log x64 | `Starting Trakt plugin. Version = '6.0.8.0'`, TMDB configuration fetched, `Unable to login to trakt.tv, access token is not set` (expected, not authorised), 0 exceptions |

## Building

Requirements: Visual Studio Build Tools (MSBuild) and a MediaPortal 1.39
installation.

```
msbuild TraktPlugin/TraktPlugin.csproj /t:Rebuild /p:Configuration=Release /p:Platform=AnyCPU
```

`tools/xmp2_to_template.py`, `MpeIndex.exe` (in `_incoming/`) and `tools/package.py`
build the `.mpe1` from `MPEI/TraktInstaller.xmp2`:
`xmp2_to_template.py` -> `MpeIndex packaging/template.xml packaging/indexed.xml` -> `package.py`.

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
