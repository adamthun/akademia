'use strict';

const catalogue = [...document.querySelectorAll('.academy')];

// The course owns the saved state. Visiting the catalogue never changes it.
function showProgress() {
  for (const card of catalogue) {
    const {storage, total} = card.dataset;
    const link = card.querySelector('[data-lesson]');
    const bar = card.querySelector('.progress');
    const count = Number(total);
    if (!storage || !link || !bar || !Number.isInteger(count) || count < 1) continue;

    const lessons = Array.from({length: count}, (_, i) => i + 1);
    let state;
    try { state = JSON.parse(localStorage.getItem(storage)); } catch {}
    const done = new Set((Array.isArray(state?.done) ? state.done : []).filter(n => lessons.includes(n)));
    const last = lessons.includes(state?.last) ? state.last : 1;
    const next = done.has(last) ? lessons.find(n => !done.has(n)) || 1 : last;
    const finished = done.size === count;
    const started = done.size > 0 || last > 1;

    link.href = link.dataset.lesson + next;
    link.querySelector('span').textContent = finished ? 'Ismétlés' : started ? 'Folytatás · ' + next + '. lecke' : 'Első lecke';
    bar.hidden = !started;
    bar.querySelector('progress').max = count;
    bar.querySelector('progress').value = done.size;
    bar.querySelector('span').textContent = done.size + ' / ' + count + ' lecke kész';
  }
}

showProgress();
window.addEventListener('pageshow', showProgress);
window.addEventListener('storage', showProgress);

const notice = document.getElementById('notice');
const links = [document.querySelector('.brand'), ...catalogue.map(card => card.querySelector('a.course'))];
links.forEach((link, index) => {
  const title = document.createElement('label');
  const line = document.createElement('div');
  const url = document.createElement('input');
  const copy = document.createElement('button');
  line.className = 'shareline';
  title.textContent = link.textContent.trim();
  title.htmlFor = url.id = 'address-' + index;
  url.value = link.href;
  url.readOnly = true;
  url.addEventListener('click', () => url.select());
  copy.textContent = 'Másolás';
  copy.setAttribute('aria-label', title.textContent + ' – link másolása');
  copy.addEventListener('click', async () => {
    try {
      await navigator.clipboard.writeText(url.value);
      notice.textContent = 'A link a vágólapra került.';
    } catch {
      url.focus();
      url.select();
      notice.textContent = 'A kijelölt címet a Másolás paranccsal másolhatod ki.';
    }
  });
  line.append(url, copy);
  document.getElementById('urls').append(title, line);
});

if (typeof document.getElementById('guide').showModal === 'function') {
  document.querySelectorAll('[data-dialog]').forEach(button => {
    button.addEventListener('click', () => {
      notice.textContent = '';
      document.getElementById(button.dataset.dialog).showModal();
    });
  });
  document.querySelector('nav').hidden = false;
}
