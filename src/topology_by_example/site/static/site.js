/* Topology by Example: the filter of the combinations that occur, and the "decide a combination"
   control. Pages are complete without this script; it only reveals and drives the controls.

   The decide control has two modes, chosen at build time per study (site/build.py,
   DECIDE_LOOKUP_MAX):
   - "lookup": the package's answer (topology_by_example.slices.decide) for every combination is
     embedded in the page and looked up;
   - "computed": only the study's minimal impossible combinations (in priority order) and basic
     examples are embedded, and decideCombination below runs the same decision procedure: the
     first impossible combination the given one contains; else, for all properties, the designated
     example with every property; else the disjoint sum of the basic examples (without extra axioms)
     above it, if their common properties are exactly the given ones; else, if an implication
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

  /* What a witness waits on: its basic examples not yet formalised, then (for a sum) the theorems
     about sums not yet formalised; in the canonical order the build uses. */
  function witnessAwaiting(m, bases) {
    var out = [];
    bases.forEach(function (i) {
      var key = "space:" + m.bases[i].id;
      if (!m.bases[i].verified && out.indexOf(key) < 0) out.push(key);
    });
    if (bases.length > 1) out = out.concat(m.sumUnverified);
    return out;
  }

  function normalAwaiting(keys) {
    var spaces = [], theorems = [];
    keys.forEach(function (k) {
      if (k.indexOf("space:") === 0) { if (spaces.indexOf(k) < 0) spaces.push(k); }
      else if (theorems.indexOf(k) < 0) theorems.push(k);
    });
    theorems.sort();
    return spaces.concat(theorems);
  }

  function entryAwaiting(e) { return e.awaiting.slice(); }

  function decideCombination(m, code) {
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
      if (!aw.length) d.kind = "witness";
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
      if (!awi.length) d.kind = "independent";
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

  /* an example in a sentence: one space by its name as a subject ("the Sorgenfrey line"), a sum by
     its summands' names */
  function sumHtml(m, bases) {
    if (bases.length === 1 && m.bases[bases[0]].subject) return m.bases[bases[0]].subject;
    return bases.map(function (i) { return m.bases[i].html; }).join(" ⊔ ");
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
        '<a href="' + (m.listPage || "") + '#c-' + m.study + '-' + code + '">in the list</a>.';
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
      var ok = !witnessAwaiting(m, d.cbases).length;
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

  function init() {
    Array.prototype.forEach.call(document.querySelectorAll(".study"), function (block) {
      initDecide(block, initFilter(block));
    });
  }

  if (typeof module !== "undefined" && module.exports) {
    module.exports = { decideCombination: decideCombination, decisionHtml: decisionHtml };
  }
  if (typeof document === "undefined") return;
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
  else init();
})();
