X/R Project - static site
=========================

Plain HTML/CSS/JS. No build step, no WordPress.

Structure
  index.html                      Home
  portfolio/xrproject/index.html  Gallery + lightbox
  about/index.html                About the X/R Project
  about-the-artist/index.html     Artist CV
  assets/site.css, site.js        Shared styles, age gate, menu, lightbox
  images/                         <name>.webp (lightbox, max 2400px) + <name>-thumb.webp (grid, 1040px wide)

URLs match the old WordPress site, so no redirects are needed.

Deploy: Kinsta Static Site Hosting (or Cloudflare Pages) from this repo.
  Build command: none. Publish directory: / (root).

Adding a new artwork:
  1. Make two WebPs from the original (ImageMagick):
       magick in.jpg -auto-orient -strip -resize "2400x2400>" -quality 82 images/NAME.webp
       magick in.jpg -auto-orient -strip -resize "1040x>" -quality 78 images/NAME-thumb.webp
  2. In portfolio/xrproject/index.html, copy one <figure class="work"> block and change
     NAME in href and src, and the title in data-title, alt and figcaption.
