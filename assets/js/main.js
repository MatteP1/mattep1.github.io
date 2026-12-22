// Small progressive enhancements; the page works without JS.
(function () {
  var root = document.documentElement;
  root.classList.add('js');

  // Open links to other sites in a new tab (Markdown links can't set this themselves)
  document.querySelectorAll('a[href^="http"]').forEach(function (a) {
    if (a.host !== location.host) { a.target = '_blank'; a.rel = 'noopener'; }
  });

  // Theme toggle (remembers choice; otherwise follows the OS)
  var themeBtn = document.getElementById('theme-btn');
  if (themeBtn) themeBtn.addEventListener('click', function () {
    var current = root.dataset.theme ||
      (matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light');
    var next = current === 'dark' ? 'light' : 'dark';
    root.dataset.theme = next;
    try { localStorage.setItem('theme', next); } catch (e) {}
  });

  // "Save as PDF": the print stylesheet turns the page into a CV
  var printBtn = document.getElementById('print-btn');
  if (printBtn) printBtn.addEventListener('click', function () { window.print(); });

  // Abstract / BibTeX toggles
  document.querySelectorAll('.pub__actions button[aria-controls]').forEach(function (btn) {
    btn.addEventListener('click', function () {
      var panel = document.getElementById(btn.getAttribute('aria-controls'));
      var open = btn.getAttribute('aria-expanded') === 'true';
      btn.setAttribute('aria-expanded', String(!open));
      panel.hidden = open;
    });
  });

  // Nav border on scroll
  var nav = document.querySelector('.nav');
  var onScroll = function () { nav.classList.toggle('is-scrolled', scrollY > 8); };
  addEventListener('scroll', onScroll, { passive: true });
  onScroll();

  // Highlight current section in the nav, and fade sections in
  var links = {};
  document.querySelectorAll('.nav__links a').forEach(function (a) { links[a.hash.slice(1)] = a; });
  var sections = document.querySelectorAll('.section');
  if ('IntersectionObserver' in window) {
    var spy = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) {
          Object.values(links).forEach(function (a) { a.classList.remove('is-active'); });
          if (links[e.target.id]) links[e.target.id].classList.add('is-active');
        }
      });
    }, { rootMargin: '-40% 0px -55% 0px' });
    var reveal = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (e.isIntersecting) { e.target.classList.add('is-visible'); reveal.unobserve(e.target); }
      });
    }, { rootMargin: '0px 0px -8% 0px' });
    sections.forEach(function (s) { spy.observe(s); s.classList.add('reveal'); reveal.observe(s); });
  }

  var y = document.getElementById('year');
  if (y) y.textContent = new Date().getFullYear();
})();
