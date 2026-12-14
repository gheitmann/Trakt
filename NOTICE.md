# NOTICE

Trakt for MediaPortal 1.39 is an unofficial community port.

## Original project

- Name: Trakt for MediaPortal (MP1 plugin)
- Repository: https://github.com/trakt/Trakt-for-Mediaportal
- Basis: commit 3f27ea3, "Trakt Plugin 6.0.7.466 / Release" (30 August 2026)
- Authors: Damien Haynes (ltfearme) and the Trakt for MediaPortal contributors
- Licence: GNU General Public License v3.0 (see `LICENSE`)

## Changes made for this port

1. Built against the MediaPortal 1.39 assemblies (.NET Framework 4.7.2); the
   packaged plugin assemblies are AnyCPU and run in the x86 and x64 clients alike.
2. Packaging: the upstream `.xmp2` references a standalone `Trakt.exe`
   configuration launcher (x86 and x64 builds of `ConfigLauncher`). Those file
   entries and the desktop shortcut action were removed; configuration is reached
   through MediaPortal Configuration -> Plugins -> Trakt.
3. The package metadata was regenerated for MediaPortal 1.39 via MpeIndex and the
   `.mpe1` is built from the resulting `MediaPortalExtension.xml`.

There are no source changes relative to commit 3f27ea3. Upstream `master` after
merge #129 (22 October 2026) does not build; see `README.md`.

The original code is licensed under GPL v3; this port is distributed under the
same licence.
