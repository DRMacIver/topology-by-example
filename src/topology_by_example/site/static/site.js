/* Topology by Example: row-table filters and the "decide a row" control.
   Pages are complete without this script; it only reveals and drives the controls. The answers
   shown by the decide control are embedded at build time from the Python slice algorithm
   (topology_by_example.slices.decide); nothing is computed here beyond looking them up.
   Licence: Apache-2.0. */
(function () {
  "use strict";

  /* Typeset mathematics inserted after load. MathJax loads asynchronously; until its startup
     has finished, its initial pass will pick up whatever is in the page, so chain on that. */
  function typeset(node) {
    var mj = window.MathJax;
    if (!mj || !node.querySelector(".math")) return;
    var ready = mj.startup && mj.startup.promise ? mj.startup.promise : Promise.resolve();
    ready.then(function () {
      if (mj.typesetPromise) return mj.typesetPromise([node]);
    }).catch(function (err) { if (window.console) console.error("MathJax:", err); });
  }

  function initRowTable(block) {
    var table = block.querySelector("table.rows");
    if (!table || !table.tBodies.length) return;
    var rows = Array.prototype.slice.call(table.tBodies[0].rows);
    var form = block.querySelector("form.filters");
    var apply = function () {};

    if (form) {
      var selects = Array.prototype.slice.call(form.querySelectorAll(".f-props select"));
      var count = form.querySelector(".count");
      apply = function () {
        var checked = form.querySelector('input[type="radio"]:checked');
        var kind = checked ? checked.value : "";
        var shown = 0;
        rows.forEach(function (tr) {
          var code = tr.getAttribute("data-row");
          var ok = !kind || tr.getAttribute("data-kind") === kind;
          for (var i = 0; ok && i < selects.length; i++) {
            var want = selects[i].value;
            if (want && code.charAt(+selects[i].getAttribute("data-index")) !== want) ok = false;
          }
          tr.hidden = !ok;
          if (ok) shown++;
        });
        count.textContent = "Showing " + shown + " of " + rows.length + " rows.";
      };
      form.addEventListener("change", apply);
      form.addEventListener("submit", function (e) { e.preventDefault(); });
      form.hidden = false;
      apply();
    }

    var dec = block.querySelector("section.decide");
    if (!dec) return;
    var dataEl = dec.querySelector("script.decide-data");
    var data = JSON.parse(dataEl.textContent);
    var boxes = Array.prototype.slice.call(dec.querySelectorAll('input[type="checkbox"]'));
    var out = dec.querySelector(".decide-out");

    function update() {
      var code = boxes.map(function (b) { return b.checked ? "1" : "0"; }).join("");
      boxes.forEach(function (b) {
        var st = b.parentNode.querySelector(".toggle-state");
        if (st) st.textContent = b.checked ? "true" : "false";
      });
      var r = data.rows[code];
      if (!r) { out.textContent = "No answer for row " + code + "."; return; }
      if (window.MathJax && MathJax.typesetClear) MathJax.typesetClear([out]);
      out.innerHTML = '<p><code>' + code + '</code> ' + r.html +
        ' · <a class="show-row" href="#row-' + code + '">show in the table</a></p>';
      typeset(out);
    }

    out.addEventListener("click", function (e) {
      var a = e.target.closest ? e.target.closest("a.show-row") : null;
      if (!a || !form) return;
      var tr = document.getElementById(a.getAttribute("href").slice(1));
      if (tr && tr.hidden) { form.reset(); apply(); }
    });
    boxes.forEach(function (b) { b.addEventListener("change", update); });
    dec.hidden = false;
    update();
  }

  function init() {
    Array.prototype.forEach.call(document.querySelectorAll(".rowtable"), initRowTable);
  }
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
  else init();
})();
