const root = document.documentElement;
const toggle = document.getElementById('theme-toggle');
const preference = window.matchMedia('(prefers-color-scheme: dark)');

function isDark() {
  return root.dataset.theme ? root.dataset.theme === 'dark' : preference.matches;
}

function updateToggle() {
  const mode = isDark() ? 'light' : 'dark';
  toggle.dataset.mode = mode;
  toggle.setAttribute('aria-label', `Switch to ${mode} mode`);
  toggle.setAttribute('title', `Switch to ${mode} mode`);
}

toggle.addEventListener('click', () => {
  const theme = isDark() ? 'light' : 'dark';
  root.dataset.theme = theme;
  try { localStorage.setItem('theme', theme); } catch (_) {}
  updateToggle();
});
preference.addEventListener('change', updateToggle);
updateToggle();
toggle.hidden = false;
