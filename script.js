(function () {
  try {
    var items = document.querySelectorAll('.flow li');
    var bars = document.querySelectorAll('.bar i b');
    items.forEach(function (li, i) { li.style.setProperty('--i', i); });
    var showFlow = function () { items.forEach(function (li) { li.classList.add('in'); }); };
    var fillBars = function () { bars.forEach(function (b) { b.style.width = b.dataset.w; }); };
    if (!('IntersectionObserver' in window)) { showFlow(); fillBars(); return; }
    document.documentElement.classList.add('js');
    var watch = function (el, fn) {
      if (!el) return;
      var io = new IntersectionObserver(function (e) { if (e[0].isIntersecting) { fn(); io.disconnect(); } }, { threshold: .15 });
      io.observe(el);
    };
    watch(document.querySelector('.flow'), showFlow);
    watch(document.querySelector('.bars'), fillBars);
  } catch (err) {
    document.querySelectorAll('.flow li').forEach(function (li) { li.classList.add('in'); });
    document.querySelectorAll('.bar i b').forEach(function (b) { b.style.width = b.dataset.w; });
  }
})();
