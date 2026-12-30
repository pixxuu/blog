const root = document.documentElement;
const toggle = document.getElementById('theme-toggle');
const preference = window.matchMedia('(prefers-color-scheme: dark)');

function updateToggle() {
  const dark = root.dataset.theme ? root.dataset.theme === 'dark' : preference.matches;
  const mode = dark ? 'light' : 'dark';
  const label = `Switch to ${mode} mode`;
  toggle.dataset.mode = mode;
  toggle.setAttribute('aria-label', label);
  toggle.title = label;
}

toggle.addEventListener('click', () => {
  const theme = toggle.dataset.mode;
  root.dataset.theme = theme;
  try { localStorage.setItem('theme', theme); } catch (_) {}
  updateToggle();
});
preference.addEventListener('change', updateToggle);
updateToggle();
toggle.hidden = false;
