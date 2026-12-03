X/R Project - static site
=========================

1. Unzip this folder.
2. Get the images (one time, BEFORE WordPress is shut down):
   On GitHub: Actions tab > "Fetch images from WordPress" > Run workflow.
   It pulls the 61 image files from the live site and commits them to /images.
   (Locally instead: powershell -ExecutionPolicy Bypass -File .\download-images.ps1)
3. Open index.html in a browser to check everything.
4. Deploy the whole folder (Kinsta Static Site Hosting via GitHub, or Cloudflare Pages drag-and-drop).
   Build command: none. Publish directory: / (root).

URLs match the old WordPress site (/, /portfolio/xrproject/, /about/, /about-the-artist/), so no redirects are needed.

Adding a new artwork: copy one <figure class="work"> block in portfolio/xrproject/index.html,
change the two image filenames and the title in data-title, alt and figcaption.
