// Light unless someone has pressed the switch. Only "dark" is ever saved, in the visitor's own browser; going back to light removes it.
(function () {
  var root = document.documentElement, dark = false;
  root.classList.add('js');
  try { dark = localStorage.getItem('theme') === 'dark'; } catch (e) {}
  function apply() {
    if (dark) { root.dataset.theme = 'dark'; } else { delete root.dataset.theme; }
    var meta = document.querySelector('meta[name="theme-color"]'), button = document.querySelector('.switch');
    if (meta) meta.content = dark ? '#101613' : '#F6F2E9';
    if (button) button.setAttribute('aria-checked', String(dark));
  }
  apply();
  document.addEventListener('DOMContentLoaded', function () {
    apply();
    document.querySelector('.switch').addEventListener('click', function () {
      dark = !dark;
      try { if (dark) { localStorage.setItem('theme', 'dark'); } else { localStorage.removeItem('theme'); } } catch (e) {}
      apply();
    });
  });
})();
