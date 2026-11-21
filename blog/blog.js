// Blog: theme toggle (shared with the Flutter portfolio) + article list.
(function () {
  // The portfolio stores its choice through shared_preferences, which on the
  // web is localStorage["flutter.theme_mode"] holding a JSON string.
  var KEY = 'flutter.theme_mode';
  var root = document.documentElement;

  function stored() {
    try { var v = JSON.parse(localStorage.getItem(KEY)); return v === 'light' || v === 'dark' ? v : null; }
    catch (e) { return null; }
  }
  function isDark() {
    var t = root.getAttribute('data-theme');
    if (t) return t === 'dark';
    return window.matchMedia && matchMedia('(prefers-color-scheme: dark)').matches;
  }
  var s = stored();
  if (s) root.setAttribute('data-theme', s);

  var SUN = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="4.5"/><path d="M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4"/></svg>';
  var MOON = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12.8A9 9 0 1 1 11.2 3a7 7 0 0 0 9.8 9.8z"/></svg>';

  function paintButton(btn) {
    var dark = isDark();
    btn.innerHTML = dark ? SUN : MOON;
    btn.setAttribute('aria-label', dark ? 'Passer en mode clair' : 'Passer en mode sombre');
    btn.title = btn.getAttribute('aria-label');
  }

  document.addEventListener('DOMContentLoaded', function () {
    var btn = document.querySelector('.theme-btn');
    if (btn) {
      paintButton(btn);
      btn.addEventListener('click', function () {
        var next = isDark() ? 'light' : 'dark';
        root.setAttribute('data-theme', next);
        try { localStorage.setItem(KEY, JSON.stringify(next)); } catch (e) {}
        paintButton(btn);
      });
    }
    var list = document.getElementById('posts');
    if (list) renderIndex(list);
  });

  // ─── Index page ───
  function esc(t) {
    return String(t).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }
  function fmtDate(iso) {
    var d = new Date(iso + 'T12:00:00');
    return d.toLocaleDateString('fr-FR', { day: 'numeric', month: 'long', year: 'numeric' });
  }

  function renderIndex(list) {
    var search = document.getElementById('search');
    var chips = document.getElementById('chips');
    var activeTag = null;
    var posts = [];

    function draw() {
      var q = (search.value || '').trim().toLowerCase();
      var shown = posts.filter(function (p) {
        if (activeTag && p.tags.indexOf(activeTag) < 0) return false;
        if (!q) return true;
        return (p.title + ' ' + p.summary + ' ' + p.tags.join(' ')).toLowerCase().indexOf(q) >= 0;
      });
      list.innerHTML = shown.length ? shown.map(function (p) {
        return '<a class="card" href="articles/' + esc(p.slug) + '/">' +
          '<div class="meta"><time datetime="' + esc(p.date) + '">' + fmtDate(p.date) + '</time> · ' + esc(p.readingTime) + ' de lecture</div>' +
          '<h2>' + esc(p.title) + '</h2>' +
          '<p>' + esc(p.summary) + '</p>' +
          '<div class="tags">' + p.tags.map(function (t) { return '<span class="tag">' + esc(t) + '</span>'; }).join('') + '</div>' +
          '</a>';
      }).join('') : '<p class="empty">Aucun article ne correspond à cette recherche.</p>';
    }

    function drawChips() {
      var tags = [];
      posts.forEach(function (p) { p.tags.forEach(function (t) { if (tags.indexOf(t) < 0) tags.push(t); }); });
      tags.sort();
      chips.innerHTML = ['<button class="chip" type="button" data-tag="" aria-pressed="true">Tous</button>']
        .concat(tags.map(function (t) { return '<button class="chip" type="button" data-tag="' + esc(t) + '" aria-pressed="false">' + esc(t) + '</button>'; }))
        .join('');
    }

    chips.addEventListener('click', function (e) {
      var b = e.target.closest('.chip');
      if (!b) return;
      activeTag = b.getAttribute('data-tag') || null;
      chips.querySelectorAll('.chip').forEach(function (c) { c.setAttribute('aria-pressed', c === b ? 'true' : 'false'); });
      draw();
    });
    search.addEventListener('input', draw);

    fetch('posts.json', { cache: 'no-cache' })
      .then(function (r) { return r.json(); })
      .then(function (data) {
        posts = data.filter(function (p) { return !p.draft; })
          .sort(function (a, b) { return a.date < b.date ? 1 : -1; });
        drawChips();
        draw();
      })
      .catch(function () { list.innerHTML = '<p class="empty">Impossible de charger les articles.</p>'; });
  }
})();
