/* Topology by Example: the menu button, the listing filters and the "find a page" box, the grid
   page's filters and folding column groups, the filter of the combinations that occur, and the
   "decide a combination" control. Pages are complete
   without this script: every page and listing is reachable and shown in full without it, and
   the controls only a script can drive are not shown (the page's <html> gets the class "js" from
   an inline script in its head, before it is drawn, so nothing shifts when this one runs).

   The decide control has two modes, chosen at build time per study (site/build.py,
   DECIDE_LOOKUP_MAX):
   - "lookup": the package's answer (topology_by_example.slices.decide) for every combination is
     embedded in the page and looked up;
   - "computed": only the study's minimal impossible combinations (in priority order) and basic
     examples are embedded, and decideCombination below runs the same decision procedure: the
     first impossible combination the given one contains; else, for all properties, the designated
     example with every property; else the disjoint sum of the basic examples (without extra axioms)
     above it, if their common properties are exactly the given ones (for a study whose model has
     "combine", their combination by that operator: the product, whose properties are likewise
     those common to its nonempty factors); else, if an implication
     needing extra axioms rules it out and basic examples (with axioms) realise it, independent of
     ZFC; else open (with, if the page embeds one, a witness from the study's conditional spaces
     under an open problem's axiom). decideCombination is a pure function of (model, code); the test suite runs it
     with Node against the package on every combination of every real study (tests/test_site*.py).
   Licence: Apache-2.0. */
(function () {
  "use strict";

  /* ----- the decision procedure (pure; no DOM) */

  function contains(bits, lits) {
    for (var i = 0; i < lits.length; i++) {
      if (bits[lits[i][0]] !== (lits[i][1] === 1)) return false;
    }
    return true;
  }

  function firstContained(entries, bits) {
    for (var i = 0; i < entries.length; i++) if (contains(bits, entries[i].lits)) return i;
    return null;
  }

  /* The basic examples (other than the one with every property) above the combination, when the
     properties they all share are exactly the combination's; else null. */
  function sumWitness(m, bits, zfcOnly) {
    var above = [];
    var meet = bits.map(function () { return true; });
    m.bases.forEach(function (b, i) {
      if (b.top || b.conditional || b.row === null || (zfcOnly && b.requires.length)) return;
      for (var k = 0; k < bits.length; k++) if (bits[k] && b.row.charAt(k) !== "1") return;
      above.push(i);
      for (var j = 0; j < bits.length; j++) meet[j] = meet[j] && b.row.charAt(j) === "1";
    });
    if (!above.length) return null;
    for (var q = 0; q < bits.length; q++) if (meet[q] !== bits[q]) return null;
    return above;
  }

  /* What a witness waits on: the checked study-profile metadata, including
     exceptions where one summand settles another's missing negative value. */
  function witnessAwaiting(m, bases) {
    var checked = m.witnessVerification && m.witnessVerification[bases.join(",")];
    if (checked) return checked.awaiting.slice();
    var out = [];
    bases.forEach(function (i) {
      if (!m.bases[i].verified) out = out.concat(m.bases[i].awaiting || ["space:" + m.bases[i].id]);
    });
    if (bases.length > 1) out = out.concat(m.sumUnverified);
    return out;
  }

  function normalAwaiting(keys) {
    var spaces = [], values = [], theorems = [];
    keys.forEach(function (k) {
      if (k.indexOf("space:") === 0) { if (spaces.indexOf(k) < 0) spaces.push(k); }
      else if (k.indexOf("value:") === 0) { if (values.indexOf(k) < 0) values.push(k); }
      else if (theorems.indexOf(k) < 0) theorems.push(k);
    });
    values.sort(); theorems.sort();
    return spaces.concat(values, theorems);
  }

  function witnessVerified(m, bases, awaiting) {
    var checked = m.witnessVerification && m.witnessVerification[bases.join(",")];
    if (checked) return checked.verified;
    return !awaiting.length && bases.every(function (i) { return m.bases[i].verified; });
  }

  function entryAwaiting(e) { return e.awaiting.slice(); }

  function decideCombination(m, code) {
    if (m.mode === "sparse") {
      if (code.length !== m.n || /[^01]/.test(code)) throw new Error("Invalid study combination");
      return Object.prototype.hasOwnProperty.call(m.answers, code) ? m.answers[code] : m.outside;
    }
    var bits = code.split("").map(function (ch) { return ch === "1"; });
    var d = { kind: null, direction: null, imp: null, cimp: null, bases: null, cbases: null,
              problems: [], awaiting: [] };
    var imp = firstContained(m.impossible, bits);
    if (imp !== null) {
      var e = m.impossible[imp];
      d.imp = imp;
      if (e.verified) d.kind = "refuted";
      else { d.kind = "expected"; d.direction = "refuted"; d.awaiting = normalAwaiting(entryAwaiting(e)); }
      return d;
    }
    var witness = null;
    if (bits.every(function (b) { return b; })) {
      m.bases.forEach(function (b, i) { if (b.top) witness = [i]; });
    } else {
      witness = sumWitness(m, bits, true);
    }
    if (witness !== null) {
      d.bases = witness;
      var aw = normalAwaiting(witnessAwaiting(m, witness));
      if (witnessVerified(m, witness, aw)) d.kind = "witness";
      else { d.kind = "expected"; d.direction = "witness"; d.awaiting = aw; }
      return d;
    }
    var cimp = firstContained(m.conditional, bits);
    var cw = sumWitness(m, bits, false);
    if (cw !== null && !cw.some(function (i) { return m.bases[i].requires.length; })) cw = null;
    d.cimp = cimp;
    if (cimp !== null && cw !== null) {
      d.bases = cw;
      var awi = witnessAwaiting(m, cw).concat(m.conditional[cimp].verified ? [] : entryAwaiting(m.conditional[cimp]));
      awi = normalAwaiting(awi);
      if (witnessVerified(m, cw, awi) && m.conditional[cimp].verified) d.kind = "independent";
      else { d.kind = "expected"; d.direction = "independent"; d.awaiting = awi; }
      return d;
    }
    d.kind = "open";
    d.cbases = cw;
    /* a witness from the study's conditional spaces under an open problem's axiom (embedded) */
    var cwe = m.conditionalWitnesses && m.conditionalWitnesses[code];
    if (cw === null && cwe) { d.cbases = cwe.bases; d.caxioms = cwe.axioms; }
    m.problems.forEach(function (p, i) { if (contains(bits, p.lits)) d.problems.push(i); });
    return d;
  }

  /* ----- rendering an answer */

  function mark(m, state, text) {
    return '<span class="nv nv-' + state + '"><span class="nv-mark" aria-hidden="true">' +
      m.marks[state] + "</span> " + text + "</span>";
  }

  function awaitingHtml(m, keys) {
    if (!keys.length) return "";
    return ' <span class="awaiting">(awaiting ' + keys.map(function (k) {
      return k.split(":")[0] + " “" + m.names[k] + "”";
    }).join(", ") + ")</span>";
  }

  /* an example in a sentence: one space by its name as a subject ("the Sorgenfrey line"), a sum (or,
     for a study that combines its basic examples by products, a product: the model's "combine") by
     its arguments' names */
  function sumHtml(m, bases) {
    if (bases.length === 1 && m.bases[bases[0]].subject) return m.bases[bases[0]].subject;
    var symbol = m.combine ? m.combine.symbol : "⊔";
    /* a member of a family is named by its example where it is one of several (its "arg") */
    return bases.map(function (i) { return m.bases[i].arg || m.bases[i].html; }).join(" " + symbol + " ");
  }

  function axiomsHtml(m, bases) {
    var seen = [];
    bases.forEach(function (i) {
      m.bases[i].requires.forEach(function (a) { if (seen.indexOf(a) < 0) seen.push(a); });
    });
    seen.sort();
    return seen.map(function (a) { return m.axioms[a]; }).join(" and ");
  }

  function decisionHtml(m, d, code) {
    if (m.mode === "sparse") return d.html;
    var dir = d.kind === "expected" ? d.direction : d.kind;
    var shown = d.kind !== "expected" || m.drafts;
    var out = "";
    if (dir === "refuted") {
      var e = m.impossible[d.imp];
      var why = shown && e.why ? ", " + e.why : "";
      // a chain ends with its list of theorems, which takes no full stop
      out = '<span class="res res-refuted">Impossible:</span> it is <a href="#x-' + m.study + '-' + e.key + '">' +
        e.phrase + "</a>" + why + (/<\/ol>$/.test(why) ? "" : ".");
      if (d.kind === "expected") out = mark(m, "expected", "Expected impossible, not yet formalised") +
        awaitingHtml(m, d.awaiting) + "<br>" + out;
      return out;
    }
    if (dir === "witness") {
      out = '<span class="res res-witness">Occurs:</span> ' + (shown ? "for example " + sumHtml(m, d.bases) + "; " : "") +
        '<a href="#c-' + m.study + '-' + code + '">in the list</a>.';
      if (d.kind === "expected") out = mark(m, "expected", "Expected to occur, not yet formalised") +
        awaitingHtml(m, d.awaiting) + "<br>" + out;
      return out;
    }
    if (dir === "independent") {
      var c = m.conditional[d.cimp];
      out = '<span class="res res-independent">Independent of ZFC:</span> ';
      if (shown) out += "it occurs assuming " + axiomsHtml(m, d.bases) + ", for example " + sumHtml(m, d.bases) +
        "; it is impossible assuming " + c.axioms.join(" and ") + ", " + c.why + ".";
      if (d.kind === "expected") out = mark(m, "expected", "Expected independent of ZFC, not yet formalised") +
        awaitingHtml(m, d.awaiting) + "<br>" + out;
      return out;
    }
    out = mark(m, "open", "Open: neither an example nor a proof that there is none is known.");
    d.problems.forEach(function (i) {
      out += " Whether a space has this combination is " + m.problems[i].html + ".";
    });
    if (d.cbases) {
      var ok = m.conditionalWitnessVerified && m.conditionalWitnessVerified[code] === true;
      var ax = d.caxioms ? d.caxioms.map(function (a) { return m.axioms[a]; }).join(" and ") : axiomsHtml(m, d.cbases);
      if (ok || m.drafts) out += " It occurs assuming " + ax + ", for example " + sumHtml(m, d.cbases) + ".";
      else out += " It is expected to occur assuming " + ax + ".";
    }
    if (d.cimp !== null) {
      var ce = m.conditional[d.cimp];
      if (ce.verified || m.drafts) out += " It is impossible assuming " + ce.axioms.join(" and ") + ", " + ce.why + ".";
    }
    var key = d.problems.length ? m.problems[d.problems[0]].key : code;
    return out + ' <a href="#o-' + m.study + '-' + key + '">In the list</a>.';
  }

  /* ----- the page */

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

  function initFilter(block) {
    var form = block.querySelector("form.filters");
    if (!form) return null;
    var items = Array.prototype.slice.call(block.querySelectorAll(".occurring li[data-combo]"));
    var groups = Array.prototype.slice.call(block.querySelectorAll(".occurring .occ-group"));
    var selects = Array.prototype.slice.call(form.querySelectorAll(".f-props select"));
    var count = form.querySelector(".count");
    function apply() {
      var shown = 0;
      items.forEach(function (li) {
        var code = li.getAttribute("data-combo");
        var ok = true;
        for (var i = 0; ok && i < selects.length; i++) {
          var want = selects[i].value;
          if (want && code.charAt(+selects[i].getAttribute("data-index")) !== want) ok = false;
        }
        li.hidden = !ok;
        if (ok) shown++;
      });
      /* hide a group heading (and its list) when none of its combinations is shown */
      groups.forEach(function (h) {
        var list = h.nextElementSibling;
        var any = list && list.querySelector("li[data-combo]:not([hidden])");
        h.hidden = !any;
        if (list) list.hidden = !any;
      });
      var fixed = selects.some(function (s) { return s.value; });
      count.textContent = fixed
        ? "Showing " + shown + " of the " + items.length + " combinations that occur."
        : "All " + items.length + " combinations that occur are shown.";
    }
    form.addEventListener("change", apply);
    form.addEventListener("submit", function (e) { e.preventDefault(); });
    form.hidden = false;
    apply();
    return { form: form, apply: apply };
  }

  function initDecide(block, filter) {
    var dec = block.querySelector("section.decide");
    if (!dec) return;
    var model = JSON.parse(dec.querySelector("script.decide-data").textContent);
    var boxes = Array.prototype.slice.call(dec.querySelectorAll('input[type="checkbox"]'));
    var out = dec.querySelector(".decide-out");

    function update() {
      var code = boxes.map(function (b) { return b.checked ? "1" : "0"; }).join("");
      boxes.forEach(function (b) {
        var st = b.parentNode.querySelector(".toggle-state");
        if (st) st.textContent = b.checked ? "yes" : "no";
      });
      var d = model.mode === "lookup" ? model.answers[code] : decideCombination(model, code);
      if (window.MathJax && MathJax.typesetClear) MathJax.typesetClear([out]);
      out.innerHTML = d ? "<div>" + decisionHtml(model, d, code) + "</div>" : "<p>No answer for this combination.</p>";
      typeset(out);
    }

    /* following a link to a combination the filter hides clears the filter */
    out.addEventListener("click", function (e) {
      var a = e.target.closest ? e.target.closest('a[href^="#"]') : null;
      if (!a || !filter) return;
      var target = document.getElementById(a.getAttribute("href").slice(1));
      if (target && target.hidden) { filter.form.reset(); filter.apply(); }
    });
    boxes.forEach(function (b) { b.addEventListener("change", update); });
    dec.hidden = false;
    update();
  }

  /* ----- the menu, listing filters and the "find a page" box */

  /* Text for matching: lower case, without accents ("Lindelöf" matches "lindelof"). */
  function fold(text) {
    var t = String(text).toLowerCase();
    return t.normalize ? t.normalize("NFD").replace(/[\u0300-\u036f]/g, "") : t;
  }

  function matches(haystack, query) {
    var words = fold(query).split(/\s+/).filter(Boolean);
    var h = fold(haystack);
    return words.every(function (w) { return h.indexOf(w) >= 0; });
  }

  /* On narrow screens the sidebar is behind the Menu button (without a script, behind a link to it). */
  function initMenu() {
    var button = document.querySelector(".menu-button");
    var nav = document.getElementById("site-nav");
    if (!button || !nav) return;
    nav.setAttribute("tabindex", "-1");
    function setOpen(open, focus) {
      nav.classList.toggle("open", open);
      button.setAttribute("aria-expanded", open ? "true" : "false");
      /* focus the menu itself (not its search box, which would raise a phone's keyboard): the
         next Tab reaches its first control */
      if (open && focus) nav.focus();
      if (!open && focus) button.focus();
    }
    button.addEventListener("click", function () {
      setOpen(button.getAttribute("aria-expanded") !== "true", true);
    });
    document.addEventListener("keydown", function (e) {
      if (e.key === "Escape" && nav.classList.contains("open")) setOpen(false, true);
    });
    /* following a link to this page's own content closes the menu */
    nav.addEventListener("click", function (e) {
      var a = e.target.closest ? e.target.closest("a") : null;
      if (a && nav.classList.contains("open")) setOpen(false, false);
    });
  }

  /* A filter box narrows the items (data-filter) of its listing; a group (data-filter-group) with
     no item left is hidden. */
  function initListFilter(box) {
    var target = document.getElementById(box.getAttribute("data-filter-target"));
    var input = box.querySelector("input");
    var count = box.querySelector(".filter-count");
    if (!target || !input) return;
    var items = Array.prototype.slice.call(target.querySelectorAll("[data-filter]"));
    var groups = Array.prototype.slice.call(target.querySelectorAll("[data-filter-group]"));
    function apply() {
      var q = input.value.trim();
      var shown = 0;
      items.forEach(function (el) {
        var ok = !q || matches(el.getAttribute("data-filter"), q);
        el.hidden = !ok;
        if (ok) shown++;
      });
      groups.forEach(function (g) { g.hidden = !g.querySelector("[data-filter]:not([hidden])"); });
      count.textContent = q ? (shown ? shown + " of " + items.length + " shown." : "Nothing matches.") : "";
    }
    input.addEventListener("input", apply);
    apply();
  }

  /* ----- the grid page: a filter on the spaces, properties a space must have or lack, folding a
     group of columns. The table itself is the data: a row's text (name and other names) is its
     data-filter, a cell's value the first letter of its class (t, f, i: independent, u: open). */

  /* Is a row shown? ``codes`` is the row's values (one letter per column), ``conds`` the chosen
     [column, wanted] pairs: a space "has" a property when its cell is true and "lacks" it when it is
     false (an open or independent cell matches neither). Pure: the test suite runs it with Node. */
  function gridRowMatches(text, codes, query, conds) {
    if (query && !matches(text, query)) return false;
    for (var i = 0; i < conds.length; i++) {
      if (codes.charAt(conds[i][0]) !== (conds[i][1] ? "t" : "f")) return false;
    }
    return true;
  }

  function initGrid(tools) {
    var table = document.getElementById(tools.getAttribute("data-grid"));
    if (!table || !table.tBodies.length) return;
    var all = [];
    Array.prototype.forEach.call(table.tBodies, function (b) { all = all.concat(Array.prototype.slice.call(b.rows)); });
    /* a family's heading row (class family-row) is no space: it is shown when one of its members
       (the rows after it, up to the next row that is not a member) is; a group's heading row (class
       space-group-row, first in its tbody) is shown when one of the group's spaces is */
    var families = all.filter(function (r) { return r.classList.contains("family-row"); });
    var groupRows = all.filter(function (r) { return r.classList.contains("space-group-row"); });
    var rows = all.filter(function (r) {
      return !r.classList.contains("family-row") && !r.classList.contains("space-group-row");
    });
    var texts = rows.map(function (r) { return r.getAttribute("data-filter") || r.cells[0].textContent; });
    var codes = rows.map(function (r) {
      var s = "";
      for (var j = 1; j < r.cells.length; j++) s += r.cells[j].className.charAt(0) || "-";
      return s;
    });
    var input = tools.querySelector("#grid-filter");
    var senses = Array.prototype.slice.call(tools.querySelectorAll(".cond-sense"));
    var props = Array.prototype.slice.call(tools.querySelectorAll(".cond-prop"));
    var count = tools.querySelector(".filter-count");
    var head = table.tHead.rows[1];

    function apply() {
      var q = input ? input.value.trim() : "";
      var conds = [];
      props.forEach(function (p, i) { if (p.value !== "") conds.push([+p.value, senses[i].value === "1"]); });
      var shown = 0;
      rows.forEach(function (r, k) {
        var ok = gridRowMatches(texts[k], codes[k], q, conds);
        r.hidden = !ok;
        if (ok) shown++;
      });
      families.forEach(function (f) {
        var any = false;
        for (var r = f.nextElementSibling; r && r.classList.contains("member-row"); r = r.nextElementSibling) {
          if (!r.hidden) { any = true; break; }
        }
        f.hidden = !any;
      });
      groupRows.forEach(function (g) {
        g.hidden = !Array.prototype.some.call(g.parentNode.rows, function (r) {
          return r !== g && !r.classList.contains("family-row") && !r.hidden;
        });
      });
      count.textContent = (q || conds.length)
        ? (shown ? shown + " of " + rows.length + " spaces shown." : "No space matches.") : "";
    }
    if (input) input.addEventListener("input", apply);
    senses.concat(props).forEach(function (s) { s.addEventListener("change", apply); });

    /* Folding a group: its first column stays as a narrow stub (so the other columns keep their
       places), the others are hidden, and the heading shrinks to the button. */
    Array.prototype.forEach.call(table.querySelectorAll("th.group"), function (th) {
      var button = th.querySelector(".group-toggle");
      if (!button) return;
      var start = +th.getAttribute("data-start");
      var span = +th.getAttribute("data-span");
      var label = button.querySelector(".sr-only");
      var mark = button.querySelector("[aria-hidden]");
      var name = label ? label.textContent.replace(/^Hide the columns of /, "") : "";
      button.addEventListener("click", function () {
        var fold = button.getAttribute("aria-expanded") === "true";
        button.setAttribute("aria-expanded", fold ? "false" : "true");
        if (label) label.textContent = (fold ? "Show" : "Hide") + " the columns of " + name;
        if (mark) mark.textContent = fold ? "+" : "−";
        th.classList.toggle("folded", fold);
        th.colSpan = fold ? 1 : span;
        families.concat(groupRows).forEach(function (f) { f.cells[0].colSpan += fold ? 1 - span : span - 1; });
        [head].concat(rows).forEach(function (r) {
          var off = r === head ? 0 : 1;
          for (var j = 0; j < span; j++) {
            var cell = r.cells[off + start + j];
            if (!cell) continue;
            if (j === 0) cell.classList.toggle("stub", fold);
            else cell.hidden = fold;
          }
        });
      });
    });

    /* Folding a group of rows: the group's heading stays, its spaces are hidden (by the class
       "folded" on its tbody, so that the filters' choices are kept). */
    groupRows.forEach(function (g) {
      var button = g.querySelector(".row-group-toggle");
      if (!button) return;
      var label = button.querySelector(".sr-only");
      var mark = button.querySelector("[aria-hidden]");
      var name = label ? label.textContent.replace(/^Hide the spaces of /, "") : "";
      button.addEventListener("click", function () {
        var fold = button.getAttribute("aria-expanded") === "true";
        button.setAttribute("aria-expanded", fold ? "false" : "true");
        if (label) label.textContent = (fold ? "Show" : "Hide") + " the spaces of " + name;
        if (mark) mark.textContent = fold ? "+" : "−";
        g.parentNode.classList.toggle("folded", fold);
      });
    });

    /* Hovering a cell names it (kept out of the markup: 10,000 titles would double the page). */
    table.addEventListener("mouseover", function (e) {
      var a = e.target.closest ? e.target.closest("td a") : null;
      if (!a || a.title) return;
      var td = a.parentNode;
      var th = head.cells[td.cellIndex - 1];
      a.title = td.parentNode.cells[0].textContent.trim() + " — " + (th ? th.textContent.trim() : "") +
        ": " + a.textContent.trim();
    });
    apply();
  }

  /* The sidebar's "find a page" box: loads the site's index (a script, so that it works from
     file:// too) when first used, and lists the pages whose name or other names match. */
  var FIND_MAX = 12;
  function initQuickFind(box) {
    var input = box.querySelector("input");
    var list = box.querySelector(".quick-find-results");
    var status = box.querySelector("#quick-find-status");
    var root = box.getAttribute("data-root") || "";
    var loading = false;
    function load(then) {
      if (window.TBX_SEARCH) return then();
      if (loading) return;
      loading = true;
      var s = document.createElement("script");
      s.src = box.getAttribute("data-index");
      s.onload = then;
      document.head.appendChild(s);
    }
    function esc(t) {
      return String(t).replace(/[&<>"]/g, function (c) { return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]; });
    }
    function show() {
      var q = input.value.trim();
      if (!q || !window.TBX_SEARCH) { list.hidden = true; list.innerHTML = ""; status.textContent = ""; return; }
      var hits = window.TBX_SEARCH.filter(function (x) { return matches(x.n + " | " + x.a.join(" | "), q); });
      /* names that start with the query first */
      var fq = fold(q);
      hits.sort(function (a, b) { return (fold(a.n).indexOf(fq) === 0 ? 0 : 1) - (fold(b.n).indexOf(fq) === 0 ? 0 : 1); });
      list.innerHTML = hits.slice(0, FIND_MAX).map(function (x) {
        return '<li><a href="' + esc(root + x.h) + '"><span class="qf-kind">' + esc(x.k) + "</span> " + esc(x.n) + "</a></li>";
      }).join("") || '<li class="qf-none">Nothing matches.</li>';
      list.hidden = false;
      status.textContent = hits.length ? hits.length + (hits.length === 1 ? " page matches" : " pages match") +
        (hits.length > FIND_MAX ? "; the first " + FIND_MAX + " are listed." : ".") : "Nothing matches.";
    }
    input.addEventListener("focus", function () { load(show); });
    input.addEventListener("input", function () { load(show); });
    input.addEventListener("keydown", function (e) {
      if (e.key === "Enter") {
        var a = list.querySelector("a");
        if (a) { e.preventDefault(); window.location.href = a.getAttribute("href"); }
      } else if (e.key === "ArrowDown") {
        var first = list.querySelector("a");
        if (first) { e.preventDefault(); first.focus(); }
      }
    });
    list.addEventListener("keydown", function (e) {
      var links = Array.prototype.slice.call(list.querySelectorAll("a"));
      var i = links.indexOf(document.activeElement);
      if (i < 0) return;
      if (e.key === "ArrowDown" && i + 1 < links.length) { e.preventDefault(); links[i + 1].focus(); }
      if (e.key === "ArrowUp") { e.preventDefault(); (i > 0 ? links[i - 1] : input).focus(); }
    });
  }

  // A link to an item inside a closed <details> (an implication in the list beneath a study's
  // diagram) opens it, on arrival and on navigation within the page; without the script the
  // link still lands on the <details>.
  function openTarget() {
    var id = decodeURIComponent(location.hash.slice(1));
    var el = id && document.getElementById(id);
    if (!el) return;
    var opened = false;
    for (var p = el.parentElement; p; p = p.parentElement) {
      if (p.tagName === "DETAILS" && !p.open) { p.open = true; opened = true; }
    }
    if (opened) el.scrollIntoView();
  }

  function initTargets() {
    openTarget();
    window.addEventListener("hashchange", openTarget);
    // a link to the fragment already in the address bar fires no hashchange
    document.addEventListener("click", function (e) {
      var a = e.target.closest && e.target.closest('a[href^="#"]');
      if (a) setTimeout(openTarget, 0);
    });
  }

  /* ----- open problems browser (problems/index.html) and biased random picker */

  function filterOpenProblems(list, opts) {
    var q = (opts.q || "").trim();
    var tier = opts.tier || "";
    var domain = opts.domain || "";
    var ty = opts.type || "";
    var prov = opts.prov || "";
    var st = opts.status || "open";
    return list.filter(function (x) {
      if (st !== "all" && x.st !== st) return false;
      if (tier && x.g !== tier) return false;
      if (domain && x.d !== domain) return false;
      if (ty && x.ty !== ty) return false;
      if (prov && x.p !== prov) return false;
      if (q && !matches(x.i + " | " + x.t + " | " + x.au + " | " + x.dl + " | " + x.src + " | " + x.ln, q)) return false;
      return true;
    });
  }

  function problemWeight(x, bias) {
    if (bias === "flagship") return Math.exp(4.0 * ((x.sc - 55) / 44.0));
    if (bias === "accessible") {
      var w = Math.exp(3.0 * ((100 - x.sc) / 45.0));
      if (x.p !== "literature") w *= 2.5;
      if (x.ty === "zfc") w *= 1.5;
      return w;
    }
    if (bias === "frontier") return x.p === "frontier-mined" ? 12.0 : (x.p === "literature-and-frontier" ? 6.0 : 1.0);
    if (bias === "zfc") return x.ty === "zfc" ? 5.0 : 1.0;
    return 1.0;
  }

  function pickWeightedProblem(list, bias, randFn) {
    if (!list || !list.length) return null;
    var rnd = randFn || Math.random;
    var total = 0;
    var weights = list.map(function (x) { var w = problemWeight(x, bias); total += w; return w; });
    var target = rnd() * total;
    var acc = 0;
    for (var i = 0; i < list.length; i++) {
      acc += weights[i];
      if (acc >= target) return list[i];
    }
    return list[list.length - 1];
  }

  /* ----- shared numbered pagination bar (problems/index.html & problems/resolved/) */

  function paginationItems(page, totalPages) {
    var out = [];
    if (totalPages <= 9) {
      for (var i = 1; i <= totalPages; i++) out.push(i);
      return out;
    }
    var wanted = {};
    wanted[1] = true;
    wanted[totalPages] = true;
    var lo = Math.max(1, page - 2);
    var hi = Math.min(totalPages, page + 2);
    for (var p = lo; p <= hi; p++) wanted[p] = true;
    var ordered = Object.keys(wanted).map(function (k) { return parseInt(k, 10); }).sort(function (a, b) { return a - b; });
    for (var j = 0; j < ordered.length; j++) {
      var cur = ordered[j];
      if (out.length) {
        var prev = out[out.length - 1];
        if (typeof prev === "number") {
          var gap = cur - prev;
          if (gap === 2) out.push(prev + 1);
          else if (gap > 2) out.push(null);
        }
      }
      out.push(cur);
    }
    return out;
  }

  function renderPaginationBar(container, pageZero, totalPages, onPage) {
    if (!container) return;
    container.innerHTML = "";
    if (totalPages <= 1) {
      container.hidden = true;
      return;
    }
    container.hidden = false;
    var current = pageZero + 1;

    function makeBtn(label, targetZero, disabled, active, ariaLabel) {
      var btn = document.createElement("button");
      btn.type = "button";
      btn.className = "op-btn op-btn-sm" + (active ? " op-btn-primary" : "");
      btn.textContent = label;
      if (ariaLabel) btn.setAttribute("aria-label", ariaLabel);
      if (active) btn.setAttribute("aria-current", "page");
      btn.disabled = disabled;
      if (!disabled && !active) {
        btn.addEventListener("click", function () { onPage(targetZero); });
      }
      return btn;
    }

    container.appendChild(makeBtn("Previous", pageZero - 1, current <= 1, false, "Previous page"));
    paginationItems(current, totalPages).forEach(function (item) {
      if (item === null) {
        var ell = document.createElement("span");
        ell.className = "op-page-ellipsis";
        ell.setAttribute("aria-hidden", "true");
        ell.textContent = "…";
        container.appendChild(ell);
      } else {
        container.appendChild(makeBtn(String(item), item - 1, false, item === current, "Page " + item));
      }
    });
    container.appendChild(makeBtn("Next", pageZero + 1, current >= totalPages, false, "Next page"));
  }

  function scrollIntoViewIfAbove(el) {
    if (!el || !el.getBoundingClientRect) return;
    if (el.getBoundingClientRect().top < 0) el.scrollIntoView({ behavior: "smooth", block: "start" });
  }

  function initProblemBrowser(sec) {
    var root = sec.getAttribute("data-root") || "";
    var form = document.getElementById("op-filters");
    var qEl = document.getElementById("op-q");
    var tierEl = document.getElementById("op-tier");
    var domEl = document.getElementById("op-domain");
    var typeEl = document.getElementById("op-type");
    var provEl = document.getElementById("op-prov");
    var statusEl = document.getElementById("op-status");
    var topToolbar = document.getElementById("op-toolbar-top");
    var bottomToolbar = document.getElementById("op-toolbar-bottom");
    var countEl = document.getElementById("op-count");
    var countBottomEl = document.getElementById("op-count-bottom");
    var tbody = document.getElementById("op-tbody");
    var pagerTop = document.getElementById("op-pager");
    var pagerBottom = document.getElementById("op-pager-bottom");
    var randBtn = document.getElementById("op-random-btn");
    var randBias = document.getElementById("op-random-bias");
    var PAGE_SIZE = 50;
    var page = 0;
    var filtered = [];

    function esc(t) {
      return String(t).replace(/[&<>"]/g, function (c) { return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]; });
    }

    function goToPage(targetZero, scrollUp) {
      page = targetZero;
      renderPage();
      if (scrollUp) scrollIntoViewIfAbove(topToolbar);
    }

    function renderPage() {
      var total = filtered.length;
      var pages = Math.max(1, Math.ceil(total / PAGE_SIZE));
      if (page >= pages) page = pages - 1;
      if (page < 0) page = 0;
      var start = page * PAGE_SIZE;
      var slice = filtered.slice(start, start + PAGE_SIZE);
      if (!total) {
        countEl.textContent = "No matching problems.";
        tbody.innerHTML = '<tr><td colspan="7" class="muted">No problems match the current filters.</td></tr>';
      } else {
        var pageSuffix = pages > 1 ? " (page " + (page + 1) + " of " + pages + ")" : "";
        countEl.textContent = "Showing " + (start + 1) + "–" + (start + slice.length) + " of " + total.toLocaleString() + " matching problem" + (total === 1 ? "" : "s") + pageSuffix + ".";
        tbody.innerHTML = slice.map(function (x) {
          var href = esc(root + "problems/" + x.s + ".html");
          var domHref = esc(root + "problems/domain/" + x.d + ".html");
          var au = x.au ? '<span class="op-authors"> — ' + esc(x.au) + "</span>" : "";
          var stLabel = x.st === "solved" ? "Solved" : "Open";
          return (
            "<tr>" +
            '<td class="op-cell-id"><a href="' + href + '"><code>' + esc(x.i) + "</code></a></td>" +
            '<td><span class="op-pill op-pill-tier op-tier-' + esc(x.g.toLowerCase()) + '">' + esc(x.g) + " · " + esc(x.sc) + "</span></td>" +
            '<td><a href="' + href + '">' + (x.th || esc(x.t)) + "</a>" + au + "</td>" +
            '<td><a href="' + domHref + '">' + (x.dlh || esc(x.dl)) + "</a></td>" +
            '<td><span class="op-pill op-pill-type">' + esc(x.tyl) + "</span></td>" +
            "<td>" + esc(x.pl) + "</td>" +
            '<td><span class="op-pill op-pill-status op-status-' + esc(x.st) + '">' + stLabel + "</span></td>" +
            "</tr>"
          );
        }).join("");
      }
      renderPaginationBar(pagerTop, page, pages, function (p) { goToPage(p, false); });
      if (bottomToolbar) {
        bottomToolbar.hidden = pages <= 1;
        if (countBottomEl) countBottomEl.textContent = "Page " + (page + 1) + " of " + pages;
        renderPaginationBar(pagerBottom, page, pages, function (p) { goToPage(p, true); });
      }
    }

    function apply() {
      var data = window.TBX_PROBLEMS || [];
      filtered = filterOpenProblems(data, {
        q: qEl ? qEl.value : "",
        tier: tierEl ? tierEl.value : "",
        domain: domEl ? domEl.value : "",
        type: typeEl ? typeEl.value : "",
        prov: provEl ? provEl.value : "",
        status: statusEl ? statusEl.value : "open"
      });
      page = 0;
      renderPage();
    }

    if (form) form.addEventListener("submit", function (e) { e.preventDefault(); });
    [qEl, tierEl, domEl, typeEl, provEl, statusEl].forEach(function (el) {
      if (!el) return;
      el.addEventListener(el.tagName === "INPUT" ? "input" : "change", apply);
    });
    if (randBtn) {
      randBtn.addEventListener("click", function () {
        var pool = filtered.length ? filtered : (window.TBX_PROBLEMS || []).filter(function (x) { return x.st === "open"; });
        var bias = randBias ? randBias.value : "uniform";
        var picked = pickWeightedProblem(pool, bias);
        if (picked) window.location.href = root + "problems/" + picked.s + ".html";
      });
    }
    var initialized = false;
    function boot() {
      if (initialized) return;
      initialized = true;
      apply();
    }
    if (window.TBX_PROBLEMS) {
      boot();
    } else {
      document.addEventListener("DOMContentLoaded", function () { if (window.TBX_PROBLEMS) boot(); });
      window.addEventListener("load", boot);
    }
  }

  /* ----- verified resolutions log browser (problems/resolved/) */

  function filterResolvedLog(list, opts) {
    var q = (opts.q || "").trim();
    var res = opts.resolution || "";
    var contrib = opts.contributor || "";
    var agent = opts.agent || "";
    return list.filter(function (x) {
      if (res && x.res !== res) return false;
      if (contrib && x.c !== contrib) return false;
      if (agent && x.a !== agent) return false;
      if (q && !matches(
        x.i + " | " + x.t + " | " + x.dt + " | " + x.rl + " | " + x.c + " | " + x.gh + " | " + x.a + " | " + x.ld,
        q
      )) return false;
      return true;
    });
  }

  function initResolvedBrowser(sec) {
    var root = sec.getAttribute("data-root") || "";
    var pageSize = parseInt(sec.getAttribute("data-page-size") || "50", 10) || 50;
    var form = document.getElementById("op-res-filters");
    var qEl = document.getElementById("op-res-q");
    var typeEl = document.getElementById("op-res-type");
    var contribEl = document.getElementById("op-res-contrib");
    var agentEl = document.getElementById("op-res-agent");
    var clearBtn = document.getElementById("op-res-clear");
    var staticToolbar = document.getElementById("op-res-static-toolbar");
    var staticBottom = document.getElementById("op-res-static-bottom");
    var staticTbody = document.getElementById("op-res-static-tbody");
    var filteredToolbar = document.getElementById("op-res-filtered-toolbar");
    var filteredBottom = document.getElementById("op-res-filtered-bottom");
    var filteredTbody = document.getElementById("op-res-filtered-tbody");
    var countEl = document.getElementById("op-res-count");
    var countBottomEl = document.getElementById("op-res-count-bottom");
    var pagerTop = document.getElementById("op-res-pager");
    var pagerBottom = document.getElementById("op-res-pager-bottom");
    var page = 0;
    var filtered = [];

    function esc(t) {
      return String(t).replace(/[&<>"]/g, function (c) { return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]; });
    }

    function hasActiveFilter() {
      return Boolean(
        (qEl && qEl.value.trim()) ||
        (typeEl && typeEl.value) ||
        (contribEl && contribEl.value) ||
        (agentEl && agentEl.value)
      );
    }

    function setSelectValue(el, val) {
      if (!el || !val) return;
      for (var i = 0; i < el.options.length; i++) {
        if (el.options[i].value === val) { el.value = val; return; }
      }
    }

    function goToFilteredPage(targetZero, scrollUp) {
      page = targetZero;
      renderFilteredPage();
      if (scrollUp) scrollIntoViewIfAbove(filteredToolbar);
    }

    function renderFilteredPage() {
      var total = filtered.length;
      var pages = Math.max(1, Math.ceil(total / pageSize));
      if (page >= pages) page = pages - 1;
      if (page < 0) page = 0;
      var start = page * pageSize;
      var slice = filtered.slice(start, start + pageSize);
      if (!total) {
        countEl.textContent = "No matching resolutions.";
        filteredTbody.innerHTML = '<tr><td colspan="6" class="muted">No verified resolutions match the current filters.</td></tr>';
      } else {
        var pageSuffix = pages > 1 ? " (page " + (page + 1) + " of " + pages + ")" : "";
        countEl.textContent = "Showing " + (start + 1) + "–" + (start + slice.length) + " of " + total.toLocaleString() + " matching resolution" + (total === 1 ? "" : "s") + pageSuffix + ".";
        filteredTbody.innerHTML = slice.map(function (x) {
          var href = esc(root + "problems/" + x.s + ".html");
          var leanHtml = x.lh
            ? '<a href="' + esc(root + x.lh) + '"><code>' + esc(x.ld) + "</code></a>"
            : "<code>" + esc(x.ld) + "</code>";
          var prHtml = x.pr ? ' · <a href="' + esc(x.pr) + '">PR</a>' : "";
          return (
            "<tr>" +
            '<td class="op-cell-id">' + esc(x.dt || "—") + "</td>" +
            '<td><a href="' + href + '"><code>' + esc(x.i) + "</code> " + (x.th || esc(x.t)) + "</a></td>" +
            '<td><span class="op-pill op-pill-status op-status-solved">' + esc(x.rl) + "</span></td>" +
            "<td>" + esc(x.c) + "</td>" +
            "<td>" + esc(x.a) + "</td>" +
            "<td>" + leanHtml + prHtml + "</td>" +
            "</tr>"
          );
        }).join("");
      }
      renderPaginationBar(pagerTop, page, pages, function (p) { goToFilteredPage(p, false); });
      if (filteredBottom) {
        filteredBottom.hidden = pages <= 1;
        if (countBottomEl) countBottomEl.textContent = "Page " + (page + 1) + " of " + pages;
        renderPaginationBar(pagerBottom, page, pages, function (p) { goToFilteredPage(p, true); });
      }
    }

    function apply() {
      var active = hasActiveFilter();
      if (!active) {
        if (staticToolbar) staticToolbar.hidden = false;
        if (staticBottom) staticBottom.hidden = false;
        if (staticTbody) staticTbody.hidden = false;
        if (filteredToolbar) filteredToolbar.hidden = true;
        if (filteredBottom) filteredBottom.hidden = true;
        if (filteredTbody) filteredTbody.hidden = true;
        return;
      }
      var data = window.TBX_RESOLVED || [];
      filtered = filterResolvedLog(data, {
        q: qEl ? qEl.value : "",
        resolution: typeEl ? typeEl.value : "",
        contributor: contribEl ? contribEl.value : "",
        agent: agentEl ? agentEl.value : ""
      });
      page = 0;
      if (staticToolbar) staticToolbar.hidden = true;
      if (staticBottom) staticBottom.hidden = true;
      if (staticTbody) staticTbody.hidden = true;
      if (filteredToolbar) filteredToolbar.hidden = false;
      if (filteredTbody) filteredTbody.hidden = false;
      renderFilteredPage();
    }

    if (form) form.addEventListener("submit", function (e) { e.preventDefault(); });
    [qEl, typeEl, contribEl, agentEl].forEach(function (el) {
      if (!el) return;
      el.addEventListener(el.tagName === "INPUT" ? "input" : "change", apply);
    });
    if (clearBtn) {
      clearBtn.addEventListener("click", function () {
        if (qEl) qEl.value = "";
        if (typeEl) typeEl.value = "";
        if (contribEl) contribEl.value = "";
        if (agentEl) agentEl.value = "";
        if (window.location.search && window.history && window.history.replaceState) {
          try { window.history.replaceState(null, "", window.location.pathname + window.location.hash); } catch (e) {}
        }
        apply();
      });
    }

    if (typeof URLSearchParams !== "undefined" && window.location.search) {
      var params = new URLSearchParams(window.location.search);
      if (params.get("q") && qEl) qEl.value = params.get("q");
      setSelectValue(typeEl, params.get("resolution"));
      setSelectValue(contribEl, params.get("contributor"));
      setSelectValue(agentEl, params.get("agent"));
    }
    if (hasActiveFilter()) {
      var resInitialized = false;
      function bootResolved() {
        if (resInitialized) return;
        resInitialized = true;
        apply();
      }
      if (window.TBX_RESOLVED) {
        bootResolved();
      } else {
        document.addEventListener("DOMContentLoaded", function () { if (window.TBX_RESOLVED) bootResolved(); });
        window.addEventListener("load", bootResolved);
      }
    }
  }

  function initCopyButtons() {
    Array.prototype.forEach.call(document.querySelectorAll(".op-copy-prompt"), function (btn) {
      btn.addEventListener("click", function () {
        var target = document.getElementById(btn.getAttribute("data-target"));
        if (!target) return;
        var text = target.textContent || "";
        var orig = btn.textContent;
        function done() {
          btn.textContent = "Copied prompt!";
          setTimeout(function () { btn.textContent = orig; }, 1800);
        }
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(text).then(done, function () {});
        } else {
          var ta = document.createElement("textarea");
          ta.value = text;
          ta.style.position = "fixed";
          ta.style.opacity = "0";
          document.body.appendChild(ta);
          ta.select();
          try { document.execCommand("copy"); done(); } catch (e) {}
          document.body.removeChild(ta);
        }
      });
    });
  }

  function init() {
    initMenu();
    initTargets();
    initCopyButtons();
    Array.prototype.forEach.call(document.querySelectorAll(".list-filter"), initListFilter);
    Array.prototype.forEach.call(document.querySelectorAll(".quick-find"), initQuickFind);
    Array.prototype.forEach.call(document.querySelectorAll(".grid-tools"), initGrid);
    Array.prototype.forEach.call(document.querySelectorAll(".op-browser"), initProblemBrowser);
    Array.prototype.forEach.call(document.querySelectorAll(".op-resolved-browser"), initResolvedBrowser);
    Array.prototype.forEach.call(document.querySelectorAll(".study"), function (block) {
      initDecide(block, initFilter(block));
    });
  }

  if (typeof module !== "undefined" && module.exports) {
    module.exports = {
      decideCombination: decideCombination,
      decisionHtml: decisionHtml,
      gridRowMatches: gridRowMatches,
      filterOpenProblems: filterOpenProblems,
      filterResolvedLog: filterResolvedLog,
      paginationItems: paginationItems,
      pickWeightedProblem: pickWeightedProblem
    };
  }
  if (typeof document === "undefined") return;
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
  else init();
})();
