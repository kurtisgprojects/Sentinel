Netflix, Disney+, Prime Video and other paid streaming sites now play in Aegis.

**New**
- **Protected video.** Aegis now runs on castlabs' build of Electron, which includes Widevine, the copy protection those sites need. To get it, download **Aegis-Setup-0.9.5.exe** below and run it once. Your tabs, bookmarks, passwords and settings stay as they are. The first time Aegis opens afterwards it fetches Widevine from Google (a few MB), and Settings > Video shows when it's ready.
- These sites send HD (720p to 1080p) to Aegis. 4K on Netflix and similar sites only works in Edge or in their Windows apps, because it needs licences that only Google, Microsoft and Apple get. YouTube 4K and HDR work as before (Settings > Video).
- The engine is Electron 44 (castlabs' newest stable build), one version behind the Electron 45 of 0.9.4.
- Settings > Video links to the installer if your copy doesn't have protected video yet.

**Fixed**
- Running a newer installer over an older update now opens the newer version.

The installer isn't code-signed yet, so Windows may show "Windows protected your PC": click **More info > Run anyway**.
