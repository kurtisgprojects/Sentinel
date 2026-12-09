YouTube videos load the first time.

**Fixed**
- **YouTube videos that wouldn't start until you reloaded the page.** The ad blocker's YouTube scripts (they keep ads out of the video's data) only work if they run before YouTube's own scripts, but they used to start a moment late. On some videos YouTube's player was already set up by then and got stuck. They now run before the page's own scripts, on every site. The extra ad stripping added in 0.9.16 clashed with them, so it's gone; YouTube ads stay blocked.
- Block lists are refreshed every 2 days instead of every 7, so the YouTube rules keep up with YouTube's changes.

**Installing**: on 0.9.6 or newer, Sentinel offers this update by itself. On 0.9.5 or older, run **Sentinel-Setup-0.9.19.exe** below once.
