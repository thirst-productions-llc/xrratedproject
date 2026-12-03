(function () {
  // Age gate
  var root = document.documentElement;
  var yes = document.getElementById('age-yes');
  if (!root.classList.contains('age-ok') && yes) {
    document.body.style.overflow = 'hidden';
    yes.focus();
    yes.addEventListener('click', function () {
      try { localStorage.setItem('xr_age_ok', '1'); } catch (e) {}
      root.classList.add('age-ok');
      document.body.style.overflow = '';
    });
  }

  // Mobile menu
  var toggle = document.querySelector('.menu-toggle');
  var nav = document.getElementById('site-nav');
  if (toggle && nav) {
    toggle.addEventListener('click', function () {
      var open = nav.classList.toggle('open');
      toggle.setAttribute('aria-expanded', open);
    });
  }

  // Lightbox
  var lb = document.getElementById('lightbox');
  if (!lb) return;
  var links = Array.prototype.slice.call(document.querySelectorAll('.gallery a[data-title]'));
  var img = lb.querySelector('.lb-stage img');
  var title = lb.querySelector('.lb-title');
  var count = lb.querySelector('.lb-count');
  var idx = 0, lastFocus = null;

  function show(i) {
    idx = (i + links.length) % links.length;
    var a = links[idx];
    img.classList.add('loading');
    img.onload = function () { img.classList.remove('loading'); };
    img.src = a.getAttribute('href');
    img.alt = a.dataset.title;
    title.textContent = a.dataset.title;
    count.textContent = (idx + 1) + ' / ' + links.length;
    // preload neighbours
    [idx + 1, idx - 1].forEach(function (n) {
      var p = new Image(); p.src = links[(n + links.length) % links.length].getAttribute('href');
    });
  }
  function open(i) {
    lastFocus = document.activeElement;
    lb.hidden = false;
    document.body.classList.add('lb-open');
    show(i);
    lb.querySelector('.lb-close').focus();
  }
  function close() {
    lb.hidden = true;
    document.body.classList.remove('lb-open');
    img.removeAttribute('src');
    if (lastFocus) lastFocus.focus();
  }

  links.forEach(function (a, i) {
    a.addEventListener('click', function (e) { e.preventDefault(); open(i); });
  });
  lb.querySelector('.lb-close').addEventListener('click', close);
  lb.querySelector('.lb-prev').addEventListener('click', function () { show(idx - 1); });
  lb.querySelector('.lb-next').addEventListener('click', function () { show(idx + 1); });
  lb.addEventListener('click', function (e) { if (e.target === lb) close(); });

  document.addEventListener('keydown', function (e) {
    if (lb.hidden) return;
    if (e.key === 'Escape') close();
    else if (e.key === 'ArrowRight') show(idx + 1);
    else if (e.key === 'ArrowLeft') show(idx - 1);
  });

  // Swipe
  var x0 = null;
  lb.addEventListener('touchstart', function (e) { x0 = e.touches[0].clientX; }, { passive: true });
  lb.addEventListener('touchend', function (e) {
    if (x0 === null) return;
    var dx = e.changedTouches[0].clientX - x0;
    if (Math.abs(dx) > 40) show(idx + (dx < 0 ? 1 : -1));
    x0 = null;
  });

  // Mouse wheel / trackpad scroll steps through the set
  var wheelLock = false;
  lb.addEventListener('wheel', function (e) {
    e.preventDefault();
    if (wheelLock) return;
    var d = Math.abs(e.deltaY) > Math.abs(e.deltaX) ? e.deltaY : e.deltaX;
    if (Math.abs(d) < 20) return;
    show(idx + (d > 0 ? 1 : -1));
    wheelLock = true; setTimeout(function () { wheelLock = false; }, 450);
  }, { passive: false });
})();
