Fewer YouTube ads, and two fixes.

**Fixed**
- **YouTube video ads** are blocked. YouTube sends its ads from youtube.com itself, inside the same data as the video, so blocking ad addresses can't catch them, and the ad blocker's YouTube rules arrived too late. Sentinel now takes the ads out of that data before YouTube's player reads it. If an ad still starts, it is muted, sped past and skipped, and your volume and speed come back right after. Ads in YouTube's lists and the home page are hidden too. To turn this off on YouTube, use "Block ads and trackers on this site" in the lock menu.
- **New tab**: the cursor goes to the address bar at the top, not the search box in the middle of the page.
- **Mouse Back button**: the side button on your mouse goes back one page, like the toolbar's Back button. Before, one press could go back several pages, because Chromium went back on its own as well as Sentinel.

**Installing**: on 0.9.6 or newer, Sentinel offers this update by itself. On 0.9.5 or older, run **Sentinel-Setup-0.9.16.exe** below once.
