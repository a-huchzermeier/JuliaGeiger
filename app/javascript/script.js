(function () {
  var header = document.querySelector('header');
  var menu = document.querySelector('.menu');
  var links = document.querySelectorAll('#main-nav a');

  // Header wird nach dem Hero-Bereich hell und lesbar
  function onScroll() {
    header.classList.toggle('solid', window.scrollY > 80);
  }
  onScroll();
  window.addEventListener('scroll', onScroll, { passive: true });

  // Menü auf dem Handy öffnen und schließen
  function setMenu(open) {
    header.classList.toggle('open', open);
    menu.setAttribute('aria-expanded', open);
    menu.setAttribute('aria-label', open ? 'Menü schließen' : 'Menü öffnen');
  }
  menu.addEventListener('click', function () {
    setMenu(!header.classList.contains('open'));
  });
  links.forEach(function (a) {
    a.addEventListener('click', function () { setMenu(false); });
  });
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') setMenu(false);
  });
})();

