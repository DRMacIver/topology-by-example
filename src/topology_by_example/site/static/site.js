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

  /* ----- the dynamic grid page: property selector, true/false pinning (hidden from columns),
     coolest representative per realized combination, expandable "+N more" alternatives, and
     an "All matching spaces" mode. Pure computation (computeGridView) is tested with Node. */

  /* Is a row shown? Kept as a pure helper for condition matching: ``codes`` is the row's values
     (one letter per column, case-insensitive), ``conds`` is [column, wanted] pairs. */
  function gridRowMatches(text, codes, query, conds) {
    if (query && !matches(text, query)) return false;
    for (var i = 0; i < conds.length; i++) {
      if (codes.charAt(conds[i][0]).toLowerCase() !== (conds[i][1] ? "t" : "f")) return false;
    }
    return true;
  }

  var GRID_VAL_RANK = { t: 0, i: 1, f: 2, u: 3 };
  var GRID_WORDS = { t: "true", f: "false", i: "independent of ZFC", u: "currently unknown" };

  function gridEsc(t) {
    return String(t).replace(/[&<>"]/g, function (c) {
      return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c];
    });
  }

  function gridCompareKeys(a, b) {
    for (var i = 0; i < a.length; i++) {
      var ra = GRID_VAL_RANK[a.charAt(i)];
      var rb = GRID_VAL_RANK[b.charAt(i)];
      if (ra !== rb) return ra - rb;
    }
    return 0;
  }

  function gridCountTrue(key) {
    var n = 0;
    for (var i = 0; i < key.length; i++) if (key.charAt(i) === "t") n++;
    return n;
  }

  function normalizeGridPins(data, rawPins) {
    var pinList = [];
    var pinSet = {};
    var nProps = (data && data.props) ? data.props.length : 0;
    if (Array.isArray(rawPins)) {
      rawPins.forEach(function (pair) {
        var idx = +pair[0];
        if (!pinSet[idx] && idx >= 0 && idx < nProps) {
          pinSet[idx] = true;
          pinList.push([idx, !!pair[1]]);
        }
      });
    } else if (rawPins && typeof rawPins === "object") {
      Object.keys(rawPins).forEach(function (k) {
        var idx = +k;
        if (!pinSet[idx] && idx >= 0 && idx < nProps) {
          pinSet[idx] = true;
          pinList.push([idx, !!rawPins[k]]);
        }
      });
    }
    return { list: pinList, set: pinSet };
  }

  /* Reorder ``items`` by moving ``fromProp`` before or after ``toProp``. Pure: tested in Node. */
  function reorderGridItems(items, fromProp, toProp, placeAfter) {
    if (!Array.isArray(items)) return [];
    var fromIdx = items.indexOf(fromProp);
    var toIdx = items.indexOf(toProp);
    if (fromIdx < 0 || toIdx < 0 || fromProp === toProp) return items.slice();
    var next = items.slice();
    next.splice(fromIdx, 1);
    var insertAt = next.indexOf(toProp) + (placeAfter ? 1 : 0);
    next.splice(insertAt, 0, fromProp);
    return next;
  }

  // Return the index of a conflicting clause, or -1. The finder also records
  // the clause responsible for each forced literal to reconstruct a proof.
  function propagate(clauses, arr, reasons) {
    var changed = true;
    while (changed) {
      changed = false;
      for (var i = 0; i < clauses.length; i++) {
        var lits = clauses[i];
        var sat = false;
        var undecCount = 0;
        var undecP = -1;
        var undecV = 0;
        for (var j = 0; j < lits.length; j++) {
          var code = lits[j];
          var p = code >> 1;
          var v = code & 1;
          var cur = arr[p];
          if (cur === v) { sat = true; break; }
          if (cur === -1) {
            undecCount++;
            if (undecCount > 1) break;
            undecP = p;
            undecV = v;
          }
        }
        if (sat) continue;
        if (undecCount === 0) return i;
        if (undecCount === 1) {
          arr[undecP] = undecV;
          if (reasons) reasons.set(undecP, i);
          changed = true;
        }
      }
    }
    return -1;
  }

  /* Deduce all property values (0 or 1) wholly determined by ``pins`` under the ZFC unconditional
     implication theorems in ``data.theorems`` (via unit propagation + failed-literal probing).
     Returns { values: { propIdx: 0 | 1 }, contradiction: bool }. Pure: tested in Node. */
  function computeDeterminedByPins(data, rawPins) {
    var pins = normalizeGridPins(data, rawPins).list;
    var nProps = (data && data.props) ? data.props.length : 0;
    if (!pins.length || !nProps) return { values: {}, contradiction: false };

    var base = new Int8Array(nProps);
    for (var k = 0; k < nProps; k++) base[k] = -1;
    var contra = false;
    for (var pi = 0; pi < pins.length; pi++) {
      var pidx = pins[pi][0];
      var pval = pins[pi][1] ? 1 : 0;
      if (base[pidx] !== -1 && base[pidx] !== pval) contra = true;
      base[pidx] = pval;
    }

    function arrToObj(arr) {
      var out = {};
      for (var i = 0; i < arr.length; i++) if (arr[i] !== -1) out[i] = arr[i];
      return out;
    }

    var allTheorems = (data && data.theorems) || [];
    var zfcClauses = [];
    var inClause = new Uint8Array(nProps);
    for (var ti = 0; ti < allTheorems.length; ti++) {
      var th = allTheorems[ti];
      if (!th || th.z === 0 || !th.l || !th.l.length) continue;
      zfcClauses.push(th.l);
      for (var li = 0; li < th.l.length; li++) {
        var cp = th.l[li] >> 1;
        if (cp >= 0 && cp < nProps) inClause[cp] = 1;
      }
    }
    if (contra || !zfcClauses.length) return { values: arrToObj(base), contradiction: contra };

    function unitProp(arr) { return propagate(zfcClauses, arr) !== -1; }

    if (unitProp(base)) return { values: arrToObj(base), contradiction: true };

    /* Failed-literal probing: catches case-split consequences (e.g. A ∧ B → C, A ∧ ¬B → C). */
    var probe = new Int8Array(nProps);
    var changed = true;
    while (changed) {
      changed = false;
      for (var p = 0; p < nProps; p++) {
        if (!inClause[p] || base[p] !== -1) continue;
        probe.set(base);
        probe[p] = 1;
        var ct = unitProp(probe);
        probe.set(base);
        probe[p] = 0;
        var cf = unitProp(probe);
        if (ct && cf) return { values: arrToObj(base), contradiction: true };
        if (ct) {
          base[p] = 0;
          if (unitProp(base)) return { values: arrToObj(base), contradiction: true };
          changed = true;
        } else if (cf) {
          base[p] = 1;
          if (unitProp(base)) return { values: arrToObj(base), contradiction: true };
          changed = true;
        }
      }
    }

    return { values: arrToObj(base), contradiction: false };
  }

  /* Suggest up to ``limit`` (default 5) properties not yet in ``state.items`` and not implied by
     ``state.pins``, ranked by theorem connections to the active properties and informativeness
     (splitting existing combinations among matching spaces). Pure: tested in Node. */
  function suggestGridProperties(data, state, limit) {
    state = state || {};
    var maxOut = (typeof limit === "number" && limit > 0) ? limit : 5;
    var nProps = (data && data.props) ? data.props.length : 0;
    var allTheorems = (data && data.theorems) || [];
    if (!nProps || !allTheorems.length) return [];

    var normPins = normalizeGridPins(data, state.pins);
    var pinList = normPins.list;
    var pinSet = normPins.set;
    var det = state.determined || computeDeterminedByPins(data, pinList);
    if (det.contradiction) return [];

    var colList = [];
    var colSet = {};
    (state.cols || []).forEach(function (c) {
      var idx = +c;
      if (!pinSet[idx] && !colSet[idx] && idx >= 0 && idx < nProps) {
        colSet[idx] = true;
        colList.push(idx);
      }
    });

    var excludeSet = {};
    (state.items || []).forEach(function (idx) { excludeSet[+idx] = true; });
    colList.forEach(function (idx) { excludeSet[idx] = true; });
    pinList.forEach(function (pair) { excludeSet[pair[0]] = true; });
    Object.keys(det.values).forEach(function (k) { excludeSet[+k] = true; });

    var activeSet = {};
    var activeCount = 0;
    colList.forEach(function (idx) { if (!activeSet[idx]) { activeSet[idx] = true; activeCount++; } });
    pinList.forEach(function (pair) { if (!activeSet[pair[0]]) { activeSet[pair[0]] = true; activeCount++; } });

    var q = (state.query || "").trim();
    var matching = [];
    var buckets = {};
    var bucketKeys = [];
    var spaces = data.spaces || [];
    for (var si = 0; si < spaces.length; si++) {
      var sp = spaces[si];
      if (!gridRowMatches(sp.f || sp.n, sp.c, q, pinList)) continue;
      matching.push(sp);
      var key = "";
      var hasU = false;
      for (var ci = 0; ci < colList.length; ci++) {
        var ch = sp.c.charAt(colList[ci]).toLowerCase() || "u";
        if (ch === "u") { hasU = true; break; }
        key += ch;
      }
      if (!hasU) {
        if (!buckets[key]) { buckets[key] = []; bucketKeys.push(key); }
        buckets[key].push(sp);
      }
    }
    if (!bucketKeys.length && matching.length) {
      buckets[""] = matching;
      bucketKeys.push("");
    }

    var thScores = {};
    var bestReason = {};

    function recordReason(cand, w, otherMissing, name) {
      var prev = bestReason[cand];
      if (!prev || w > prev.w || (w === prev.w && otherMissing < prev.missing)) {
        bestReason[cand] = { w: w, missing: otherMissing, name: name };
      }
    }

    for (var ti = 0; ti < allTheorems.length; ti++) {
      var th = allTheorems[ti];
      if (!th || !th.l || !th.l.length) continue;
      var lits = th.l;
      var satisfied = false;
      var remProps = [];
      var remSeen = {};
      var touchActive = 0;
      var touchCols = 0;
      var activeSeen = {};
      for (var li = 0; li < lits.length; li++) {
        var code = lits[li];
        var p = code >> 1;
        var v = code & 1;
        if (Object.prototype.hasOwnProperty.call(det.values, p)) {
          if (det.values[p] === v) { satisfied = true; break; }
        } else if (!remSeen[p]) {
          remSeen[p] = true;
          remProps.push(p);
          if (colSet[p]) touchCols++;
        }
        if (activeSet[p] && !activeSeen[p]) {
          activeSeen[p] = true;
          touchActive++;
        }
      }
      if (satisfied) continue;

      if (activeCount > 0) {
        if (!touchActive) continue;
        var origLen = lits.length;
        for (var ri = 0; ri < remProps.length; ri++) {
          var cand = remProps[ri];
          if (excludeSet[cand]) continue;
          var otherMissing = 0;
          for (var rj = 0; rj < remProps.length; rj++) {
            var op = remProps[rj];
            if (op !== cand && !colSet[op]) otherMissing++;
          }
          var w;
          if (origLen >= 3) {
            w = otherMissing === 0 ? 6.0 : (otherMissing === 1 ? 2.5 : 1.0);
          } else {
            w = touchCols > 0 ? 2.2 : 0.5;
          }
          if (th.h) w *= 2.5;
          if (th.z === 0) w *= 1.3;
          thScores[cand] = (thScores[cand] || 0) + w;
          recordReason(cand, w, otherMissing, th.n || "");
        }
      } else {
        /* Fallback when nothing is checked or pinned: rank by overall theorem prominence. */
        var baseW = (lits.length >= 3 ? 1.5 : 1.0) * (th.h ? 2.5 : 1.0);
        for (var rk = 0; rk < remProps.length; rk++) {
          var cand2 = remProps[rk];
          if (excludeSet[cand2]) continue;
          thScores[cand2] = (thScores[cand2] || 0) + baseW;
          recordReason(cand2, baseW, lits.length, th.n || "");
        }
      }
    }

    var ranked = [];
    var candKeys = Object.keys(thScores);
    for (var ck = 0; ck < candKeys.length; ck++) {
      var pIdx = +candKeys[ck];
      var tCnt = 0, fCnt = 0;
      for (var mi = 0; mi < matching.length; mi++) {
        var ch2 = matching[mi].c.charAt(pIdx).toLowerCase();
        if (ch2 === "t") tCnt++;
        else if (ch2 === "f") fCnt++;
      }
      var settled = tCnt + fCnt;
      if (matching.length > 0 && settled === 0) continue;

      var splits = 0;
      for (var bi = 0; bi < bucketKeys.length; bi++) {
        var bSpaces = buckets[bucketKeys[bi]];
        var hasT = false, hasF = false;
        for (var bsi = 0; bsi < bSpaces.length; bsi++) {
          var ch3 = bSpaces[bsi].c.charAt(pIdx).toLowerCase();
          if (ch3 === "t") hasT = true;
          else if (ch3 === "f") hasF = true;
          if (hasT && hasF) { splits++; break; }
        }
      }

      var splitFactor;
      if (!matching.length) splitFactor = 1.0;
      else if (splits > 0) splitFactor = 0.8 + 0.4 * Math.min(1.0, splits / Math.max(bucketKeys.length * 0.4, 1.0));
      else if (tCnt > 0 && fCnt > 0) splitFactor = 0.15;
      else splitFactor = 0.10;

      var balFactor = (settled > 0 && tCnt > 0 && fCnt > 0)
        ? (0.7 + 0.3 * Math.min(1.0, (Math.min(tCnt, fCnt) / settled) * 5.0))
        : 0.7;
      var covFactor = matching.length > 0 ? (0.4 + 0.6 * (settled / matching.length)) : 1.0;
      var mainFactor = data.props[pIdx].m ? 1.35 : 0.75;
      var finalScore = thScores[pIdx] * splitFactor * balFactor * covFactor * mainFactor;
      ranked.push({
        idx: pIdx,
        score: Math.round(finalScore * 100) / 100,
        reason: bestReason[pIdx] ? bestReason[pIdx].name : null
      });
    }

    ranked.sort(function (a, b) { return (b.score - a.score) || (a.idx - b.idx); });
    return ranked.slice(0, maxOut);
  }

  /* Compute the grid's rows from ``data`` (window.TBX_GRID) and ``state``:
     { cols: [propIdx, ...], pins: [[propIdx, bool], ...] | {propIdx: bool},
       query: string, mode: "best" | "all", sort: "most-true" | "lex" | "coolest" | "name",
       includeUnknown: bool }.
     Pinned properties are never shown as columns. Pure: tested in Node. */
  function computeGridView(data, state) {
    state = state || {};
    var normPins = normalizeGridPins(data, state.pins);
    var pinList = normPins.list;
    var pinSet = normPins.set;
    var det = state.determined || computeDeterminedByPins(data, pinList);
    var cols = [];
    var seenCol = {};
    (state.cols || []).forEach(function (c) {
      var idx = +c;
      if (!pinSet[idx] && !seenCol[idx] && idx >= 0 && idx < data.props.length) {
        seenCol[idx] = true;
        cols.push(idx);
      }
    });
    var q = (state.query || "").trim();
    var includeUnknown = !!state.includeUnknown;
    var mode = cols.length === 0 ? "all" : (state.mode === "all" ? "all" : "best");
    var sort = state.sort || "most-true";

    var matched = [];
    var omittedUnknown = 0;
    for (var si = 0; si < data.spaces.length; si++) {
      var sp = data.spaces[si];
      if (!gridRowMatches(sp.f || sp.n, sp.c, q, pinList)) continue;
      var key = "";
      var hasUnknown = false;
      for (var ci = 0; ci < cols.length; ci++) {
        var ch = sp.c.charAt(cols[ci]).toLowerCase() || "u";
        if (ch === "u") hasUnknown = true;
        key += ch;
      }
      if (hasUnknown && !includeUnknown && cols.length > 0) {
        omittedUnknown++;
        continue;
      }
      matched.push({ sp: sp, idx: si, key: key });
    }

    var rows;
    if (mode === "best") {
      var buckets = {};
      var keys = [];
      matched.forEach(function (item) {
        if (!buckets[item.key]) { buckets[item.key] = []; keys.push(item.key); }
        buckets[item.key].push(item);
      });
      rows = keys.map(function (k) {
        var list = buckets[k];
        list.sort(function (a, b) { return (b.sp.s - a.sp.s) || (a.idx - b.idx); });
        return {
          key: k,
          space: list[0].sp,
          idx: list[0].idx,
          others: list.slice(1).map(function (x) { return x.sp; })
        };
      });
    } else {
      rows = matched.map(function (item) {
        return { key: item.key, space: item.sp, idx: item.idx, others: [] };
      });
    }

    rows.sort(function (a, b) {
      if (sort === "coolest" || (cols.length === 0 && sort !== "name")) {
        return (b.space.s - a.space.s) || (a.idx - b.idx);
      }
      if (sort === "name") {
        var an = fold(a.space.n), bn = fold(b.space.n);
        if (an < bn) return -1;
        if (an > bn) return 1;
        return a.idx - b.idx;
      }
      if (sort === "lex") {
        return gridCompareKeys(a.key, b.key) || (b.space.s - a.space.s) || (a.idx - b.idx);
      }
      /* default: "most-true" */
      return (gridCountTrue(b.key) - gridCountTrue(a.key)) ||
        gridCompareKeys(a.key, b.key) ||
        (b.space.s - a.space.s) ||
        (a.idx - b.idx);
    });

    return {
      cols: cols,
      pins: pinList,
      determined: det.values,
      contradiction: det.contradiction,
      mode: mode,
      rows: rows,
      matchedSpaces: matched.length,
      omittedUnknown: omittedUnknown,
      totalSpaces: data.spaces.length
    };
  }

  function cellHrefPrefix(spaceHref) {
    return spaceHref.indexOf("#") >= 0 ? spaceHref + "-p-" : spaceHref + "#p-";
  }

  function initDynamicGrid(panel) {
    var table = document.getElementById(panel.getAttribute("data-grid"));
    if (!table) return;
    var root = panel.getAttribute("data-root") || "";

    function start() {
      var data = window.TBX_GRID;
      if (!data || !data.props || !data.spaces) return;

      var propListEl = panel.querySelector("#grid-prop-list");
      var addInput = panel.querySelector("#grid-add-input");
      var addResults = panel.querySelector("#grid-add-results");
      var pinsBar = panel.querySelector("#grid-pins-bar");
      var suggestBar = panel.querySelector("#grid-suggest-bar");
      var presetSelect = panel.querySelector("#grid-preset");
      var resetBtn = panel.querySelector("#grid-reset");
      var filterInput = panel.querySelector("#grid-filter");
      var modeBtns = Array.prototype.slice.call(panel.querySelectorAll(".grid-seg"));
      var sortSelect = panel.querySelector("#grid-sort");
      var unknownBox = panel.querySelector("#grid-include-unknown");
      var statusEl = panel.querySelector("#grid-status");

      var propById = {};
      data.props.forEach(function (p, i) { propById[p.i] = i; });

      var items = [];
      var states = {}; /* propIdx -> "col" | "off" | "t" | "f" */
      var mode = "best";
      var sort = "most-true";
      var query = "";
      var includeUnknown = false;
      var expanded = {}; /* key -> true */
      var currentView = null;
      var initialized = false;
      var dragProp = null;

      function applyPreset(presetId, syncUrl) {
        var pr = null;
        for (var i = 0; i < data.presets.length; i++) {
          if (data.presets[i].id === presetId) { pr = data.presets[i]; break; }
        }
        if (!pr) pr = data.presets[0];
        items = pr.starter.slice();
        states = {};
        items.forEach(function (idx) { states[idx] = "off"; });
        pr.cols.forEach(function (idx) {
          if (items.indexOf(idx) < 0) items.push(idx);
          states[idx] = "col";
        });
        (pr.pins || []).forEach(function (pair) {
          var idx = pair[0];
          if (items.indexOf(idx) < 0) items.unshift(idx);
          states[idx] = pair[1] ? "t" : "f";
        });
        expanded = {};
        if (presetSelect) presetSelect.value = pr.id;
        renderAll(syncUrl);
      }

      function readHash() {
        var h = (window.location.hash || "").replace(/^#/, "");
        if (!h || h.indexOf("=") < 0) return false;
        var params = {};
        h.split("&").forEach(function (part) {
          var eq = part.indexOf("=");
          if (eq > 0) params[decodeURIComponent(part.slice(0, eq))] = decodeURIComponent(part.slice(eq + 1));
        });
        if (!("cols" in params) && !("t" in params) && !("f" in params) &&
            !("mode" in params) && !("sort" in params) && !("u" in params) && !("q" in params)) {
          return false;
        }
        items = [];
        states = {};
        function addList(raw, st) {
          if (!raw) return;
          raw.split(",").forEach(function (id) {
            if (id in propById) {
              var idx = propById[id];
              if (items.indexOf(idx) < 0) items.push(idx);
              states[idx] = st;
            }
          });
        }
        if ("cols" in params) {
          addList(params.cols, "col");
        } else {
          data.defaults.cols.forEach(function (idx) {
            if (items.indexOf(idx) < 0) items.push(idx);
            states[idx] = "col";
          });
        }
        addList(params.t, "t");
        addList(params.f, "f");
        data.defaults.starter.forEach(function (idx) {
          if (items.indexOf(idx) < 0) {
            items.push(idx);
            states[idx] = "off";
          }
        });
        if (params.mode === "all" || params.mode === "best") mode = params.mode;
        if (params.sort && /^(most-true|lex|coolest|name)$/.test(params.sort)) sort = params.sort;
        if (params.u === "1") includeUnknown = true;
        if (params.q) query = params.q;
        if (filterInput) filterInput.value = query;
        if (sortSelect) sortSelect.value = sort;
        if (unknownBox) unknownBox.checked = includeUnknown;
        return true;
      }

      function writeHash() {
        if (!initialized) return;
        var cols = [], pinT = [], pinF = [];
        items.forEach(function (idx) {
          var st = states[idx];
          if (st === "col") cols.push(data.props[idx].i);
          else if (st === "t") pinT.push(data.props[idx].i);
          else if (st === "f") pinF.push(data.props[idx].i);
        });
        var defCols = data.defaults.cols.map(function (i) { return data.props[i].i; }).join(",");
        var isDefault = cols.join(",") === defCols && !pinT.length && !pinF.length &&
          mode === "best" && sort === "most-true" && !includeUnknown && !query.trim();
        var parts = [];
        if (!isDefault) {
          parts.push("cols=" + encodeURIComponent(cols.join(",")));
          if (pinT.length) parts.push("t=" + encodeURIComponent(pinT.join(",")));
          if (pinF.length) parts.push("f=" + encodeURIComponent(pinF.join(",")));
          if (mode !== "best") parts.push("mode=" + mode);
          if (sort !== "most-true") parts.push("sort=" + sort);
          if (includeUnknown) parts.push("u=1");
          if (query.trim()) parts.push("q=" + encodeURIComponent(query.trim()));
        }
        var target = parts.length ? "#" + parts.join("&") : "";
        try {
          if (window.location.hash !== target) {
            window.history.replaceState(null, "", window.location.pathname + window.location.search + target);
          }
        } catch (e) {}
      }

      function determinedTooltip(det, idx) {
        if (!det) return "";
        if (det.contradiction) return "Determined by contradictory pinned properties";
        if (Object.prototype.hasOwnProperty.call(det.values, idx)) {
          return det.values[idx]
            ? "Always ✓ (wholly determined by pinned properties)"
            : "Always ✗ (wholly determined by pinned properties)";
        }
        return "";
      }

      function renderPropList(det) {
        var html = items.map(function (idx) {
          var p = data.props[idx];
          var st = states[idx] || "off";
          var isPinned = (st === "t" || st === "f");
          var detNote = isPinned ? "" : determinedTooltip(det, idx);
          var cls = "grid-chip is-" + st + (p.m ? "" : " is-sec") + (detNote ? " is-determined" : "");
          var checked = st === "col" ? " checked" : "";
          var pinT = st === "t";
          var pinF = st === "f";
          var chipTitle = detNote ? detNote + " — drag to reorder" : "Drag to reorder";
          return (
            '<div class="' + cls + '" data-prop="' + idx + '" draggable="true" title="' + gridEsc(chipTitle) + '">' +
            '<span class="gp-drag" aria-hidden="true">⋮⋮</span>' +
            '<label class="gp-toggle"><input type="checkbox"' + checked + '>' +
            '<span class="gp-name">' + p.h + "</span></label>" +
            '<span class="gp-pins">' +
            '<button type="button" class="gp-pin gp-pin-t' + (pinT ? " active" : "") +
            '" data-pin="t" aria-pressed="' + (pinT ? "true" : "false") +
            '" title="Pin ' + gridEsc(p.n) + ' to true (✓)">✓</button>' +
            '<button type="button" class="gp-pin gp-pin-f' + (pinF ? " active" : "") +
            '" data-pin="f" aria-pressed="' + (pinF ? "true" : "false") +
            '" title="Pin ' + gridEsc(p.n) + ' to false (✗)">✗</button>' +
            '<button type="button" class="gp-remove" data-remove="1" aria-label="Remove ' +
            gridEsc(p.n) + ' from list" title="Remove from list">×</button>' +
            "</span></div>"
          );
        }).join("");
        if (window.MathJax && MathJax.typesetClear) MathJax.typesetClear([propListEl]);
        propListEl.innerHTML = html;
        typeset(propListEl);
      }

      function renderSuggestions(suggestions) {
        if (!suggestBar) return;
        if (!suggestions || !suggestions.length) {
          suggestBar.hidden = true;
          suggestBar.innerHTML = "";
          return;
        }
        var pills = suggestions.map(function (s) {
          var p = data.props[s.idx];
          var tip = s.reason
            ? "Connected via: " + s.reason + " — click to add as a column"
            : "Add " + p.n + " as a column";
          return (
            '<button type="button" class="grid-suggest-pill" data-suggest="' + s.idx +
            '" title="' + gridEsc(tip) + '">' +
            '<span class="suggest-plus" aria-hidden="true">+</span> ' +
            '<span class="suggest-name">' + p.h + "</span></button>"
          );
        }).join("");
        if (window.MathJax && MathJax.typesetClear) MathJax.typesetClear([suggestBar]);
        suggestBar.innerHTML = '<span class="suggest-label">Suggested:</span>' + pills;
        suggestBar.hidden = false;
        typeset(suggestBar);
      }

      function renderPinsBar(pins) {
        if (!pinsBar) return;
        if (!pins.length) {
          pinsBar.hidden = true;
          pinsBar.innerHTML = "";
          return;
        }
        var pills = pins.map(function (pair) {
          var idx = pair[0], want = pair[1];
          var p = data.props[idx];
          return (
            '<span class="grid-pin-pill ' + (want ? "pin-t" : "pin-f") + '">' +
            p.h + " = <strong>" + (want ? "✓" : "✗") + "</strong> " +
            '<button type="button" class="pin-clear" data-unpin="' + idx +
            '" aria-label="Unpin ' + gridEsc(p.n) + '">×</button></span>'
          );
        }).join("");
        if (window.MathJax && MathJax.typesetClear) MathJax.typesetClear([pinsBar]);
        pinsBar.innerHTML = '<span class="pins-label">Pinned:</span>' + pills +
          '<button type="button" class="grid-link-btn" data-clear-pins="1">Clear pins</button>';
        pinsBar.hidden = false;
        typeset(pinsBar);
      }

      function spaceLinkHtml(sp) {
        var req = sp.r && sp.r.length
          ? ' <span class="grid-req" title="Requires ' + gridEsc(sp.r.join(", ")) + '">(' + gridEsc(sp.r.join(", ")) + ")</span>"
          : "";
        return '<a href="' + gridEsc(root + sp.u) + '">' + sp.h + "</a>" + req;
      }

      function altRowHtml(others, colCount) {
        var list = others.map(function (sp) { return spaceLinkHtml(sp); }).join(", ");
        return '<tr class="grid-alt-row"><td colspan="' + (colCount + 1) + '">' +
          '<span class="alt-label">Other matching spaces (' + others.length + "):</span> " +
          list + "</td></tr>";
      }

      function renderTable(view) {
        currentView = view;
        var cols = view.cols;
        var headClass = cols.length <= 8 ? "dh" : "vh";
        var detObj = { values: view.determined || {}, contradiction: !!view.contradiction };
        var detCols = 0;
        var colDetFlags = cols.map(function (ci) {
          var d = !!view.contradiction || Object.prototype.hasOwnProperty.call(detObj.values, ci);
          if (d) detCols++;
          return d;
        });
        var ths = cols.map(function (ci, pos) {
          var p = data.props[ci];
          var isDet = colDetFlags[pos];
          var detNote = isDet ? determinedTooltip(detObj, ci) : "";
          var tip = detNote ? (detNote + " — drag to reorder") : "Drag to reorder column";
          return '<th scope="col" class="' + headClass + ' grid-col-th' + (isDet ? " col-determined" : "") +
            '" data-prop="' + ci + '" draggable="true" title="' + gridEsc(tip) +
            '"><span><a href="' + gridEsc(root + p.u) + '">' + p.h + "</a></span></th>";
        }).join("");
        var theadHtml = '<tr><th scope="col" class="corner">Space</th>' + ths + "</tr>";

        var bodyParts = [];
        if (!view.rows.length) {
          var msg = view.contradiction
            ? "No space can satisfy these pinned properties simultaneously."
            : (view.omittedUnknown
              ? "No space has all selected properties settled (" + view.omittedUnknown +
                " matching space" + (view.omittedUnknown === 1 ? "" : "s") +
                " omitted with unknown values — check “Include unknown (?)” to show them)."
              : "No space matches the current pins and filter.");
          bodyParts.push('<tr class="grid-empty-row"><td colspan="' + (cols.length + 1) + '">' +
            gridEsc(msg) + "</td></tr>");
        } else {
          for (var ri = 0; ri < view.rows.length; ri++) {
            var row = view.rows[ri];
            var sp = row.space;
            var prefix = root + cellHrefPrefix(sp.u);
            var expMap = null;
            if (data.drafts && sp.e && sp.e.length) {
              expMap = {};
              for (var ei = 0; ei < sp.e.length; ei++) expMap[sp.e[ei]] = true;
            }
            var moreBtn = "";
            var isExp = false;
            if (row.others.length) {
              isExp = !!expanded[row.key];
              moreBtn = ' <button type="button" class="grid-more-btn" data-key="' + gridEsc(row.key) +
                '" aria-expanded="' + (isExp ? "true" : "false") + '">' +
                (isExp ? "hide +" + row.others.length : "+" + row.others.length + " more") + "</button>";
            }
            var cells = [];
            for (var cj = 0; cj < cols.length; cj++) {
              var ci2 = cols[cj];
              var p2 = data.props[ci2];
              var raw = sp.c.charAt(ci2) || "u";
              var v = raw.toLowerCase();
              var anchored = (raw === v);
              var href = anchored ? (prefix + p2.i) : (root + sp.u);
              var extra = "";
              if (expMap && expMap[ci2] && v !== "u") {
                extra = '<span class="nv-mark" aria-hidden="true">' + gridEsc(data.expectedMark || "◇") +
                  "</span><i> (expected, not yet formalised)</i>";
              }
              var tdCls = v + (colDetFlags[cj] ? " col-determined" : "");
              cells.push('<td class="' + tdCls + '"><a href="' + gridEsc(href) + '"><i>' +
                GRID_WORDS[v] + "</i>" + extra + "</a></td>");
            }
            bodyParts.push(
              '<tr data-space="' + gridEsc(sp.i) + '"><th scope="row">' +
              spaceLinkHtml(sp) + moreBtn + "</th>" + cells.join("") + "</tr>"
            );
            if (isExp && row.others.length) {
              bodyParts.push(altRowHtml(row.others, cols.length));
            }
          }
        }

        if (window.MathJax && MathJax.typesetClear) MathJax.typesetClear([table]);
        if (table.tHead) table.tHead.innerHTML = theadHtml;
        if (table.tBodies.length) table.tBodies[0].innerHTML = bodyParts.join("");
        typeset(table);

        /* Status line */
        var bits = [];
        if (view.cols.length === 0) {
          bits.push("No columns selected — listing all " + view.matchedSpaces + " matching space" +
            (view.matchedSpaces === 1 ? "" : "s"));
        } else if (view.mode === "best") {
          var extraNote = view.omittedUnknown
            ? "; " + view.omittedUnknown + " omitted with unknown values"
            : "";
          bits.push("Showing " + view.rows.length + " combination" + (view.rows.length === 1 ? "" : "s") +
            " (representing " + view.matchedSpaces + " of " + view.totalSpaces + " spaces" + extraNote + ")");
        } else {
          var extraNote2 = view.omittedUnknown
            ? " (" + view.omittedUnknown + " omitted with unknown values)"
            : "";
          bits.push("Showing all " + view.rows.length + " matching space" + (view.rows.length === 1 ? "" : "s") +
            " of " + view.totalSpaces + extraNote2);
        }
        bits.push(view.cols.length + " column" + (view.cols.length === 1 ? "" : "s"));
        if (view.pins.length) bits.push(view.pins.length + " pinned");
        if (detCols) bits.push(detCols + " determined by pins");
        if (statusEl) statusEl.textContent = bits.join(" · ") + ".";
      }

      function syncModeButtons() {
        modeBtns.forEach(function (b) {
          var active = b.getAttribute("data-mode") === mode;
          b.classList.toggle("active", active);
          b.setAttribute("aria-pressed", active ? "true" : "false");
        });
      }

      function renderAll(syncUrl) {
        var cols = [];
        var pins = [];
        items.forEach(function (idx) {
          var st = states[idx];
          if (st === "col") cols.push(idx);
          else if (st === "t") pins.push([idx, true]);
          else if (st === "f") pins.push([idx, false]);
        });
        var det = computeDeterminedByPins(data, pins);
        renderPropList(det);
        renderPinsBar(pins);
        renderSuggestions(suggestGridProperties(data, {
          items: items,
          cols: cols,
          pins: pins,
          query: query,
          determined: det
        }, 5));
        syncModeButtons();
        var view = computeGridView(data, {
          cols: cols,
          pins: pins,
          determined: det,
          query: query,
          mode: mode,
          sort: sort,
          includeUnknown: includeUnknown
        });
        renderTable(view);
        if (syncUrl !== false) writeHash();
      }

      function clearDragStyles() {
        var cls = ["is-dragging", "drag-before", "drag-after"];
        Array.prototype.forEach.call(panel.querySelectorAll(".is-dragging, .drag-before, .drag-after"), function (el) {
          cls.forEach(function (c) { el.classList.remove(c); });
        });
        Array.prototype.forEach.call(table.querySelectorAll(".is-dragging, .drag-before, .drag-after"), function (el) {
          cls.forEach(function (c) { el.classList.remove(c); });
        });
      }

      function bindDragContainer(container, itemSelector, blockSelector) {
        container.addEventListener("dragstart", function (e) {
          var el = e.target.closest ? e.target.closest(itemSelector) : null;
          if (!el || (blockSelector && e.target.closest && e.target.closest(blockSelector))) {
            if (el) e.preventDefault();
            return;
          }
          dragProp = +el.getAttribute("data-prop");
          if (e.dataTransfer) {
            e.dataTransfer.effectAllowed = "move";
            try { e.dataTransfer.setData("text/plain", String(dragProp)); } catch (err) {}
          }
          el.classList.add("is-dragging");
        });
        container.addEventListener("dragover", function (e) {
          if (dragProp === null) return;
          var el = e.target.closest ? e.target.closest(itemSelector) : null;
          if (!el) return;
          var targetProp = +el.getAttribute("data-prop");
          if (targetProp === dragProp) return;
          e.preventDefault();
          if (e.dataTransfer) e.dataTransfer.dropEffect = "move";
          Array.prototype.forEach.call(container.querySelectorAll(".drag-before, .drag-after"), function (other) {
            if (other !== el) { other.classList.remove("drag-before"); other.classList.remove("drag-after"); }
          });
          var rect = el.getBoundingClientRect();
          var after = e.clientX > rect.left + rect.width / 2;
          el.classList.toggle("drag-after", after);
          el.classList.toggle("drag-before", !after);
        });
        container.addEventListener("dragleave", function (e) {
          var el = e.target.closest ? e.target.closest(itemSelector) : null;
          if (el && !el.contains(e.relatedTarget)) {
            el.classList.remove("drag-before");
            el.classList.remove("drag-after");
          }
        });
        container.addEventListener("drop", function (e) {
          if (dragProp === null) return;
          var el = e.target.closest ? e.target.closest(itemSelector) : null;
          if (!el) return;
          e.preventDefault();
          var targetProp = +el.getAttribute("data-prop");
          var rect = el.getBoundingClientRect();
          var after = e.clientX > rect.left + rect.width / 2;
          var moved = dragProp;
          dragProp = null;
          clearDragStyles();
          if (moved !== targetProp) {
            items = reorderGridItems(items, moved, targetProp, after);
            expanded = {};
            renderAll(true);
          }
        });
        container.addEventListener("dragend", function () {
          dragProp = null;
          clearDragStyles();
        });
      }

      bindDragContainer(propListEl, ".grid-chip[data-prop]", ".gp-pin, .gp-remove");
      bindDragContainer(table, "th[data-prop]", null);

      /* Keyboard reordering on chips: Alt+ArrowLeft / Alt+ArrowRight */
      propListEl.addEventListener("keydown", function (e) {
        if (!e.altKey || (e.key !== "ArrowLeft" && e.key !== "ArrowRight")) return;
        var chip = e.target.closest ? e.target.closest(".grid-chip[data-prop]") : null;
        if (!chip) return;
        var idx = +chip.getAttribute("data-prop");
        var pos = items.indexOf(idx);
        var nextPos = e.key === "ArrowLeft" ? pos - 1 : pos + 1;
        if (pos < 0 || nextPos < 0 || nextPos >= items.length) return;
        e.preventDefault();
        items = reorderGridItems(items, idx, items[nextPos], e.key === "ArrowRight");
        expanded = {};
        renderAll(true);
        var focused = propListEl.querySelector('.grid-chip[data-prop="' + idx + '"] input[type="checkbox"]');
        if (focused) focused.focus();
      });

      /* Suggested properties bar events */
      if (suggestBar) {
        suggestBar.addEventListener("click", function (e) {
          var btn = e.target.closest ? e.target.closest("[data-suggest]") : null;
          if (!btn) return;
          var idx = +btn.getAttribute("data-suggest");
          if (items.indexOf(idx) < 0) items.push(idx);
          states[idx] = "col";
          expanded = {};
          renderAll(true);
        });
      }

      /* Property chip events */
      propListEl.addEventListener("change", function (e) {
        var cb = e.target.closest ? e.target.closest('input[type="checkbox"]') : null;
        if (!cb) return;
        var chip = cb.closest(".grid-chip");
        if (!chip) return;
        var idx = +chip.getAttribute("data-prop");
        states[idx] = cb.checked ? "col" : "off";
        expanded = {};
        renderAll(true);
      });

      propListEl.addEventListener("click", function (e) {
        var pinBtn = e.target.closest ? e.target.closest(".gp-pin") : null;
        if (pinBtn) {
          var chip = pinBtn.closest(".grid-chip");
          var idx = +chip.getAttribute("data-prop");
          var want = pinBtn.getAttribute("data-pin");
          states[idx] = (states[idx] === want) ? "off" : want;
          expanded = {};
          renderAll(true);
          return;
        }
        var remBtn = e.target.closest ? e.target.closest(".gp-remove") : null;
        if (remBtn) {
          var chip2 = remBtn.closest(".grid-chip");
          var idx2 = +chip2.getAttribute("data-prop");
          items = items.filter(function (x) { return x !== idx2; });
          delete states[idx2];
          expanded = {};
          renderAll(true);
        }
      });

      /* Pinned summary bar events */
      if (pinsBar) {
        pinsBar.addEventListener("click", function (e) {
          var btn = e.target.closest ? e.target.closest("[data-unpin]") : null;
          if (btn) {
            var idx = +btn.getAttribute("data-unpin");
            states[idx] = "off";
            expanded = {};
            renderAll(true);
            return;
          }
          var clr = e.target.closest ? e.target.closest("[data-clear-pins]") : null;
          if (clr) {
            items.forEach(function (idx2) {
              if (states[idx2] === "t" || states[idx2] === "f") states[idx2] = "off";
            });
            expanded = {};
            renderAll(true);
          }
        });
      }

      /* Add-property searchable picker */
      function showAddDropdown() {
        if (!addInput || !addResults) return;
        var q = addInput.value.trim();
        var fq = fold(q);
        var hits = [];
        for (var i = 0; i < data.props.length; i++) {
          var p = data.props[i];
          if (!q || matches(p.f || p.n, q)) hits.push({ idx: i, p: p, inList: items.indexOf(i) >= 0 });
        }
        hits.sort(function (a, b) {
          if (a.inList !== b.inList) return a.inList ? 1 : -1;
          if (fq) {
            var ap = fold(a.p.n).indexOf(fq) === 0 ? 0 : 1;
            var bp = fold(b.p.n).indexOf(fq) === 0 ? 0 : 1;
            if (ap !== bp) return ap - bp;
          }
          if (a.p.m !== b.p.m) return b.p.m - a.p.m;
          return a.idx - b.idx;
        });
        var slice = hits.slice(0, 14);
        if (!slice.length) {
          addResults.innerHTML = '<li class="ga-none">No matching property.</li>';
        } else {
          addResults.innerHTML = slice.map(function (h) {
            var tag = h.inList ? '<span class="ga-tag">in list</span>'
              : '<span class="ga-group">' + gridEsc(h.p.g) + "</span>";
            return (
              '<li class="ga-item" data-idx="' + h.idx + '">' +
              '<button type="button" class="ga-pick" data-action="col">' +
              '<span class="ga-name">' + gridEsc(h.p.n) + "</span>" + tag + "</button>" +
              '<span class="ga-quick">' +
              '<button type="button" class="gp-pin gp-pin-t" data-action="t" title="Pin to true (✓)">✓</button>' +
              '<button type="button" class="gp-pin gp-pin-f" data-action="f" title="Pin to false (✗)">✗</button>' +
              "</span></li>"
            );
          }).join("");
        }
        addResults.hidden = false;
      }

      function pickAddedProp(idx, action) {
        if (items.indexOf(idx) < 0) items.push(idx);
        states[idx] = action || "col";
        expanded = {};
        if (addInput) addInput.value = "";
        if (addResults) { addResults.hidden = true; addResults.innerHTML = ""; }
        renderAll(true);
      }

      if (addInput && addResults) {
        addInput.addEventListener("focus", showAddDropdown);
        addInput.addEventListener("input", showAddDropdown);
        addInput.addEventListener("keydown", function (e) {
          if (e.key === "Escape") {
            addResults.hidden = true;
          } else if (e.key === "Enter") {
            var first = addResults.querySelector(".ga-item");
            if (first) {
              e.preventDefault();
              pickAddedProp(+first.getAttribute("data-idx"), "col");
            }
          } else if (e.key === "ArrowDown") {
            var btn = addResults.querySelector(".ga-pick");
            if (btn) { e.preventDefault(); btn.focus(); }
          }
        });
        addResults.addEventListener("click", function (e) {
          var btn = e.target.closest ? e.target.closest("[data-action]") : null;
          if (!btn) return;
          var li = btn.closest(".ga-item");
          if (!li) return;
          pickAddedProp(+li.getAttribute("data-idx"), btn.getAttribute("data-action"));
        });
        addResults.addEventListener("keydown", function (e) {
          var picks = Array.prototype.slice.call(addResults.querySelectorAll(".ga-pick"));
          var i = picks.indexOf(document.activeElement);
          if (e.key === "Escape") { addResults.hidden = true; addInput.focus(); return; }
          if (i < 0) return;
          if (e.key === "ArrowDown" && i + 1 < picks.length) { e.preventDefault(); picks[i + 1].focus(); }
          if (e.key === "ArrowUp") { e.preventDefault(); (i > 0 ? picks[i - 1] : addInput).focus(); }
        });
        document.addEventListener("click", function (e) {
          if (!addResults.hidden && !panel.querySelector(".grid-add-wrap").contains(e.target)) {
            addResults.hidden = true;
          }
        });
      }

      /* Presets, reset, space filter, mode, sort, unknown toggle */
      if (presetSelect) {
        presetSelect.addEventListener("change", function () {
          applyPreset(presetSelect.value, true);
        });
      }
      if (resetBtn) {
        resetBtn.addEventListener("click", function () {
          mode = "best";
          sort = "most-true";
          query = "";
          includeUnknown = false;
          if (filterInput) filterInput.value = "";
          if (sortSelect) sortSelect.value = "most-true";
          if (unknownBox) unknownBox.checked = false;
          applyPreset("core", true);
        });
      }
      if (filterInput) {
        filterInput.addEventListener("input", function () {
          query = filterInput.value;
          expanded = {};
          renderAll(true);
        });
      }
      modeBtns.forEach(function (btn) {
        btn.addEventListener("click", function () {
          var next = btn.getAttribute("data-mode");
          if (next === mode) return;
          mode = next;
          expanded = {};
          renderAll(true);
        });
      });
      if (sortSelect) {
        sortSelect.addEventListener("change", function () {
          sort = sortSelect.value;
          renderAll(true);
        });
      }
      if (unknownBox) {
        unknownBox.addEventListener("change", function () {
          includeUnknown = unknownBox.checked;
          expanded = {};
          renderAll(true);
        });
      }

      /* Expand / collapse "+N more" alternative spaces per combination */
      table.addEventListener("click", function (e) {
        var btn = e.target.closest ? e.target.closest(".grid-more-btn") : null;
        if (!btn || !currentView) return;
        var key = btn.getAttribute("data-key");
        if (expanded[key]) delete expanded[key];
        else expanded[key] = true;
        renderTable(currentView);
      });

      /* Hovering a cell names it */
      table.addEventListener("mouseover", function (e) {
        var a = e.target.closest ? e.target.closest("td a") : null;
        if (!a || a.title) return;
        var td = a.parentNode;
        var tr = td.parentNode;
        if (tr.classList.contains("grid-alt-row") || tr.classList.contains("grid-empty-row")) return;
        var head = table.tHead && table.tHead.rows[0];
        var th = head && head.cells[td.cellIndex];
        var spLink = tr.cells[0] && tr.cells[0].querySelector("a");
        var spName = spLink ? spLink.textContent.trim() : tr.cells[0].textContent.trim();
        var detSuffix = td.classList.contains("col-determined") ? " (determined by pinned properties)" : "";
        a.title = spName + " — " + (th ? th.textContent.trim() : "") + ": " + a.textContent.trim() + detSuffix;
      });

      /* Initialize from URL hash or default preset */
      if (!readHash()) {
        applyPreset("core", false);
      } else {
        renderAll(false);
      }
      initialized = true;
    }

    if (window.TBX_GRID) start();
    else window.addEventListener("load", start);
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
    var id;
    try { id = decodeURIComponent(location.hash.slice(1)); }
    catch (e) { return; }
    var el = id && document.getElementById(id);
    if (!el) return;
    var opened = false;
    if (el.matches(".dag-node rect")) el.scrollIntoView({ block: "center", inline: "center" });
    var proof = el.matches(".cell-detail") && el.querySelector("details.derivation");
    if (proof && !proof.open) { proof.open = true; opened = true; }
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
    var rows = list.filter(function (x) {
      if (st === "half") {
        if (x.state !== "half") return false;
      } else if (st === "unsolved") {
        if ((x.state || x.st) !== "open") return false;
      } else if (st !== "all" && x.st !== st) {
        return false;
      }
      if (tier && x.g !== tier) return false;
      if (opts.difficulty && x.difficulty !== opts.difficulty) return false;
      if (domain && x.d !== domain) return false;
      if (ty && x.ty !== ty) return false;
      if (prov && x.p !== prov) return false;
      if (q && !matches(x.i + " | " + x.t + " | " + x.au + " | " + x.dl + " | " + x.src + " | " + x.ln, q)) return false;
      return true;
    });
    if (opts.order === "points") rows.sort(function (a, b) { return b.points - a.points; });
    if (opts.order === "importance") rows.sort(function (a, b) { return b.flagship - a.flagship; });
    if (opts.order === "easy" || opts.order === "hard") {
      rows.sort(function (a, b) {
        if (a.difficulty === b.difficulty) return 0;
        if (a.difficulty === "unknown") return 1;
        if (b.difficulty === "unknown") return -1;
        return (opts.order === "easy" ? 1 : -1) * a.difficulty.localeCompare(b.difficulty);
      });
    }
    return rows;
  }

  function problemWeight(x, bias) {
    if (bias === "flagship") return x.flagship || 1;
    if (bias === "accessible") return x.accessible || 1;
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
    var orderEl = document.getElementById("op-order");
    var difficultyEl = document.getElementById("op-difficulty");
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
        tbody.innerHTML = '<tr><td colspan="9" class="muted">No problems match the current filters.</td></tr>';
      } else {
        var pageSuffix = pages > 1 ? " (page " + (page + 1) + " of " + pages + ")" : "";
        countEl.textContent = "Showing " + (start + 1) + "–" + (start + slice.length) + " of " + total.toLocaleString() + " matching problem" + (total === 1 ? "" : "s") + pageSuffix + ".";
        tbody.innerHTML = slice.map(function (x) {
          var href = esc(root + "problems/" + x.s + ".html");
          var domHref = esc(root + "problems/domain/" + x.d + ".html");
          var au = x.au ? '<span class="op-authors"> — ' + esc(x.au) + "</span>" : "";
          var stLabel = x.stl || (x.st === "solved" ? "Solved" : "Open");
          var ptsCell = (x.points != null ? Number(x.points).toLocaleString() : "");
          return (
            "<tr>" +
            '<td class="op-cell-id"><a href="' + href + '"><code>' + esc(x.i) + "</code></a></td>" +
            '<td><span class="op-pill op-pill-tier op-tier-' + esc(x.g.toLowerCase()) + '">' + esc(x.g) + "</span></td>" +
            "<td>" + esc(x.difficulty === "unknown" ? "Unrated" : x.difficulty) + "</td><td>" + ptsCell + "</td>" +
            '<td><a href="' + href + '">' + (x.th || esc(x.t)) + "</a>" + au + "</td>" +
            '<td><a href="' + domHref + '">' + (x.dlh || esc(x.dl)) + "</a></td>" +
            '<td><span class="op-pill op-pill-type">' + esc(x.tyl) + "</span></td>" +
            "<td>" + esc(x.pl) + "</td>" +
            '<td><span class="op-pill op-pill-status op-status-' + esc(x.state || x.st) + '">' + esc(stLabel) + "</span></td>" +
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
        order: orderEl ? orderEl.value : "",
        difficulty: difficultyEl ? difficultyEl.value : "",
        tier: tierEl ? tierEl.value : "",
        domain: domEl ? domEl.value : "",
        type: typeEl ? typeEl.value : "",
        prov: provEl ? provEl.value : "",
        status: statusEl ? statusEl.value : "open"
      });
      if (randBtn) randBtn.disabled = !filtered.length;
      page = 0;
      renderPage();
    }

    if (form) form.addEventListener("submit", function (e) { e.preventDefault(); });
    [qEl, orderEl, difficultyEl, tierEl, domEl, typeEl, provEl, statusEl].forEach(function (el) {
      if (!el) return;
      el.addEventListener(el.tagName === "INPUT" ? "input" : "change", apply);
    });
    if (typeof URLSearchParams === "function" && window.location && window.location.search) {
      var params = new URLSearchParams(window.location.search);
      var setIfValid = function (el, val) {
        if (!el || val == null || val === "") return;
        if (el.tagName === "SELECT") {
          for (var i = 0; i < el.options.length; i++) {
            if (el.options[i].value === val) { el.value = val; return; }
          }
        } else {
          el.value = val;
        }
      };
      setIfValid(qEl, params.get("q"));
      setIfValid(tierEl, params.get("tier"));
      setIfValid(difficultyEl, params.get("difficulty"));
      setIfValid(domEl, params.get("domain"));
      setIfValid(typeEl, params.get("type"));
      setIfValid(provEl, params.get("prov"));
      setIfValid(statusEl, params.get("status"));
      setIfValid(orderEl, params.get("order"));
    }
    if (randBtn) {
      randBtn.addEventListener("click", function () {
        var pool = filtered;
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

  // A partial assignment can refute a clause or force its last unknown literal.
  // Keep just the dependency chain of a conflict, in proof order.
  function finderConflict(data, pins, rules, clauses) {
    var values = new Int8Array(data.props.length).fill(-1);
    pins.forEach(function (pair) { values[pair[0]] = Number(pair[1]); });
    var reasons = new Map();
    var conflict = propagate(clauses, values, reasons);
    var steps = [];
    function explain(index, conclusion) {
      var rule = rules[index];
      for (var code of rule.l) {
        var prop = code >> 1;
        if (reasons.has(prop)) {
          var reason = reasons.get(prop);
          reasons.delete(prop);
          explain(reason, prop);
        }
      }
      steps.push({ rule: rule, property: conclusion, value: Boolean(values[conclusion]) });
    }
    if (conflict !== -1) explain(conflict, null);
    return steps;
  }

  function findExamples(data, pins) {
    var examples = [], conditional = [], possible = [], proof = [];
    if (!pins.length) return { examples, conditional, possible, proof };
    for (var space of data.spaces) {
      var independent = [], unknown = [];
      var compatible = pins.every(function (pair) {
        var i = pair[0], code = space.c[i].toLowerCase();
        if ((space.e || []).includes(i)) return false;
        if (code === "u") unknown.push(i);
        else if (code === "i") independent.push(2 * i + Number(pair[1]));
        else return code === (pair[1] ? "t" : "f");
        return true;
      });
      if (!compatible || unknown.length === pins.length) continue;
      var rows = unknown.length ? possible : independent.length || space.r ? conditional : examples;
      var item = { space };
      if (unknown.length) item.unknown = unknown;
      if (independent.length) {
        // Never combine cases taken from different sets of assumptions.
        for (var branch of space.cases || []) {
          if (independent.every(function (lit) { return branch.l.includes(lit); }))
            rows.push({ ...item, assumptions: branch.r });
        }
      } else {
        if (space.r) item.assumptions = space.r;
        rows.push(item);
      }
    }
    var rules = data.theorems.filter(function (t) { return t.u && t.z !== 0; });
    var clauses = rules.map(function (t) { return t.l; });
    if (!examples.length && !conditional.length) proof = finderConflict(data, pins, rules, clauses);
    // A missing value can still conflict with a combination of known facts.
    possible = proof.length ? [] : possible.filter(function (item) {
      var sp = item.space;
      var values = new Int8Array(sp.c.length).fill(-1);
      for (var i = 0; i < sp.c.length; i++) {
        if (sp.e && sp.e.includes(i)) continue;
        var code = sp.c[i].toLowerCase();
        if (code === "t" || code === "f") values[i] = Number(code === "t");
      }
      var branch = (sp.cases || []).find(function (c) { return c.r === item.assumptions; });
      if (branch) branch.l.forEach(function (lit) { values[lit >> 1] = lit & 1; });
      pins.forEach(function (pair) { values[pair[0]] = Number(pair[1]); });
      return propagate(clauses, values) === -1;
    });
    possible.sort(function (a, b) { return a.unknown.length - b.unknown.length; });
    return { examples, conditional, possible, proof };
  }
  if (typeof window !== "undefined") {
    window.TBX_FIND_EXAMPLES = findExamples;
    window.TBX_COMPUTE_DETERMINED = computeDeterminedByPins;
  }

  function initFinder(box) {
    var data = window.TBX_GRID;
    var search = box.querySelector("#find-property");
    var options = box.querySelector("#find-options");
    var selected = box.querySelector("#find-selected");
    var status = box.querySelector("#find-status");
    var results = box.querySelector("#find-results");
    var pins = new Map();
    var props = data.props;
    var order = props.map(function (_, i) { return i; });
    function label(i, value) { return (value ? "" : "Not ") + props[i].n; }
    function showOptions() {
      var q = search.value.trim();
      var hits = order.filter(function (i) {
        return !pins.has(i) && matches(props[i].i + " " + props[i].f, q);
      });
      if (q) hits.sort(function (a, b) {
        return Number(fold(props[b].n).startsWith(fold(q))) - Number(fold(props[a].n).startsWith(fold(q)));
      });
      options.innerHTML = hits.map(function (i) {
        var name = gridEsc(props[i].n);
        return '<li><a href="' + gridEsc(props[i].u) + '">' + name + '</a>' +
          '<button data-yes="' + i + '" aria-label="Require property: ' + name + '">Has</button>' +
          '<button data-no="' + i + '" aria-label="Exclude property: ' + name + '">Lacks</button></li>';
      }).join("") || "<li>No more matching properties.</li>";
      options.scrollTop = 0;
    }
    function render() {
      var pairs = Array.from(pins);
      showOptions();
      selected.innerHTML = pairs.map(function (pair) {
        var i = pair[0], name = gridEsc(label(i, pair[1]));
        return '<button data-remove="' + i + '" aria-label="Remove ' + name + '">' + name +
          ' <span aria-hidden="true">×</span></button>';
      }).join("") + (pairs.length > 1 ? '<button data-clear>Clear all</button>' : "");
      results.replaceChildren();
      if (!pairs.length) {
        status.textContent = "Select Has or Lacks to start searching.";
        results.innerHTML = '<p>Matches link to the evidence for each property. Results that need extra assumptions appear separately.</p>';
        return;
      }
      var answer = findExamples(data, pairs);
      if (answer.proof.length) {
        status.textContent = "Impossible in ZFC";
        results.innerHTML = "<p>These implications rule out the requested combination.</p><ol>" +
          answer.proof.map(function (step) {
            return '<li><a href="' + gridEsc(step.rule.u) + '">' + gridEsc(step.rule.n) + "</a>" +
              (step.property === null ? " — contradiction" : " ⇒ " + gridEsc(label(step.property, step.value))) + "</li>";
          }).join("") + "</ol>";
        return;
      }
      var count = answer.examples.length;
      status.textContent = count ? count + (count === 1 ? " example" : " examples") + " in ZFC" :
        answer.conditional.length ? "No unconditional example found." :
        "No verified match found in the database.";
      function list(rows) {
        var ul = document.createElement("ul");
        results.append(ul);
        var offset = 0;
        function more() {
          var batch = rows.slice(offset, offset + 10);
          for (var item of batch) {
            var sp = item.space;
            var links = pairs.filter(function (pair) {
              return !item.unknown || !item.unknown.includes(pair[0]);
            }).map(function (pair) {
              var i = pair[0];
              var href = /[A-Z]/.test(sp.c[i]) ? sp.u : cellHrefPrefix(sp.u) + props[i].i;
              return '<a href="' + gridEsc(href) + '">' + gridEsc(label(i, pair[1])) + '</a>';
            });
            ul.insertAdjacentHTML("beforeend", '<li><a href="' + gridEsc(sp.u) + '">' + gridEsc(sp.n) + '</a>' +
              (item.assumptions ? '<div>Assuming ' + gridEsc(item.assumptions.join(" and ")) + '</div>' : '') +
              '<div class="evidence">' + links.join(" · ") + '</div>' +
              (item.unknown ? '<div>Unknown: ' + item.unknown.map(function (i) {
                return gridEsc(props[i].n);
              }).join(", ") + '</div>' : '') + '</li>');
          }
          offset += batch.length;
          button.hidden = offset >= rows.length;
        }
        var button = document.createElement("button");
        button.textContent = "Show more";
        button.onclick = more;
        results.append(button);
        more();
      }
      if (count) list(answer.examples);
      if (answer.conditional.length) {
        results.insertAdjacentHTML("beforeend", "<h2>Conditional examples</h2>");
        list(answer.conditional);
      }
      if (answer.possible.length) {
        results.insertAdjacentHTML("beforeend", "<h2>Possible matches</h2>");
        list(answer.possible);
      }
    }
    function load() {
      pins.clear();
      var query = new URLSearchParams(location.hash.slice(1));
      query.forEach(function (v, id) {
        var i = props.findIndex(function (p) { return p.i === id; });
        if (i >= 0 && (v === "1" || v === "0")) pins.set(i, v === "1");
      });
      render();
    }
    box.querySelector("#find-jump").onclick = function () { status.focus(); };
    search.oninput = showOptions;
    box.addEventListener("click", function (event) {
      var button = event.target.closest("button");
      if (!button) return;
      var d = button.dataset;
      if ("remove" in d) pins.delete(+d.remove);
      else if ("clear" in d) pins.clear();
      else if ("yes" in d || "no" in d) pins.set(+(d.yes || d.no), "yes" in d);
      else return;
      search.value = "";
      var query = new URLSearchParams();
      pins.forEach(function (v, i) { query.set(props[i].i, v ? "1" : "0"); });
      location.hash = query.toString();
      search.focus({ preventScroll: true });
    });
    window.addEventListener("hashchange", load);
    load();
  }

  // Keep the source order and the full page usable without JavaScript.
  function initContents() {
    var main = document.querySelector("main");
    if (!main || !main.querySelector("h1") || document.body.classList.contains("wide-page") ||
        main.querySelector(".hero, .diagram-links, .op-toc, .page-contents, .op-browser, .op-resolved-browser")) return;
    var headings = Array.from(main.querySelectorAll("h2")).filter(function (h) {
      return !h.closest("details, nav, .cell-detail, .result-detail, [data-filter-group], .sr-only, .theorems");
    });
    if (headings.length < 3 || headings.length > 30 || main.scrollHeight < 1500) return;
    var menu = document.createElement("details");
    menu.className = "section-menu";
    menu.innerHTML = '<summary>On this page</summary><nav aria-label="On this page"></nav>';
    var nav = menu.querySelector("nav");
    var links = headings.map(function (h, i) {
      if (!h.id) h.id = "section-" + (i + 1);
      var a = document.createElement("a");
      a.href = "#" + h.id;
      var title = h.cloneNode(true);
      title.querySelectorAll(".group-count, .draft-label, mjx-assistive-mml").forEach(function (el) { el.remove(); });
      a.textContent = title.textContent.trim();
      nav.appendChild(a);
      return a;
    });
    var wide = window.matchMedia("(min-width: 80rem)");
    function place() {
      menu.open = wide.matches;
      if (wide.matches) main.after(menu);
      else main.querySelector("h1").after(menu);
    }
    place();
    wide.addEventListener("change", place);
    nav.addEventListener("click", function () { if (!wide.matches) menu.open = false; });
    function update() {
      var current = -1;
      headings.forEach(function (h, i) { if (h.getBoundingClientRect().top <= 80) current = i; });
      links.forEach(function (a, i) {
        if (current === i) a.setAttribute("aria-current", "location");
        else a.removeAttribute("aria-current");
      });
    }
    window.addEventListener("scroll", update, { passive: true });
    update();
  }

  function initHasse(section) {
    var svg = section.querySelector("svg");
    var prefix = svg.id + "-node-";
    var nodes = new Map();
    svg.querySelectorAll(".dag-node rect").forEach(function (rect) {
      nodes.set(rect.id.slice(prefix.length), rect);
    });
    var edges = Array.from(svg.querySelectorAll(".dag-hit"));
    var incoming = new Map(), outgoing = new Map();
    nodes.forEach(function (_, id) {
      incoming.set(id, []);
      outgoing.set(id, []);
    });
    edges.forEach(function (edge) {
      incoming.get(edge.dataset.to).push(edge);
      outgoing.get(edge.dataset.from).push(edge);
    });
    // Follow each direction separately. A common consequence doesn't make
    // two stronger properties comparable.
    function trace(id) {
      var active = new Set();
      var related = new Set([id]);
      for (var adj of [outgoing, incoming]) {
        var next = new Set([id]);
        for (var p of next) {
          for (var edge of adj.get(p) || []) {
            var q = adj === outgoing ? edge.dataset.to : edge.dataset.from;
            next.add(q);
            related.add(q);
            active.add(edge);
          }
        }
      }
      edges.forEach(function (edge) {
        edge.parentNode.classList.toggle("traced", active.has(edge));
      });
      nodes.forEach(function (rect, key) {
        rect.classList.toggle("related", related.has(key));
        rect.classList.toggle("chosen", key === id);
      });
    }
    function preview(event) {
      var node = event.target.closest(".dag-node");
      if (node) trace(node.querySelector("rect").id.slice(prefix.length));
    }
    svg.addEventListener("mouseover", preview);
    svg.addEventListener("focusin", preview);
    function restore() { trace(null); }
    svg.addEventListener("mouseleave", restore);
    svg.addEventListener("focusout", restore);
  }

  function initDiagramBrowser(box) {
    var sections = box.querySelectorAll(".hasse");
    var menu = box.querySelector(".diagram-links");
    var links = menu.querySelectorAll("a");
    var input = box.querySelector("input");
    function filter() {
      var count = 0;
      links.forEach(function (a) {
        a.hidden = !matches(a.textContent + " " + a.dataset.properties, input.value);
        if (!a.hidden) count++;
      });
      menu.querySelector("span").hidden = count > 0;
    }
    function show() {
      var target = document.getElementById(location.hash.slice(1));
      var selected = (target && target.closest(".hasse")) || sections[0];
      sections.forEach(function (section) { section.hidden = section !== selected; });
      links.forEach(function (link) {
        if (link.hash !== "#" + selected.id) {
          link.removeAttribute("aria-current");
          return;
        }
        link.setAttribute("aria-current", "location");
        if (link.hidden) { input.value = ""; filter(); }
        if (link.offsetTop < menu.scrollTop ||
            link.offsetTop + link.offsetHeight > menu.scrollTop + menu.clientHeight)
          menu.scrollTop = link.offsetTop - menu.clientHeight / 2;
      });
    }
    input.oninput = filter;
    input.onkeydown = function (event) {
      var first = menu.querySelector("a:not([hidden])");
      if (event.key === "Enter" && first) first.click();
    };
    menu.addEventListener("click", function (event) {
      var link = event.target.closest("a");
      if (!link || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
      event.preventDefault();
      if (link.hash !== location.hash) history.pushState(null, "", link.hash);
      show();
    });
    window.addEventListener("hashchange", show);
    sections.forEach(initHasse);
    show();
  }

  function cardinalMatches(known, requested) {
    return !requested || known === requested ||
      (requested === "≤" && (known === "<" || known === "=")) ||
      (requested === "≥" && (known === ">" || known === "="));
  }

  // Unfloored.finite_profile_iff, including the exceptional empty space.
  function finiteRealisation(n, r, a, b, q, e) {
    var counts = [n, r, a, b, q, e];
    if (!counts.every(function (v) { return Number.isSafeInteger(v) && v >= 0; })) {
      return { reason: "Enter six nonnegative whole numbers in the safe integer range." };
    }
    if (n === 0) {
      return counts.every(function (v) { return v === 0; }) ?
        { possible: true, reason: "The empty space has these values." } :
        { possible: false, reason: "The empty space requires six zeros." };
    }
    if (!a || !b || a > q || b > q) {
      return { possible: false, reason: "Both density and Lindelöf degree must lie between 1 and the spread." };
    }
    var extra = Number(a < q) + Number(b < q);
    if (r - q < extra) {
      return { possible: false, reason: "The weight must be at least the spread plus " + extra + "." };
    }
    if (e > b) return { possible: false, reason: "Extent exceeds the Lindelöf degree." };
    if (n - r < b - e) {
      return { possible: false, reason: "The number of points must be at least the weight plus " + (b - e) + "." };
    }
    if (r < n && e === r) {
      return { possible: false, reason: "Extent equal to weight leaves no class that can be repeated." };
    }
    return { possible: true, reason: (n === r ? "A T₀ space" : "A space with indistinguishable points") +
      " has these values. One construction uses a chain of " + (r - q + 1) +
      " and " + (q - 1) + " further elements. The number of extra copies is " + (n - r) + "." };
  }

  function initFiniteTest(form) {
    function update() {
      var result = finiteRealisation.apply(null, ["n", "r", "a", "b", "q", "e"].map(function (key) {
        return form.elements.namedItem(key).valueAsNumber;
      }));
      form.querySelector("output").textContent =
        (result.possible === false ? "Impossible. " : "") + result.reason;
    }
    form.addEventListener("input", update);
    form.addEventListener("reset", function () { window.setTimeout(update, 0); });
    form.addEventListener("submit", function (event) { event.preventDefault(); update(); });
    update();
  }

  function initCardinals(form) {
    var grid = document.getElementById(form.getAttribute("aria-controls"));
    var fields = form.elements;
    var n = fields.left.options.length;
    var entries = Array.from(grid.tBodies[0].rows, function (row) {
      return { row: row, name: row.cells[0].textContent.toLowerCase(), order: row.dataset.order };
    });
    var lastPair = -1;
    function update() {
      var a = Number(fields.left.value), b = Number(fields.right.value);
      var pair = a * n + b, count = 0;
      var query = fields.query.value.trim().toLowerCase();
      var op = fields.relation.value;
      if (pair !== lastPair) {
        Array.from(grid.rows).forEach(function (row) {
          Array.from(row.cells).forEach(function (cell, i) {
            cell.classList.toggle("chosen", i === a + 1 || i === b + 1);
          });
        });
        lastPair = pair;
      }
      entries.forEach(function (entry) {
        var show = entry.name.includes(query) && cardinalMatches(entry.order[pair], op);
        entry.row.hidden = !show;
        if (show) count++;
      });
      form.querySelector("output").textContent = count + " of " + entries.length + " spaces";
    }
    form.addEventListener("input", update);
    form.addEventListener("submit", function (e) { e.preventDefault(); });
    form.addEventListener("reset", function () { setTimeout(update, 0); });
    update();
  }

  function profileMatches(code, status, filters, exclusions) {
    if (filters.excluded && !(exclusions || "").split(" ").includes(filters.excluded)) return false;
    if (filters.kind && filters.kind !== status) return false;
    if (filters.levels && Number(filters.levels) !== Number(code[1]) - 1) return false;
    if (!code.startsWith(filters.code)) return false;
    var a = code[filters.left], b = code[filters.right];
    return cardinalMatches(a < b ? "<" : a > b ? ">" : "=", filters.relation);
  }

  function initProfiles(form) {
    var fields = form.elements;
    var table = document.getElementById("classic-six");
    // The finite calculator uses the same form style on a separate page.
    if (!table) return;
    var rows = Array.from(table.tBodies[0].rows);
    var summary = form.querySelector("output");
    function update() {
      var filters = {kind: fields.kind.value, excluded: fields.excluded.value, code: fields.code.value.trim(),
        levels: fields.levels.value, left: fields.left.value, right: fields.right.value,
        relation: fields.relation.value};
      var count = 0;
      rows.forEach(function (row) {
        var match = profileMatches(row.id.slice(5), row.dataset.kind, filters, row.dataset.excluded);
        row.hidden = !match;
        if (match) count++;
      });
      summary.textContent = count + " of " + rows.length + " profiles";
    }
    function reveal() {
      if (!/^#rank-[0-7]{8}$/.test(location.hash)) return;
      var row = document.getElementById(location.hash.slice(1));
      if (row && row.hidden) {
        form.reset();
        update();
        row.scrollIntoView();
      }
    }
    form.addEventListener("input", update);
    form.addEventListener("submit", function (e) { e.preventDefault(); });
    form.addEventListener("reset", function () { setTimeout(update, 0); });
    window.addEventListener("hashchange", reveal);
    update();
    reveal();
  }


  /* ---------- Interactive zoomable UTC bounds chart ---------- */

  var BOUNDS_MONTHS = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

  function pad2(n) { return n < 10 ? "0" + n : String(n); }

  function boundsNiceTicks(lo, hi, targetTicks) {
    targetTicks = targetTicks || 6;
    if (!(hi > lo)) {
      hi = lo + 1.0;
    }
    var span = hi - lo;
    var raw = span / Math.max(2, targetTicks);
    var mag = Math.pow(10, Math.floor(Math.log(raw) / Math.LN10));
    var step = 10 * mag;
    var mults = [1, 2, 2.5, 5, 10];
    for (var i = 0; i < mults.length; i++) {
      if (mults[i] * mag >= raw - 1e-12) { step = mults[i] * mag; break; }
    }
    var tMin = Math.floor(lo / step) * step;
    var tMax = Math.ceil(hi / step) * step;
    if (tMin < 0 && lo >= 0) tMin = 0;
    if (tMax <= tMin) tMax = tMin + step;
    var ticks = [];
    var cur = tMin;
    while (cur <= tMax + step * 1e-6 && ticks.length < 24) {
      ticks.push(Math.round(cur * 1e6) / 1e6);
      cur += step;
    }
    return { min: tMin, max: tMax, ticks: ticks };
  }

  function boundsFormatUtcFull(ms) {
    var d = new Date(ms);
    return d.getUTCFullYear() + "-" + pad2(d.getUTCMonth() + 1) + "-" + pad2(d.getUTCDate()) +
      " " + pad2(d.getUTCHours()) + ":" + pad2(d.getUTCMinutes()) + " UTC";
  }

  function boundsFormatUtcRange(tMin, tMax) {
    var d0 = new Date(tMin);
    var d1 = new Date(tMax);
    var sameDay = d0.getUTCFullYear() === d1.getUTCFullYear() &&
      d0.getUTCMonth() === d1.getUTCMonth() &&
      d0.getUTCDate() === d1.getUTCDate();
    if (sameDay) {
      return d0.getUTCFullYear() + "-" + pad2(d0.getUTCMonth() + 1) + "-" + pad2(d0.getUTCDate()) +
        " · " + pad2(d0.getUTCHours()) + ":" + pad2(d0.getUTCMinutes()) + "–" +
        pad2(d1.getUTCHours()) + ":" + pad2(d1.getUTCMinutes()) + " UTC";
    }
    var spanHours = (tMax - tMin) / 3600000;
    if (spanHours <= 72) {
      return BOUNDS_MONTHS[d0.getUTCMonth()] + " " + d0.getUTCDate() + " " +
        pad2(d0.getUTCHours()) + ":" + pad2(d0.getUTCMinutes()) + " – " +
        BOUNDS_MONTHS[d1.getUTCMonth()] + " " + d1.getUTCDate() + " " +
        pad2(d1.getUTCHours()) + ":" + pad2(d1.getUTCMinutes()) + " UTC";
    }
    return d0.getUTCFullYear() + "-" + pad2(d0.getUTCMonth() + 1) + "-" + pad2(d0.getUTCDate()) +
      " – " + d1.getUTCFullYear() + "-" + pad2(d1.getUTCMonth() + 1) + "-" + pad2(d1.getUTCDate()) + " UTC";
  }

  function boundsUtcTicks(tMin, tMax) {
    var span = tMax - tMin;
    if (!(span > 0)) return [];
    var MIN = 60000;
    var HOUR = 3600000;
    var DAY = 86400000;
    var steps = [
      15 * MIN, 30 * MIN, 1 * HOUR, 2 * HOUR, 3 * HOUR, 4 * HOUR, 6 * HOUR, 12 * HOUR,
      1 * DAY, 2 * DAY, 3 * DAY, 5 * DAY, 7 * DAY, 14 * DAY, 30 * DAY
    ];
    var step = steps[steps.length - 1];
    for (var i = 0; i < steps.length; i++) {
      if (span / steps[i] <= 6.5) { step = steps[i]; break; }
    }
    var first = Math.ceil(tMin / step) * step;
    var out = [];
    var d0 = new Date(tMin);
    var d1 = new Date(tMax);
    var sameDay = d0.getUTCFullYear() === d1.getUTCFullYear() &&
      d0.getUTCMonth() === d1.getUTCMonth() &&
      d0.getUTCDate() === d1.getUTCDate();
    for (var t = first; t <= tMax + 1000 && out.length < 12; t += step) {
      var d = new Date(t);
      var lbl;
      if (step < DAY) {
        var hhmm = pad2(d.getUTCHours()) + ":" + pad2(d.getUTCMinutes());
        if (sameDay) {
          lbl = hhmm;
        } else if (d.getUTCHours() === 0 && d.getUTCMinutes() === 0) {
          lbl = BOUNDS_MONTHS[d.getUTCMonth()] + " " + d.getUTCDate();
        } else {
          lbl = (out.length === 0 ? BOUNDS_MONTHS[d.getUTCMonth()] + " " + d.getUTCDate() + " " : "") + hhmm;
        }
      } else {
        lbl = BOUNDS_MONTHS[d.getUTCMonth()] + " " + d.getUTCDate();
      }
      out.push({ t: t, label: lbl });
    }
    if (!out.length) {
      out.push({ t: tMin, label: boundsFormatUtcFull(tMin).slice(5, 16) });
      out.push({ t: tMax, label: boundsFormatUtcFull(tMax).slice(5, 16) });
    }
    return out;
  }

  function boundsInterpAt(pts, field, tQuery) {
    if (!pts.length) return 0;
    if (tQuery < pts[0].t) return pts[0][field];
    if (tQuery >= pts[pts.length - 1].t) return pts[pts.length - 1][field];
    for (var i = 1; i < pts.length; i++) {
      if (pts[i].t > tQuery) {
        var a = pts[i - 1], b = pts[i];
        var dt = b.t - a.t;
        if (!(dt > 0)) return b[field];
        var frac = (tQuery - a.t) / dt;
        return a[field] + frac * (b[field] - a[field]);
      }
    }
    return pts[pts.length - 1][field];
  }

  function initBoundsChart(rootEl) {
    var dataEl = rootEl.querySelector(".bounds-chart-data");
    var stage = rootEl.querySelector(".bounds-stage");
    var toolbar = rootEl.querySelector(".bounds-toolbar");
    var rangeLabel = rootEl.querySelector(".bounds-range-label");
    var resetBtn = rootEl.querySelector(".bounds-reset");
    var tooltip = rootEl.querySelector(".bounds-tooltip");
    if (!dataEl || !stage) return;

    var cfg;
    try { cfg = JSON.parse(dataEl.textContent || "{}"); } catch (e) { return; }
    var rawPts = cfg.points || [];
    if (rawPts.length < 2) return;

    var pts = rawPts.map(function (p) {
      var t = Date.parse(p.ts);
      return {
        captured: Date.parse(p.captured || p.ts),
        t: isNaN(t) ? 0 : t,
        label: p.label,
        n: p.n,
        pad: p.pad || 0,
        uZfc: p.uZfc,
        uEff: p.uEff,
        uCons: p.uCons,
        lZfc: p.lZfc,
        uRaw: p.uRaw,
        lRaw: p.lRaw,
        gap: p.gap
      };
    });

    var fullMin = pts[0].t;
    var fullMax = pts[pts.length - 1].t;
    if (!(fullMax > fullMin)) return;

    var W = cfg.width || 820;
    var H = cfg.height || 330;
    var ml = 52, mr = 168, mt = 42, mb = 38;
    var pw = W - ml - mr;
    var ph = H - mt - mb;
    var clipId = "bounds-clip-" + Math.random().toString(36).slice(2, 9);

    var viewMin = fullMin;
    var viewMax = fullMax;
    var activePreset = "all";
    var dragging = false;
    var dragStartX = 0;
    var dragCurX = 0;

    if (toolbar) toolbar.hidden = false;

    var presetBtns = Array.prototype.slice.call(rootEl.querySelectorAll(".bounds-presets button"));
    var fullSpan = fullMax - fullMin;
    var presetDur = {
      "7d": 7 * 86400000,
      "48h": 48 * 3600000,
      "24h": 24 * 3600000
    };
    presetBtns.forEach(function (btn) {
      var key = btn.getAttribute("data-range");
      if (key !== "all" && presetDur[key]) {
        if (fullSpan <= presetDur[key] * 1.05) {
          btn.hidden = true;
        }
      }
      btn.addEventListener("click", function () {
        if (key === "all") {
          setView(fullMin, fullMax, "all");
        } else if (presetDur[key]) {
          setView(Math.max(fullMin, fullMax - presetDur[key]), fullMax, key);
        }
      });
    });

    if (resetBtn) {
      resetBtn.addEventListener("click", function () {
        setView(fullMin, fullMax, "all");
      });
    }

    function isZoomed() {
      return viewMin > fullMin + 1000 || viewMax < fullMax - 1000;
    }

    function setView(t0, t1, preset) {
      var minSpan = Math.max(60000, fullSpan * 0.002);
      if (t1 - t0 < minSpan) {
        var mid = 0.5 * (t0 + t1);
        t0 = Math.max(fullMin, mid - minSpan * 0.5);
        t1 = Math.min(fullMax, mid + minSpan * 0.5);
      }
      viewMin = Math.max(fullMin, t0);
      viewMax = Math.min(fullMax, t1);
      activePreset = preset || null;
      render();
    }

    function escSvg(s) {
      return String(s).replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
    }

    var currentScale = null;

    function render() {
      var t0 = viewMin, t1 = viewMax;
      var span = Math.max(1, t1 - t0);
      var xOf = function (t) { return ml + pw * ((t - t0) / span); };

      // Collect y-values visible inside [t0, t1] (including boundary interpolations)
      var visY = [
        boundsInterpAt(pts, "uZfc", t0), boundsInterpAt(pts, "uZfc", t1),
        boundsInterpAt(pts, "uEff", t0), boundsInterpAt(pts, "uEff", t1),
        boundsInterpAt(pts, "uCons", t0), boundsInterpAt(pts, "uCons", t1),
        boundsInterpAt(pts, "lZfc", t0), boundsInterpAt(pts, "lZfc", t1)
      ];
      var visPts = [];
      for (var i = 0; i < pts.length; i++) {
        if (pts[i].t >= t0 - 1000 && pts[i].t <= t1 + 1000) {
          visPts.push(pts[i]);
          visY.push(pts[i].uZfc, pts[i].uEff, pts[i].uCons, pts[i].lZfc);
        }
      }
      var yLo = Math.min.apply(null, visY);
      var yHi = Math.max.apply(null, visY);
      var yt = boundsNiceTicks(yLo, yHi, 6);
      var yMin = yt.min, yMax = yt.max;
      var yOf = function (v) { return mt + ph * (1.0 - (v - yMin) / (yMax - yMin)); };

      var endUEff = boundsInterpAt(pts, "uEff", t1);
      var endUZfc = boundsInterpAt(pts, "uZfc", t1);
      var endUCons = boundsInterpAt(pts, "uCons", t1);
      var endLZfc = boundsInterpAt(pts, "lZfc", t1);
      var showUEff = Math.abs(endUZfc - endUEff) > 0.05;
      var showUCons = pts.some(function (p) { return Math.abs(p.uEff - p.uCons) > 0.05; });

      function polyStr(field) {
        return pts.map(function (p) { return xOf(p.t).toFixed(1) + "," + yOf(p[field]).toFixed(1); }).join(" ");
      }

      var topPts = pts.map(function (p) { return xOf(p.t).toFixed(1) + "," + yOf(p.uEff).toFixed(1); });
      var botPts = pts.slice().reverse().map(function (p) { return xOf(p.t).toFixed(1) + "," + yOf(p.lZfc).toFixed(1); });
      var gapPoly = '<polygon points="' + topPts.concat(botPts).join(" ") +
        '" fill="#0f766e" fill-opacity="0.07" stroke="none"/>';

      var grid = [];
      yt.ticks.forEach(function (val) {
        var yp = yOf(val);
        var lbl = Math.abs(val - Math.round(val)) < 1e-6 ? String(Math.round(val)) : val.toFixed(1);
        grid.push('<line x1="' + ml + '" y1="' + yp.toFixed(1) + '" x2="' + (ml + pw) + '" y2="' + yp.toFixed(1) + '" stroke="currentColor" stroke-opacity="0.10"/>');
        grid.push('<text x="' + (ml - 9) + '" y="' + (yp + 3.5).toFixed(1) + '" text-anchor="end" font-size="11" fill="currentColor" opacity="0.62">' + lbl + '</text>');
      });

      var xTicks = boundsUtcTicks(t0, t1);
      var xLabels = [];
      xTicks.forEach(function (tk) {
        var xp = xOf(tk.t);
        if (xp < ml - 2 || xp > ml + pw + 2) return;
        xLabels.push('<line x1="' + xp.toFixed(1) + '" y1="' + (mt + ph) + '" x2="' + xp.toFixed(1) + '" y2="' + (mt + ph + 4) + '" stroke="currentColor" stroke-opacity="0.28"/>');
        xLabels.push('<line x1="' + xp.toFixed(1) + '" y1="' + mt + '" x2="' + xp.toFixed(1) + '" y2="' + (mt + ph) + '" stroke="currentColor" stroke-opacity="0.05"/>');
        var anchor = xp < ml + 28 ? "start" : (xp > ml + pw - 28 ? "end" : "middle");
        xLabels.push('<text x="' + xp.toFixed(1) + '" y="' + (mt + ph + 19) + '" text-anchor="' + anchor + '" font-size="11" fill="currentColor" opacity="0.65">' + escSvg(tk.label) + '</text>');
      });
      var utcAxisNote = (t1 - t0) <= 36 * 3600000 ? "UTC" : "";
      if (utcAxisNote) {
        xLabels.push('<text x="' + (ml + pw) + '" y="' + (mt + ph + 33) + '" text-anchor="end" font-size="9.5" fill="currentColor" opacity="0.52">Time of day (UTC)</text>');
      }

      var lines = [];
      if (showUEff) {
        lines.push('<polyline fill="none" stroke="#b91c1c" stroke-opacity="0.40" stroke-width="1.5" stroke-dasharray="3,3" points="' + polyStr("uZfc") + '"/>');
        lines.push('<polyline fill="none" stroke="#b91c1c" stroke-width="2.3" points="' + polyStr("uEff") + '"/>');
      } else {
        lines.push('<polyline fill="none" stroke="#b91c1c" stroke-width="2.3" points="' + polyStr("uZfc") + '"/>');
      }
      if (showUCons) {
        lines.push('<polyline fill="none" stroke="#6d28d9" stroke-width="1.8" stroke-dasharray="5,3" points="' + polyStr("uCons") + '"/>');
      }
      lines.push('<polyline fill="none" stroke="#0f766e" stroke-width="2.5" points="' + polyStr("lZfc") + '"/>');

      var dots = [];
      visPts.forEach(function (p, idx) {
        var xp = xOf(p.t);
        var isEnd = idx === visPts.length - 1;
        var r = isEnd ? 3.6 : 2.2;
        dots.push('<circle cx="' + xp.toFixed(1) + '" cy="' + yOf(p.uEff).toFixed(1) + '" r="' + r + '" fill="#b91c1c"/>');
        if (showUCons && (isEnd || Math.abs(p.uEff - p.uCons) > 0.05)) {
          dots.push('<circle cx="' + xp.toFixed(1) + '" cy="' + yOf(p.uCons).toFixed(1) + '" r="' + (isEnd ? 3.0 : 2.0) + '" fill="#6d28d9"/>');
        }
        dots.push('<circle cx="' + xp.toFixed(1) + '" cy="' + yOf(p.lZfc).toFixed(1) + '" r="' + r + '" fill="#0f766e"/>');
      });

      var rawCallouts = [
        { y: yOf(endUEff), color: "#b91c1c", name: showUEff ? "Upper bound (eff.)" : "Upper bound (ZFC)", val: endUEff.toFixed(2) + " bits" }
      ];
      if (showUCons) {
        rawCallouts.push({ y: yOf(endUCons), color: "#6d28d9", name: "Consistent bound", val: endUCons.toFixed(2) + " bits" });
      }
      rawCallouts.push({ y: yOf(endLZfc), color: "#0f766e", name: "Witness closure", val: endLZfc.toFixed(2) + " bits" });
      rawCallouts.sort(function (a, b) { return a.y - b.y; });

      var placedY = [];
      var minSep = 34;
      rawCallouts.forEach(function (c, i) {
        var yp = Math.max(mt + 8, Math.min(mt + ph - 12, c.y));
        if (i > 0 && yp - placedY[i - 1] < minSep) yp = placedY[i - 1] + minSep;
        placedY.push(yp);
      });
      for (var k = placedY.length - 1; k >= 0; k--) {
        if (k === placedY.length - 1) placedY[k] = Math.min(mt + ph - 4, placedY[k]);
        else if (placedY[k + 1] - placedY[k] < minSep) placedY[k] = placedY[k + 1] - minSep;
      }

      var callouts = [];
      var xRight = ml + pw;
      var xLbl = xRight + 10;
      rawCallouts.forEach(function (c, i) {
        var yl = placedY[i];
        if (Math.abs(yl - c.y) > 2.5) {
          callouts.push('<line x1="' + (xRight + 2).toFixed(1) + '" y1="' + c.y.toFixed(1) + '" x2="' + (xLbl - 3).toFixed(1) + '" y2="' + yl.toFixed(1) + '" stroke="' + c.color + '" stroke-opacity="0.45" stroke-width="1"/>');
        }
        callouts.push('<text x="' + xLbl + '" y="' + (yl - 1).toFixed(1) + '" font-size="11.5" font-weight="600" fill="' + c.color + '">' + escSvg(c.name) + '</text>');
        callouts.push('<text x="' + xLbl + '" y="' + (yl + 12).toFixed(1) + '" font-size="11" fill="currentColor" opacity="0.72">' + escSvg(c.val) + '</text>');
      });

      var endGap = Math.max(0, endUEff - endLZfc);
      var subText = "Gap: " + endGap.toFixed(2) + " bits" + (isZoomed() ? " (zoomed)" : "");

      var svgStr =
        '<svg class="bounds-chart" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ' + W + ' ' + H +
        '" role="img" aria-label="' + escSvg(cfg.title || "Combinatorial bounds over time") + '">' +
        '<defs><clipPath id="' + clipId + '"><rect x="' + ml + '" y="' + mt + '" width="' + pw + '" height="' + ph + '"/></clipPath></defs>' +
        '<text x="' + ml + '" y="22" font-size="13.5" font-weight="600" fill="currentColor">' + escSvg(cfg.title || "") + '</text>' +
        '<text x="' + xRight + '" y="22" text-anchor="end" font-size="11.5" font-weight="500" fill="currentColor" opacity="0.65">' + escSvg(subText) + '</text>' +
        '<text x="15" y="' + (mt + ph / 2).toFixed(1) + '" transform="rotate(-90 15 ' + (mt + ph / 2).toFixed(1) + ')" text-anchor="middle" font-size="10.5" fill="currentColor" opacity="0.58">log₂ count (bits)</text>' +
        grid.join("") +
        '<g clip-path="url(#' + clipId + ')">' + gapPoly + lines.join("") + dots.join("") + '</g>' +
        '<line x1="' + ml + '" y1="' + mt + '" x2="' + ml + '" y2="' + (mt + ph) + '" stroke="currentColor" stroke-opacity="0.28"/>' +
        '<line x1="' + ml + '" y1="' + (mt + ph) + '" x2="' + xRight + '" y2="' + (mt + ph) + '" stroke="currentColor" stroke-opacity="0.28"/>' +
        xLabels.join("") +
        callouts.join("") +
        '<line class="bounds-crosshair" x1="0" y1="' + mt + '" x2="0" y2="' + (mt + ph) + '" stroke="currentColor" stroke-opacity="0.35" stroke-dasharray="3,3" visibility="hidden"/>' +
        '<circle class="bounds-hl-u" cx="0" cy="0" r="5" fill="none" stroke="#b91c1c" stroke-width="2" visibility="hidden"/>' +
        '<circle class="bounds-hl-l" cx="0" cy="0" r="5" fill="none" stroke="#0f766e" stroke-width="2" visibility="hidden"/>' +
        '<rect class="bounds-brush" x="0" y="' + mt + '" width="0" height="' + ph + '" fill="#0f766e" fill-opacity="0.16" stroke="#0f766e" stroke-width="1" visibility="hidden"/>' +
        '<rect class="bounds-hit" x="' + ml + '" y="' + mt + '" width="' + pw + '" height="' + ph + '" fill="transparent" style="cursor:crosshair"/>' +
        '</svg>';

      var oldSvg = stage.querySelector("svg.bounds-chart");
      if (oldSvg) {
        oldSvg.outerHTML = svgStr;
      } else {
        stage.insertAdjacentHTML("afterbegin", svgStr);
      }

      currentScale = { t0: t0, t1: t1, span: span, xOf: xOf, yOf: yOf, showUCons: showUCons };

      if (rangeLabel) {
        rangeLabel.textContent = isZoomed()
          ? boundsFormatUtcRange(t0, t1)
          : (boundsFormatUtcRange(t0, t1) + " · Drag to zoom");
      }
      if (resetBtn) resetBtn.hidden = !isZoomed();
      presetBtns.forEach(function (btn) {
        var key = btn.getAttribute("data-range");
        btn.classList.toggle("is-active", key === activePreset);
      });

      bindSvgEvents();
    }

    function svgXFromEvent(svg, evt) {
      var rect = svg.getBoundingClientRect();
      if (!(rect.width > 0)) return ml;
      var raw = ((evt.clientX - rect.left) / rect.width) * W;
      return Math.max(ml, Math.min(ml + pw, raw));
    }

    function bindSvgEvents() {
      var svg = stage.querySelector("svg.bounds-chart");
      var hit = svg && svg.querySelector(".bounds-hit");
      var brush = svg && svg.querySelector(".bounds-brush");
      var xhair = svg && svg.querySelector(".bounds-crosshair");
      var hlU = svg && svg.querySelector(".bounds-hl-u");
      var hlL = svg && svg.querySelector(".bounds-hl-l");
      if (!svg || !hit) return;

      function hideHover() {
        if (xhair) xhair.setAttribute("visibility", "hidden");
        if (hlU) hlU.setAttribute("visibility", "hidden");
        if (hlL) hlL.setAttribute("visibility", "hidden");
        if (tooltip) tooltip.hidden = true;
      }

      function showHover(sx, sy) {
        if (!currentScale) return;
        var tCursor = currentScale.t0 + ((sx - ml) / pw) * currentScale.span;
        var best = null, bestDist = Infinity, bestY = Infinity;
        for (var i = 0; i < pts.length; i++) {
          var p = pts[i];
          if (p.t < currentScale.t0 - 1000 || p.t > currentScale.t1 + 1000) continue;
          var d = Math.abs(p.t - tCursor);
          // Several snapshots can share an x coordinate. Follow the
          // nearest marker vertically, preferring the latest on ties.
          var dy = Math.min(Math.abs(currentScale.yOf(p.uEff) - sy),
            Math.abs(currentScale.yOf(p.lZfc) - sy),
            currentScale.showUCons ? Math.abs(currentScale.yOf(p.uCons) - sy) : Infinity);
          if (d < bestDist || (d === bestDist && dy <= bestY)) {
            bestDist = d;
            bestY = dy;
            best = p;
          }
        }
        if (!best) { hideHover(); return; }
        var px = currentScale.xOf(best.t);
        var pyU = currentScale.yOf(best.uEff);
        var pyL = currentScale.yOf(best.lZfc);
        if (xhair) {
          xhair.setAttribute("x1", px.toFixed(1));
          xhair.setAttribute("x2", px.toFixed(1));
          xhair.setAttribute("visibility", "visible");
        }
        if (hlU) {
          hlU.setAttribute("cx", px.toFixed(1));
          hlU.setAttribute("cy", pyU.toFixed(1));
          hlU.setAttribute("visibility", "visible");
        }
        if (hlL) {
          hlL.setAttribute("cx", px.toFixed(1));
          hlL.setAttribute("cy", pyL.toFixed(1));
          hlL.setAttribute("visibility", "visible");
        }
        if (tooltip) {
          var consRow = currentScale.showUCons
            ? '<div class="bt-row"><span><span class="bt-swatch" style="background:#6d28d9"></span>Consistent</span><strong>' + best.uCons.toFixed(2) + 'b</strong></div>'
            : "";
          tooltip.innerHTML =
            '<div class="bt-time">Captured ' + escSvg(boundsFormatUtcFull(best.captured)) + '</div>' +
            '<div class="bt-label">' + escSvg(best.label) + '</div>' +
            '<div class="bt-row"><span><span class="bt-swatch" style="background:#b91c1c"></span>Upper</span><strong>' + best.uEff.toFixed(2) + 'b (' + escSvg(best.uRaw) + ')</strong></div>' +
            consRow +
            '<div class="bt-row"><span><span class="bt-swatch" style="background:#0f766e"></span>Witnessed</span><strong>' + best.lZfc.toFixed(2) + 'b (' + escSvg(best.lRaw) + ')</strong></div>' +
            '<div class="bt-row"><span>Gap</span><strong>' + best.gap.toFixed(2) + ' bits</strong></div>';
          tooltip.hidden = false;
          var stRect = stage.getBoundingClientRect();
          var svgRect = svg.getBoundingClientRect();
          var tipW = tooltip.offsetWidth || 190;
          var relX = (px / W) * svgRect.width + (svgRect.left - stRect.left);
          var leftPos = relX + 14;
          if (leftPos + tipW > stRect.width - 8) leftPos = Math.max(8, relX - tipW - 14);
          tooltip.style.left = leftPos.toFixed(0) + "px";
          tooltip.style.top = "10px";
        }
      }

      hit.addEventListener("pointerdown", function (evt) {
        if (evt.button !== 0) return;
        dragging = true;
        dragStartX = svgXFromEvent(svg, evt);
        dragCurX = dragStartX;
        hideHover();
        if (hit.setPointerCapture) {
          try { hit.setPointerCapture(evt.pointerId); } catch (e) {}
        }
        if (brush) {
          brush.setAttribute("x", dragStartX.toFixed(1));
          brush.setAttribute("width", "0");
          brush.setAttribute("visibility", "visible");
        }
        evt.preventDefault();
      });

      hit.addEventListener("pointermove", function (evt) {
        var sx = svgXFromEvent(svg, evt);
        if (dragging) {
          dragCurX = sx;
          var x0 = Math.min(dragStartX, dragCurX);
          var x1 = Math.max(dragStartX, dragCurX);
          if (brush) {
            brush.setAttribute("x", x0.toFixed(1));
            brush.setAttribute("width", (x1 - x0).toFixed(1));
          }
          if (rangeLabel && currentScale) {
            var ta = currentScale.t0 + ((x0 - ml) / pw) * currentScale.span;
            var tb = currentScale.t0 + ((x1 - ml) / pw) * currentScale.span;
            rangeLabel.textContent = boundsFormatUtcRange(ta, tb);
          }
        } else {
          var rect = svg.getBoundingClientRect();
          showHover(sx, (evt.clientY - rect.top) * H / rect.height);
        }
      });

      function finishDrag() {
        if (!dragging) return;
        dragging = false;
        if (brush) brush.setAttribute("visibility", "hidden");
        var x0 = Math.min(dragStartX, dragCurX);
        var x1 = Math.max(dragStartX, dragCurX);
        if (x1 - x0 >= 10 && currentScale) {
          var ta = currentScale.t0 + ((x0 - ml) / pw) * currentScale.span;
          var tb = currentScale.t0 + ((x1 - ml) / pw) * currentScale.span;
          setView(ta, tb, null);
        } else if (rangeLabel && currentScale) {
          rangeLabel.textContent = isZoomed()
            ? boundsFormatUtcRange(currentScale.t0, currentScale.t1)
            : (boundsFormatUtcRange(currentScale.t0, currentScale.t1) + " · Drag to zoom");
        }
      }

      hit.addEventListener("pointerup", finishDrag);
      hit.addEventListener("pointercancel", finishDrag);
      hit.addEventListener("pointerleave", function () {
        if (!dragging) hideHover();
      });
      hit.addEventListener("dblclick", function () {
        setView(fullMin, fullMax, "all");
      });
    }

    render();
  }

  // ----- unified glossary with faceted search

  var GLOSSARY_KIND_ORDER = {
    concept: 0,
    property: 1,
    construction: 2,
    cardinal: 3,
    axiom: 4,
    family: 5,
    space: 6
  };

  function glossaryEntryMatchesQuery(entry, q) {
    if (!q) return true;
    var hay = entry.n + " | " + (entry.a ? entry.a.join(" | ") : "") + " | " + (entry.s || "") + " | " + (entry.kl || "") + " | " + (entry.sub || "");
    return matches(hay, q);
  }

  function glossaryQueryRank(entry, q) {
    var fq = fold(q);
    var fn = fold(entry.n);
    if (fn === fq) return 0;
    if (fn.indexOf(fq) === 0) return 1;
    if (entry.a && entry.a.some(function (a) { return fold(a) === fq; })) return 2;
    if (entry.a && entry.a.some(function (a) { return fold(a).indexOf(fq) === 0; })) return 3;
    if (fn.indexOf(fq) >= 0) return 4;
    if (entry.a && entry.a.some(function (a) { return fold(a).indexOf(fq) >= 0; })) return 5;
    if (matches(entry.n + " | " + (entry.a ? entry.a.join(" | ") : ""), q)) return 6;
    return 7;
  }

  function glossaryMatchesFacet(entry, opts, ignore) {
    var q = (opts.q || "").trim();
    if (q && !glossaryEntryMatchesQuery(entry, q)) return false;
    if (ignore !== "kind" && opts.kinds && opts.kinds.length) {
      if (opts.kinds.indexOf(entry.k) < 0) return false;
    }
    if (ignore !== "topic" && opts.topics && opts.topics.length) {
      var ts = entry.t || [];
      if (!opts.topics.some(function (t) { return ts.indexOf(t) >= 0; })) return false;
    }
    if (ignore !== "letter" && opts.letter) {
      if (entry.l !== opts.letter) return false;
    }
    return true;
  }

  function filterGlossaryEntries(entries, opts) {
    opts = opts || {};
    var q = (opts.q || "").trim();
    var sort = opts.sort || "alpha";
    var hits = entries.filter(function (e) { return glossaryMatchesFacet(e, opts, null); });
    if (q) {
      return hits.map(function (e, idx) {
        return { e: e, r: glossaryQueryRank(e, q), idx: idx };
      }).sort(function (a, b) {
        if (a.r !== b.r) return a.r - b.r;
        if (sort === "kind") {
          var ka = GLOSSARY_KIND_ORDER[a.e.k] !== undefined ? GLOSSARY_KIND_ORDER[a.e.k] : 99;
          var kb = GLOSSARY_KIND_ORDER[b.e.k] !== undefined ? GLOSSARY_KIND_ORDER[b.e.k] : 99;
          if (ka !== kb) return ka - kb;
        }
        return a.idx - b.idx;
      }).map(function (x) { return x.e; });
    }
    if (sort === "kind") {
      return hits.map(function (e, idx) { return { e: e, idx: idx }; }).sort(function (a, b) {
        var ka = GLOSSARY_KIND_ORDER[a.e.k] !== undefined ? GLOSSARY_KIND_ORDER[a.e.k] : 99;
        var kb = GLOSSARY_KIND_ORDER[b.e.k] !== undefined ? GLOSSARY_KIND_ORDER[b.e.k] : 99;
        if (ka !== kb) return ka - kb;
        return a.idx - b.idx;
      }).map(function (x) { return x.e; });
    }
    return hits;
  }

  function glossaryFacetCounts(entries, opts) {
    opts = opts || {};
    var kinds = {};
    var topics = {};
    var letters = {};
    for (var i = 0; i < entries.length; i++) {
      var e = entries[i];
      if (glossaryMatchesFacet(e, opts, "kind")) {
        kinds[e.k] = (kinds[e.k] || 0) + 1;
      }
      if (glossaryMatchesFacet(e, opts, "topic")) {
        var ts = e.t || [];
        for (var j = 0; j < ts.length; j++) {
          topics[ts[j]] = (topics[ts[j]] || 0) + 1;
        }
      }
      if (glossaryMatchesFacet(e, opts, "letter")) {
        letters[e.l] = (letters[e.l] || 0) + 1;
      }
    }
    return { kinds: kinds, topics: topics, letters: letters };
  }

  function initGlossaryBrowser(sec) {
    var root = sec.getAttribute("data-root") || "";
    var form = document.getElementById("glossary-controls");
    var qEl = document.getElementById("glossary-q");
    var sortEl = document.getElementById("glossary-sort");
    var resetBtn = document.getElementById("glossary-reset");
    var countEl = document.getElementById("glossary-count");
    var countBottomEl = document.getElementById("glossary-count-bottom");
    var pagerTop = document.getElementById("glossary-pager-top");
    var pagerBottom = document.getElementById("glossary-pager-bottom");
    var toolbarBottom = document.getElementById("glossary-toolbar-bottom");
    var resultsEl = document.getElementById("glossary-results");
    var kindButtons = Array.prototype.slice.call(sec.querySelectorAll('[data-facet="kind"]'));
    var topicButtons = Array.prototype.slice.call(sec.querySelectorAll('[data-facet="topic"]'));
    var letterButtons = Array.prototype.slice.call(sec.querySelectorAll('[data-letter]'));
    var pageSize = 60;

    var state = { q: "", kinds: [], topics: [], letter: "", sort: "alpha" };
    var page = 0;
    var data = null;
    var topicLabels = {};
    var kindLabels = {};

    function esc(t) {
      return String(t).replace(/[&<>"]/g, function (c) {
        return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c];
      });
    }

    function parseLocation() {
      var next = { q: "", kinds: [], topics: [], letter: "", sort: "alpha" };
      var hash = (window.location.hash || "").replace(/^#/, "");
      var validKinds = {};
      var validTopics = {};
      kindButtons.forEach(function (b) { validKinds[b.getAttribute("data-value")] = true; });
      topicButtons.forEach(function (b) { validTopics[b.getAttribute("data-value")] = true; });
      if (hash.indexOf("topic-") === 0) {
        var slug = hash.slice(6);
        if (validTopics[slug]) next.topics = [slug];
      } else if (hash.indexOf("kind-") === 0) {
        var k = hash.slice(5);
        if (validKinds[k]) next.kinds = [k];
      } else if (hash && hash.indexOf("=") >= 0) {
        var hp = new URLSearchParams(hash);
        if (hp.get("q")) next.q = hp.get("q");
        if (hp.get("kind")) next.kinds = hp.get("kind").split(",").filter(function (x) { return validKinds[x]; });
        if (hp.get("topic")) next.topics = hp.get("topic").split(",").filter(function (x) { return validTopics[x]; });
        if (hp.get("letter")) next.letter = hp.get("letter");
        if (hp.get("sort") === "kind") next.sort = "kind";
      } else if (typeof URLSearchParams !== "undefined" && window.location.search) {
        var sp = new URLSearchParams(window.location.search);
        if (sp.get("q")) next.q = sp.get("q");
        if (sp.get("kind")) next.kinds = sp.get("kind").split(",").filter(function (x) { return validKinds[x]; });
        if (sp.get("topic")) next.topics = sp.get("topic").split(",").filter(function (x) { return validTopics[x]; });
        if (sp.get("letter")) next.letter = sp.get("letter");
        if (sp.get("sort") === "kind") next.sort = "kind";
      }
      state = next;
      if (qEl) qEl.value = state.q;
      if (sortEl) sortEl.value = state.sort;
    }

    function syncHash() {
      if (!window.history || !window.history.replaceState) return;
      var parts = [];
      if (state.q.trim()) parts.push("q=" + encodeURIComponent(state.q.trim()));
      if (state.kinds.length) parts.push("kind=" + encodeURIComponent(state.kinds.join(",")));
      if (state.topics.length) parts.push("topic=" + encodeURIComponent(state.topics.join(",")));
      if (state.letter) parts.push("letter=" + encodeURIComponent(state.letter));
      if (state.sort && state.sort !== "alpha") parts.push("sort=" + encodeURIComponent(state.sort));
      var target = window.location.pathname + (parts.length ? "#" + parts.join("&") : "");
      try { window.history.replaceState(null, "", target); } catch (e) {}
    }

    function hasActiveFilters() {
      return Boolean(state.q.trim() || state.kinds.length || state.topics.length || state.letter || state.sort !== "alpha");
    }

    function updateFacetUI(counts) {
      kindButtons.forEach(function (btn) {
        var v = btn.getAttribute("data-value");
        var active = state.kinds.indexOf(v) >= 0;
        var n = counts.kinds[v] || 0;
        btn.setAttribute("aria-pressed", active ? "true" : "false");
        btn.classList.toggle("is-active", active);
        btn.classList.toggle("is-empty", !active && n === 0);
        var span = btn.querySelector(".glossary-chip-count");
        if (span) span.textContent = n.toLocaleString();
      });
      topicButtons.forEach(function (btn) {
        var v = btn.getAttribute("data-value");
        var active = state.topics.indexOf(v) >= 0;
        var n = counts.topics[v] || 0;
        btn.setAttribute("aria-pressed", active ? "true" : "false");
        btn.classList.toggle("is-active", active);
        btn.classList.toggle("is-empty", !active && n === 0);
        var span = btn.querySelector(".glossary-chip-count");
        if (span) span.textContent = n.toLocaleString();
      });
      letterButtons.forEach(function (btn) {
        var v = btn.getAttribute("data-letter");
        var active = state.letter === v;
        btn.setAttribute("aria-pressed", active ? "true" : "false");
        btn.classList.toggle("is-active", active);
        if (v) {
          var n = counts.letters[v] || 0;
          btn.disabled = !active && n === 0;
        }
      });
      if (resetBtn) resetBtn.hidden = !hasActiveFilters();
    }

    function renderEntry(x) {
      var nameHtml = x.nh || esc(x.n);
      var badges = '<span class="glossary-kind-badge glossary-kind-' + esc(x.k) + '">' + esc(x.kl) + "</span>";
      if (x.sub && x.k === "space") {
        badges += ' <span class="item-note">(' + esc(x.sub) + ")</span>";
      } else if (x.sub && (x.k === "cardinal" || x.k === "axiom")) {
        badges += ' <span class="glossary-symbol">' + esc(x.sub) + "</span>";
      }
      var aliasHtml = "";
      if (x.a && x.a.length) {
        aliasHtml = ' <span class="glossary-aliases">also ' + esc(x.a.slice(0, 4).join("; ")) + "</span>";
      }
      var topicHtml = "";
      if (x.t && x.t.length) {
        topicHtml = '<div class="glossary-entry-topics">' + x.t.map(function (slug) {
          return '<button type="button" class="glossary-topic-tag" data-pick-topic="' + esc(slug) + '">' + esc(topicLabels[slug] || slug) + "</button>";
        }).join("") + "</div>";
      }
      var summaryHtml = x.s ? "<dd>" + (x.sh || esc(x.s)) + topicHtml + "</dd>" : (topicHtml ? "<dd>" + topicHtml + "</dd>" : "");
      return '<div class="glossary-entry"><dt><a href="' + esc(root + x.h) + '">' + nameHtml + "</a> " + badges + aliasHtml + "</dt>" + summaryHtml + "</div>";
    }

    var currentHits = [];

    function goToPage(targetZero, scrollUp) {
      page = targetZero;
      renderPage();
      if (scrollUp) scrollIntoViewIfAbove(document.getElementById("glossary-toolbar-top"));
    }

    function renderPage() {
      var total = currentHits.length;
      var pages = Math.max(1, Math.ceil(total / pageSize));
      if (page >= pages) page = pages - 1;
      if (page < 0) page = 0;
      var start = page * pageSize;
      var slice = currentHits.slice(start, start + pageSize);
      if (!total) {
        countEl.textContent = "No matching entries.";
        resultsEl.innerHTML = '<p class="glossary-empty">No glossary entries match the current filters.</p>';
      } else {
        var pageSuffix = pages > 1 ? " (page " + (page + 1) + " of " + pages + ")" : "";
        countEl.textContent = "Showing " + (start + 1) + "–" + (start + slice.length) + " of " + total.toLocaleString() + " entr" + (total === 1 ? "y" : "ies") + pageSuffix + ".";
        var html = "";
        if (state.sort === "kind" && !state.q.trim()) {
          var lastKind = null;
          for (var i = 0; i < slice.length; i++) {
            var item = slice[i];
            if (item.k !== lastKind) {
              if (lastKind !== null) html += "</dl>";
              html += '<h2 class="glossary-group-heading">' + esc(kindLabels[item.k] || item.kl) + '</h2><dl class="glossary-list">';
              lastKind = item.k;
            }
            html += renderEntry(item);
          }
          if (lastKind !== null) html += "</dl>";
        } else {
          html = '<dl class="glossary-list">' + slice.map(renderEntry).join("") + "</dl>";
        }
        resultsEl.innerHTML = html;
        if (resultsEl.querySelector(".math")) typeset(resultsEl);
      }
      renderPaginationBar(pagerTop, page, pages, function (p) { goToPage(p, false); });
      if (toolbarBottom) {
        toolbarBottom.hidden = pages <= 1;
        if (countBottomEl) countBottomEl.textContent = "Page " + (page + 1) + " of " + pages;
        renderPaginationBar(pagerBottom, page, pages, function (p) { goToPage(p, true); });
      }
    }

    function apply(resetPage) {
      if (!data) return;
      if (resetPage !== false) page = 0;
      var entries = data.entries || [];
      var counts = glossaryFacetCounts(entries, state);
      updateFacetUI(counts);
      currentHits = filterGlossaryEntries(entries, state);
      renderPage();
    }

    function toggleIn(arr, val) {
      var idx = arr.indexOf(val);
      if (idx >= 0) arr.splice(idx, 1);
      else arr.push(val);
    }

    if (form) form.addEventListener("submit", function (e) { e.preventDefault(); });
    if (qEl) qEl.addEventListener("input", function () { state.q = qEl.value; syncHash(); apply(true); });
    if (sortEl) sortEl.addEventListener("change", function () { state.sort = sortEl.value; syncHash(); apply(true); });
    kindButtons.forEach(function (btn) {
      btn.addEventListener("click", function () {
        toggleIn(state.kinds, btn.getAttribute("data-value"));
        syncHash();
        apply(true);
      });
    });
    topicButtons.forEach(function (btn) {
      btn.addEventListener("click", function () {
        toggleIn(state.topics, btn.getAttribute("data-value"));
        syncHash();
        apply(true);
      });
    });
    letterButtons.forEach(function (btn) {
      btn.addEventListener("click", function () {
        state.letter = btn.getAttribute("data-letter") || "";
        syncHash();
        apply(true);
      });
    });
    if (resetBtn) {
      resetBtn.addEventListener("click", function () {
        state = { q: "", kinds: [], topics: [], letter: "", sort: "alpha" };
        if (qEl) qEl.value = "";
        if (sortEl) sortEl.value = "alpha";
        syncHash();
        apply(true);
      });
    }
    resultsEl.addEventListener("click", function (e) {
      var btn = e.target.closest("[data-pick-topic]");
      if (!btn) return;
      var slug = btn.getAttribute("data-pick-topic");
      if (slug) {
        state.topics = [slug];
        syncHash();
        apply(true);
      }
    });
    window.addEventListener("hashchange", function () {
      parseLocation();
      apply(true);
    });

    function start() {
      data = window.TBX_GLOSSARY;
      if (!data) {
        countEl.textContent = "Glossary index could not be loaded.";
        return;
      }
      (data.topics || []).forEach(function (pair) { topicLabels[pair[0]] = pair[1]; });
      (data.kinds || []).forEach(function (pair) { kindLabels[pair[0]] = pair[1]; });
      parseLocation();
      apply(true);
    }

    if (window.TBX_GLOSSARY) start();
    else window.addEventListener("load", start);
  }


  function init() {
    Array.prototype.forEach.call(document.querySelectorAll("#finite-test"), initFiniteTest);
    Array.prototype.forEach.call(document.querySelectorAll(".cardinal-controls"), initCardinals);
    Array.prototype.forEach.call(document.querySelectorAll(".profile-controls"), initProfiles);
    var diagrams = document.querySelector(".diagram-browser");
    if (diagrams) initDiagramBrowser(diagrams);
    initContents();
    var finder = document.getElementById("finder");
    if (finder && finder.dataset.managedBy !== "query-ui") {
      if (window.TBX_GRID) initFinder(finder);
      else window.addEventListener("load", function () {
        if (window.TBX_GRID) initFinder(finder);
        else finder.textContent = "The catalogue data could not be loaded.";
      });
    }
    initMenu();
    initTargets();
    initCopyButtons();
    Array.prototype.forEach.call(document.querySelectorAll(".list-filter"), initListFilter);
    Array.prototype.forEach.call(document.querySelectorAll(".quick-find"), initQuickFind);
    Array.prototype.forEach.call(document.querySelectorAll(".grid-panel"), initDynamicGrid);
    Array.prototype.forEach.call(document.querySelectorAll(".op-browser"), initProblemBrowser);
    Array.prototype.forEach.call(document.querySelectorAll(".op-resolved-browser"), initResolvedBrowser);
    Array.prototype.forEach.call(document.querySelectorAll("[data-bounds-chart]"), initBoundsChart);
    Array.prototype.forEach.call(document.querySelectorAll(".glossary-browser"), initGlossaryBrowser);
    Array.prototype.forEach.call(document.querySelectorAll(".study"), function (block) {
      initDecide(block, initFilter(block));
    });
  }

  if (typeof module !== "undefined" && module.exports) {
    module.exports = {
      finiteRealisation: finiteRealisation,
      cardinalMatches: cardinalMatches,
      profileMatches: profileMatches,
      decideCombination: decideCombination,
      decisionHtml: decisionHtml,
      findExamples: findExamples,
      gridRowMatches: gridRowMatches,
      reorderGridItems: reorderGridItems,
      computeDeterminedByPins: computeDeterminedByPins,
      suggestGridProperties: suggestGridProperties,
      computeGridView: computeGridView,
      filterOpenProblems: filterOpenProblems,
      filterResolvedLog: filterResolvedLog,
      filterGlossaryEntries: filterGlossaryEntries,
      glossaryFacetCounts: glossaryFacetCounts,
      paginationItems: paginationItems,
      pickWeightedProblem: pickWeightedProblem,
      boundsNiceTicks: boundsNiceTicks,
      boundsUtcTicks: boundsUtcTicks,
      boundsFormatUtcRange: boundsFormatUtcRange
    };
  }
  if (typeof document === "undefined") return;
  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
  else init();
})();
