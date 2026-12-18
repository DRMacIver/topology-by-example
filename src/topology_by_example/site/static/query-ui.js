/* Unified live Find & Query UI driver for /find.html.
 *
 * Single source of truth: `#query-input` holds the current query.
 * - Clicking Has / Lacks in the Property builder edits the query in place
 *   (appending, flipping, or removing predicates on the target variable without
 *   wiping cardinals, relations, quantifiers, or `assuming` clauses).
 * - Typing in `#query-input` syncs chips back to the builder and incrementally
 *   updates results without a "Run query" button:
 *     * Simple single-space binary-property conjunctions resolve in 0 ms via
 *       `TBX_FIND_EXAMPLES` (showing all matching spaces + evidence links),
 *       automatically falling back to WASM when no direct grid match is found.
 *     * Rich queries (cardinals, relations, constructions, quantifiers, axioms)
 *       run automatically in the WASM worker with smart debouncing.
 * Licence: Apache-2.0.
 */
(function () {
  "use strict";

  const root = document.getElementById("query-app");
  if (!root) return;

  const wasmUrl = new URL(root.dataset.wasm, window.location.href).href;
  const kbUrl = new URL(root.dataset.kb, window.location.href).href;
  const workerUrl = new URL(root.dataset.worker, window.location.href).href;
  const siteRoot = root.dataset.root || "";

  const form = document.getElementById("query-form");
  const input = document.getElementById("query-input");
  const depthInput = document.getElementById("query-depth");
  const sweepInput = document.getElementById("query-sweep");
  const clearBtn = document.getElementById("query-clear");
  const liveStatus = document.getElementById("query-live-status");

  const finderBox = document.getElementById("finder");
  const searchInput = document.getElementById("find-property");
  const jumpBtn = document.getElementById("find-jump");
  const varBar = document.getElementById("builder-var-bar");
  const optionsList = document.getElementById("find-options");
  const selectedBox = document.getElementById("find-selected");

  const findPanel = document.getElementById("find-panel");
  const findStatus = document.getElementById("find-status");
  const findResults = document.getElementById("find-results");
  const queryPanel = document.getElementById("query-panel");
  const queryStatus = document.getElementById("query-status");
  const queryOutput = document.getElementById("query-output");

  const TYPING_DEBOUNCE_MS = 240;
  const ERROR_GRACE_MS = 650;

  let worker = null;
  let workerReady = false;
  let reqId = 0;
  let debounceTimer = null;
  let errorDelayTimer = null;
  let lastTypedAt = 0;
  let pendingQuery = null;
  let activeVar = "x";

  let meta = {
    spaces: Object.create(null),
    theorems: Object.create(null),
    axioms: Object.create(null),
    properties: Object.create(null),
    operators: Object.create(null),
    families: Object.create(null),
  };

  let gridData = null;
  let gridProps = [];
  let gridPropIdxById = Object.create(null);
  let propAliasToId = Object.create(null);

  function normKey(s) {
    return String(s || "")
      .trim()
      .toLowerCase()
      .replace(/[_\s]+/g, "-")
      .replace(/[^a-z0-9-]/g, "");
  }

  function registerGridData() {
    if (!window.TBX_GRID) return;
    gridData = window.TBX_GRID;
    gridProps = gridData.props || [];
    gridPropIdxById = Object.create(null);
    gridProps.forEach(function (p, i) {
      gridPropIdxById[p.i] = i;
      propAliasToId[normKey(p.i)] = p.i;
      propAliasToId[normKey(p.n)] = p.i;
      if (!meta.properties[p.i]) {
        meta.properties[p.i] = { name: p.n, aliases: [], href: p.u };
      }
    });
    (gridData.spaces || []).forEach(function (sp) {
      if (!sp || !sp.u) return;
      const m = sp.u.match(/spaces\/([^/.]+)\.html$/) || sp.u.match(/#m-([^#]+)$/);
      if (m && !meta.spaces[m[1]]) {
        meta.spaces[m[1]] = { name: sp.n || m[1], href: sp.u, family: null };
      }
    });
  }

  function mergeWorkerMeta(workerMeta) {
    if (!workerMeta) return;
    meta = workerMeta;
    Object.keys(meta.properties || {}).forEach(function (id) {
      const p = meta.properties[id];
      propAliasToId[normKey(id)] = id;
      if (p.name) propAliasToId[normKey(p.name)] = id;
      (p.aliases || []).forEach(function (al) {
        propAliasToId[normKey(al)] = id;
      });
    });
    // Preserve TBX_GRID aliases and canonical IDs.
    gridProps.forEach(function (p) {
      propAliasToId[normKey(p.i)] = p.i;
      propAliasToId[normKey(p.n)] = p.i;
    });
  }

  function resolvePropId(raw) {
    if (!raw) return null;
    if (meta.properties[raw]) return raw;
    if (gridPropIdxById[raw] !== undefined) return raw;
    return propAliasToId[normKey(raw)] || null;
  }

  function propDisplayName(id) {
    if (gridPropIdxById[id] !== undefined) return gridProps[gridPropIdxById[id]].n;
    if (meta.properties[id]) return meta.properties[id].name;
    return id;
  }

  function el(tag, cls, text) {
    const node = document.createElement(tag);
    if (cls) node.className = cls;
    if (text !== undefined) node.textContent = text;
    return node;
  }

  function fold(s) {
    return String(s || "")
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, "")
      .toLowerCase();
  }

  function matchesSearch(haystack, needle) {
    if (!needle) return true;
    const h = fold(haystack);
    return fold(needle)
      .split(/\s+/)
      .filter(Boolean)
      .every(function (w) { return h.indexOf(w) >= 0; });
  }

  function setLiveStatus(text) {
    if (liveStatus) liveStatus.textContent = text || "";
  }

  // ---------- Query structural analyzer & in-place editor ----------

  const SORT_WORDS = new Set(["space", "card", "cardinal", "ord", "ordinal", "nat", "int", "family"]);

  function skipWsAndComments(s, i) {
    while (i < s.length) {
      if (/\s/.test(s[i])) {
        i++;
      } else if (s[i] === "#") {
        while (i < s.length && s[i] !== "\n") i++;
      } else {
        break;
      }
    }
    return i;
  }

  function readIdent(s, i) {
    const start = i;
    while (i < s.length && /[A-Za-z0-9_'-]/.test(s[i])) i++;
    return { text: s.slice(start, i), start, end: i };
  }

  function findMatchingParen(s, openIdx) {
    let depth = 0;
    for (let i = openIdx; i < s.length; i++) {
      if (s[i] === "#") {
        while (i < s.length && s[i] !== "\n") i++;
        continue;
      }
      if (s[i] === "(") depth++;
      else if (s[i] === ")") {
        depth--;
        if (depth === 0) return i;
      }
    }
    return -1;
  }

  function findTopLevelArrow(s, start, end) {
    let depth = 0;
    for (let i = start; i < end; i++) {
      const ch = s[i];
      if (ch === "(") depth++;
      else if (ch === ")") depth = Math.max(0, depth - 1);
      else if (depth === 0) {
        if (ch === "-" && s[i + 1] === ">" && s[i - 1] !== "<") return i;
        if (ch === "→") return i;
      }
    }
    return -1;
  }

  function splitTopLevelConjuncts(s, start, end) {
    // Trim surrounding whitespace inside [start, end)
    while (start < end && /\s/.test(s[start])) start++;
    while (end > start && /\s/.test(s[end - 1])) end--;
    if (start >= end) return [];

    // Check if there's a top-level `|` / `or` / `<->` — if so, don't split inside a disjunction.
    let depth = 0;
    for (let i = start; i < end; i++) {
      const ch = s[i];
      if (ch === "(") depth++;
      else if (ch === ")") depth = Math.max(0, depth - 1);
      else if (depth === 0) {
        if (ch === "|" || ch === "∨") {
          // Guard against cardinality bars `|x|`: only treat `|` as `or` if surrounded by spaces or not matching `|expr|`.
          if (/\s/.test(s[i - 1] || "") && /\s/.test(s[i + 1] || "")) {
            return [{ start, end, sepStart: -1, sepEnd: -1, raw: s.slice(start, end) }];
          }
        }
        if ((ch === "<" && s.slice(i, i + 3) === "<->") || ch === "↔") {
          return [{ start, end, sepStart: -1, sepEnd: -1, raw: s.slice(start, end) }];
        }
        if (
          (ch === "o" || ch === "O") &&
          (s[i + 1] === "r" || s[i + 1] === "R") &&
          !/[A-Za-z0-9_-]/.test(s[i - 1] || "") &&
          !/[A-Za-z0-9_-]/.test(s[i + 2] || "")
        ) {
          return [{ start, end, sepStart: -1, sepEnd: -1, raw: s.slice(start, end) }];
        }
      }
    }

    const parts = [];
    let segStart = start;
    let prevSepStart = -1;
    let prevSepEnd = -1;
    depth = 0;

    function pushPart(pStart, pEnd, sStart, sEnd) {
      let a = pStart;
      let b = pEnd;
      while (a < b && /\s/.test(s[a])) a++;
      while (b > a && /\s/.test(s[b - 1])) b--;
      if (a < b) {
        parts.push({ start: a, end: b, sepStart: sStart, sepEnd: sEnd, raw: s.slice(a, b) });
      }
    }

    for (let i = start; i < end; i++) {
      const ch = s[i];
      if (ch === "(") {
        depth++;
      } else if (ch === ")") {
        depth = Math.max(0, depth - 1);
      } else if (depth === 0) {
        if (ch === "&" || ch === "∧") {
          pushPart(segStart, i, prevSepStart, prevSepEnd);
          prevSepStart = i;
          prevSepEnd = i + 1;
          segStart = i + 1;
        } else if (
          (ch === "a" || ch === "A") &&
          s.slice(i, i + 3).toLowerCase() === "and" &&
          !/[A-Za-z0-9_-]/.test(s[i - 1] || "") &&
          !/[A-Za-z0-9_-]/.test(s[i + 3] || "")
        ) {
          pushPart(segStart, i, prevSepStart, prevSepEnd);
          prevSepStart = i;
          prevSepEnd = i + 3;
          segStart = i + 3;
          i += 2;
        }
      }
    }
    pushPart(segStart, end, prevSepStart, prevSepEnd);
    return parts;
  }

  function parsePropConjunct(raw, knownVars) {
    let t = raw.trim();
    let positive = true;
    while (true) {
      if (t.startsWith("~") || t.startsWith("¬") || t.startsWith("!")) {
        positive = !positive;
        t = t.slice(1).trim();
      } else if (/^not\b/i.test(t)) {
        positive = !positive;
        t = t.slice(3).trim();
      } else {
        break;
      }
    }
    // Call form: `prop(v)`
    const mCall = t.match(/^([A-Za-z0-9_-]+)\s*\(\s*([A-Za-z][A-Za-z0-9_']*)\s*\)$/);
    if (mCall) {
      const propId = resolvePropId(mCall[1]);
      const v = mCall[2];
      if (propId && (!knownVars.length || knownVars.includes(v))) {
        return { propId, positive, varName: v };
      }
    }
    // Infix form: `v is [not] prop`
    const mInfix = t.match(/^([A-Za-z][A-Za-z0-9_']*)\s+is\s+(not\s+)?([A-Za-z0-9_-]+)$/i);
    if (mInfix) {
      const v = mInfix[1];
      const neg = !!mInfix[2];
      const propId = resolvePropId(mInfix[3]);
      if (propId && (!knownVars.length || knownVars.includes(v))) {
        return { propId, positive: neg ? !positive : positive, varName: v };
      }
    }
    return null;
  }

  function analyzeQuery(text) {
    const info = {
      text,
      isEmpty: !text.trim(),
      hasAssuming: false,
      quant: null,
      spaceVars: [],
      clauseStart: -1,
      clauseEnd: -1,
      conjuncts: [],
      isPureGridExists: false,
    };
    if (info.isEmpty) return info;

    let i = skipWsAndComments(text, 0);
    // Optional `assuming ... :`
    const first = readIdent(text, i);
    if (first.text.toLowerCase() === "assuming") {
      info.hasAssuming = true;
      i = skipWsAndComments(text, first.end);
      if (text[i] === "(") {
        const close = findMatchingParen(text, i);
        if (close < 0) return info;
        i = skipWsAndComments(text, close + 1);
        if (text[i] === ":") i = skipWsAndComments(text, i + 1);
      } else {
        let depth = 0;
        while (i < text.length) {
          if (text[i] === "(") depth++;
          else if (text[i] === ")") depth = Math.max(0, depth - 1);
          else if (depth === 0 && text[i] === ":") {
            i = skipWsAndComments(text, i + 1);
            break;
          }
          i++;
        }
      }
    }

    // Check for outer quantifier: `exists`/`forall`/`∃`/`∀`
    let quant = null;
    if (text[i] === "∃") {
      quant = "exists";
      i = skipWsAndComments(text, i + 1);
    } else if (text[i] === "∀") {
      quant = "forall";
      i = skipWsAndComments(text, i + 1);
    } else {
      const qTok = readIdent(text, i);
      const ql = qTok.text.toLowerCase();
      if (ql === "exists" || ql === "forall") {
        quant = ql;
        i = skipWsAndComments(text, qTok.end);
      }
    }
    if (!quant) return info;
    info.quant = quant;

    let bodyStart = -1;
    let bodyEnd = -1;

    if (text[i] === "(") {
      const close = findMatchingParen(text, i);
      if (close < 0) return info;
      bodyEnd = close;
      let cur = skipWsAndComments(text, i + 1);
      // Parse comma-separated binders until body starts
      while (cur < close) {
        const id1 = readIdent(text, cur);
        if (!id1.text) break;
        const after1 = skipWsAndComments(text, id1.end);
        // `sort name ,`
        if (SORT_WORDS.has(id1.text.toLowerCase())) {
          const id2 = readIdent(text, after1);
          const after2 = skipWsAndComments(text, id2.end);
          if (id2.text && text[after2] === ",") {
            if (id1.text.toLowerCase() === "space") info.spaceVars.push(id2.text);
            cur = skipWsAndComments(text, after2 + 1);
            continue;
          }
          break;
        }
        // `name : sort ,`
        if (text[after1] === ":") {
          const sTok = readIdent(text, skipWsAndComments(text, after1 + 1));
          const afterS = skipWsAndComments(text, sTok.end);
          if (SORT_WORDS.has(sTok.text.toLowerCase()) && text[afterS] === ",") {
            if (sTok.text.toLowerCase() === "space") info.spaceVars.push(id1.text);
            cur = skipWsAndComments(text, afterS + 1);
            continue;
          }
          break;
        }
        // `name ,` (only if not a keyword)
        if (
          text[after1] === "," &&
          !["true", "false", "not", "exists", "forall"].includes(id1.text.toLowerCase())
        ) {
          info.spaceVars.push(id1.text);
          cur = skipWsAndComments(text, after1 + 1);
          continue;
        }
        break;
      }
      bodyStart = cur;
    } else {
      // Colon form: `exists x, y: body`
      let cur = i;
      while (cur < text.length) {
        const id1 = readIdent(text, cur);
        if (!id1.text) break;
        let after = skipWsAndComments(text, id1.end);
        let sort = "space";
        let name = id1.text;
        if (SORT_WORDS.has(id1.text.toLowerCase())) {
          sort = id1.text.toLowerCase();
          const id2 = readIdent(text, after);
          if (!id2.text) break;
          name = id2.text;
          after = skipWsAndComments(text, id2.end);
        } else if (text[after] === ":") {
          const sTok = readIdent(text, skipWsAndComments(text, after + 1));
          if (SORT_WORDS.has(sTok.text.toLowerCase())) {
            sort = sTok.text.toLowerCase();
            after = skipWsAndComments(text, sTok.end);
          }
        }
        if (sort === "space") info.spaceVars.push(name);
        if (text[after] === ",") {
          cur = skipWsAndComments(text, after + 1);
          continue;
        }
        if (text[after] === ":") {
          bodyStart = skipWsAndComments(text, after + 1);
          bodyEnd = text.length;
        }
        break;
      }
    }

    if (bodyStart < 0 || bodyEnd < bodyStart) return info;

    // Trim body whitespace
    while (bodyStart < bodyEnd && /\s/.test(text[bodyStart])) bodyStart++;
    while (bodyEnd > bodyStart && /\s/.test(text[bodyEnd - 1])) bodyEnd--;

    // For `forall(x, LHS -> RHS)`, target LHS for builder edits!
    let clauseStart = bodyStart;
    let clauseEnd = bodyEnd;
    if (quant === "forall") {
      const arrowIdx = findTopLevelArrow(text, bodyStart, bodyEnd);
      if (arrowIdx >= 0) {
        clauseEnd = arrowIdx;
        while (clauseEnd > clauseStart && /\s/.test(text[clauseEnd - 1])) clauseEnd--;
      }
    }
    info.clauseStart = clauseStart;
    info.clauseEnd = clauseEnd;

    const rawParts = splitTopLevelConjuncts(text, clauseStart, clauseEnd);
    info.conjuncts = rawParts.map(function (p) {
      const parsed = parsePropConjunct(p.raw, info.spaceVars);
      return {
        start: p.start,
        end: p.end,
        sepStart: p.sepStart,
        sepEnd: p.sepEnd,
        raw: p.raw,
        propId: parsed ? parsed.propId : null,
        positive: parsed ? parsed.positive : null,
        varName: parsed ? parsed.varName : null,
      };
    });

    if (
      !info.hasAssuming &&
      info.quant === "exists" &&
      info.spaceVars.length === 1 &&
      info.conjuncts.length > 0 &&
      info.conjuncts.every(function (c) {
        return c.propId && gridPropIdxById[c.propId] !== undefined && c.varName === info.spaceVars[0];
      })
    ) {
      // Ensure no duplicate contradicting pins on same property (let WASM refute contradictions cleanly or TBX_FIND_EXAMPLES handle it)
      const seen = new Map();
      let clean = true;
      for (const c of info.conjuncts) {
        if (seen.has(c.propId) && seen.get(c.propId) !== c.positive) {
          clean = false;
          break;
        }
        seen.set(c.propId, c.positive);
      }
      info.isPureGridExists = clean;
    }

    return info;
  }

  function applyPropertyEdit(text, targetVar, propId, value) {
    const info = analyzeQuery(text);
    const v = targetVar || (info.spaceVars[0] || "x");
    const atomText = (value ? "" : "~") + propId + "(" + v + ")";

    if (info.isEmpty) {
      return value === null ? "" : "exists(x, " + (value ? "" : "~") + propId + "(x))";
    }

    if (info.quant && info.clauseStart >= 0 && info.clauseEnd >= info.clauseStart && info.spaceVars.includes(v)) {
      const idx = info.conjuncts.findIndex(function (c) {
        return c.propId === propId && c.varName === v;
      });
      if (idx >= 0) {
        const c = info.conjuncts[idx];
        if (value === null) {
          // Remove just this conjunct!
          if (info.conjuncts.length === 1) {
            if (info.quant === "exists" && !info.hasAssuming && info.spaceVars.length === 1) {
              return "";
            }
            return text.slice(0, c.start) + "true" + text.slice(c.end);
          }
          if (idx > 0 && c.sepStart >= 0) {
            // Remove from previous separator through end of this conjunct
            let delStart = c.sepStart;
            while (delStart > info.clauseStart && /\s/.test(text[delStart - 1])) delStart--;
            return text.slice(0, delStart) + text.slice(c.end);
          } else {
            // First conjunct: remove through the next conjunct's separator
            const next = info.conjuncts[1];
            return text.slice(0, c.start) + text.slice(next.start);
          }
        }
        // Flip polarity in place
        return text.slice(0, c.start) + atomText + text.slice(c.end);
      }
      if (value === null) return text;
      // Append `& prop(v)` inside the target conjunction without touching anything else!
      if (info.clauseStart === info.clauseEnd) {
        return text.slice(0, info.clauseEnd) + atomText + text.slice(info.clauseEnd);
      }
      return text.slice(0, info.clauseEnd) + " & " + atomText + text.slice(info.clauseEnd);
    }

    if (value === null) return text;
    // Closed / non-quantified formula: append without wiping!
    return text.trimEnd() + " & exists(x, " + (value ? "" : "~") + propId + "(x))";
  }

  // ---------- Builder rendering (left panel + chips) ----------

  function currentVarPins(info) {
    const map = new Map();
    if (!info.spaceVars.length) return map;
    if (!info.spaceVars.includes(activeVar)) activeVar = info.spaceVars[0];
    info.conjuncts.forEach(function (c) {
      if (c.propId && c.varName === activeVar) {
        map.set(c.propId, c.positive);
      }
    });
    return map;
  }

  function inferCardinalPinsForVar(info, varName) {
    const out = [];
    if (!info || !info.conjuncts || !varName) return out;
    const esc = varName.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    const sizeRe = "(?:\\|\\s*" + esc + "\\s*\\||(?:size|card|cardinality)\\s*\\(\\s*" + esc + "\\s*\\))";
    const cardFnRe = function (names) {
      return "(?:" + names + ")\\s*\\(\\s*" + esc + "\\s*\\)";
    };
    const isCountableConst = function (s) {
      return /^(?:aleph_0|aleph0|omega|ω|ℵ₀)$/i.test(s);
    };
    const isFiniteNat = function (s) {
      return /^\d+$/.test(s);
    };
    const isUncountableConst = function (s) {
      return /^(?:aleph_1|aleph1|aleph_2|aleph2|aleph_omega|omega_1|omega1|c|continuum|2\s*\^\s*(?:aleph_0|aleph0|omega|c|continuum)|beth_1|beth_2|ℵ₁|ℵ₂|𝔠)$/i.test(s);
    };
    const flipOp = { "<": ">", "<=": ">=", "≤": ">=", ">": "<", ">=": "<=", "≥": "<=", "=": "=", "!=": "!=", "≠": "!=" };

    for (let i = 0; i < info.conjuncts.length; i++) {
      const c = info.conjuncts[i];
      if (c.propId) continue;
      const raw = c.raw.trim();
      const cmp = raw.match(/^(.+?)\s*(<=|>=|!=|≤|≥|≠|<|>|=)\s*(.+)$/);
      if (!cmp) continue;
      const lhs = cmp[1].trim();
      const op = cmp[2];
      const rhs = cmp[3].trim();

      // Normalize to (fnTerm, rel, constTerm)
      const checkFn = function (reStr) {
        const re = new RegExp("^" + reStr + "$", "i");
        if (re.test(lhs)) return { op: op === "≤" ? "<=" : op === "≥" ? ">=" : op === "≠" ? "!=" : op, val: rhs };
        if (re.test(rhs)) return { op: flipOp[op] || op, val: lhs };
        return null;
      };

      const sz = checkFn(sizeRe);
      if (sz) {
        const v = sz.val;
        const r = sz.op;
        if (r === "=" && v === "0") {
          out.push(["empty-space-property", true]);
        } else if ((r === ">" && v === "0") || (r === ">=" && v === "1") || (r === "!=" && v === "0")) {
          out.push(["empty-space-property", false]);
        } else if (isFiniteNat(v)) {
          const n = parseInt(v, 10);
          if ((r === ">" && n >= 1) || (r === ">=" && n >= 2) || (r === "=" && n >= 2)) {
            out.push(["nondegenerate", true]);
            out.push(["empty-space-property", false]);
          }
          if (r === "<=" || r === "<" || r === "=") {
            out.push(["finite", true]);
          }
          if (r === "<" && n <= 1) {
            out.push(["empty-space-property", true]);
          }
        } else if (isCountableConst(v)) {
          if (r === ">" ) {
            out.push(["countable", false]);
            out.push(["finite", false]);
            out.push(["nondegenerate", true]);
          } else if (r === ">=" || r === "=") {
            out.push(["finite", false]);
            out.push(["nondegenerate", true]);
            if (r === "=") out.push(["countable", true]);
          } else if (r === "<=") {
            out.push(["countable", true]);
          } else if (r === "<") {
            out.push(["finite", true]);
          }
        } else if (isUncountableConst(v)) {
          if (r === ">" || r === ">=" || r === "=") {
            out.push(["countable", false]);
            out.push(["finite", false]);
            out.push(["nondegenerate", true]);
          }
        }
        continue;
      }

      const cardBridges = [
        ["w|weight", "second-countable"],
        ["d|density", "separable"],
        ["c|cellularity", "countable-chain-condition"],
        ["chi|character", "first-countable"],
        ["L|lindelof-degree|lindelofDegree", "lindelof"],
        ["t|tightness", "countable-tightness"],
      ];
      for (let bi = 0; bi < cardBridges.length; bi++) {
        const hit = checkFn(cardFnRe(cardBridges[bi][0]));
        if (!hit) continue;
        const pid = cardBridges[bi][1];
        if (isCountableConst(hit.val)) {
          if (hit.op === "<=" || hit.op === "<" || hit.op === "=") out.push([pid, true]);
          else if (hit.op === ">") out.push([pid, false]);
        } else if (isFiniteNat(hit.val)) {
          if (hit.op === "<=" || hit.op === "<" || hit.op === "=") out.push([pid, true]);
        } else if (isUncountableConst(hit.val)) {
          if (hit.op === ">" || hit.op === ">=" || hit.op === "=") out.push([pid, false]);
        }
        break;
      }
    }
    return out;
  }

  function computeResolvedForActiveVar(info, activePins) {
    const resolved = { values: {}, contradiction: false };
    if (!gridData) return resolved;
    const seedPairs = [];
    const seenIdx = new Map();
    const addPin = function (pid, val) {
      const idx = gridPropIdxById[pid];
      if (idx === undefined) return;
      if (seenIdx.has(idx) && seenIdx.get(idx) !== val) {
        resolved.contradiction = true;
      }
      seenIdx.set(idx, val);
      seedPairs.push([idx, val]);
    };
    activePins.forEach(function (val, pid) {
      addPin(pid, val);
    });
    if (info.spaceVars.length) {
      const cardPins = inferCardinalPinsForVar(info, activeVar);
      for (let i = 0; i < cardPins.length; i++) {
        addPin(cardPins[i][0], cardPins[i][1]);
      }
    }
    if (!seedPairs.length) return resolved;
    if (window.TBX_COMPUTE_DETERMINED) {
      const det = window.TBX_COMPUTE_DETERMINED(gridData, seedPairs);
      resolved.values = det.values || {};
      resolved.contradiction = resolved.contradiction || !!det.contradiction;
    } else {
      seedPairs.forEach(function (pair) {
        resolved.values[pair[0]] = pair[1] ? 1 : 0;
      });
    }
    return resolved;
  }

  function renderBuilder(info) {
    if (!finderBox) return;
    if (info.spaceVars.length) {
      if (!info.spaceVars.includes(activeVar)) activeVar = info.spaceVars[0];
    } else {
      activeVar = "x";
    }

    // Variable selector bar when a query binds 2+ space variables
    if (varBar) {
      if (info.spaceVars.length > 1) {
        varBar.hidden = false;
        varBar.innerHTML = "";
        varBar.appendChild(el("span", "q-var-bar-label", "Editing variable: "));
        info.spaceVars.forEach(function (v) {
          const btn = el("button", "q-var-tab" + (v === activeVar ? " is-active" : ""), v);
          btn.type = "button";
          btn.dataset.var = v;
          varBar.appendChild(btn);
        });
      } else {
        varBar.hidden = true;
      }
    }

    const activePins = currentVarPins(info);
    const resolved = computeResolvedForActiveVar(info, activePins);

    // Selected property chips for the active variable
    if (selectedBox) {
      selectedBox.innerHTML = "";
      activePins.forEach(function (val, pid) {
        const label = (val ? "" : "Not ") + propDisplayName(pid);
        const btn = el("button", val ? "q-chip q-chip-pos" : "q-chip q-chip-neg");
        btn.type = "button";
        btn.dataset.removeProp = pid;
        btn.setAttribute("aria-label", "Remove " + label);
        if (info.spaceVars.length > 1) {
          btn.appendChild(el("span", "q-chip-var", activeVar + ": "));
        }
        btn.appendChild(document.createTextNode(label + " "));
        const x = el("span", null, "×");
        x.setAttribute("aria-hidden", "true");
        btn.appendChild(x);
        selectedBox.appendChild(btn);
      });
    }

    // Filterable property list in the left panel (hiding properties already resolved by the query)
    if (!optionsList || !gridProps.length) return;
    const q = (searchInput ? searchInput.value : "").trim();
    const hits = [];
    const resolvedHits = [];
    for (let i = 0; i < gridProps.length; i++) {
      const p = gridProps[i];
      if (!matchesSearch(p.i + " " + p.n + " " + (p.f || ""), q)) continue;
      if (resolved.contradiction || resolved.values[i] !== undefined) {
        resolvedHits.push(i);
      } else {
        hits.push(i);
      }
    }
    if (q) {
      const fq = fold(q);
      hits.sort(function (a, b) {
        return Number(fold(gridProps[b].n).startsWith(fq)) - Number(fold(gridProps[a].n).startsWith(fq));
      });
    }

    const frag = document.createDocumentFragment();
    if (resolved.contradiction) {
      const msg = info.spaceVars.length > 1
        ? "Current constraints on " + activeVar + " are contradictory in ZFC."
        : "Current constraints are contradictory in ZFC.";
      frag.appendChild(el("li", "q-muted", msg));
    } else if (!hits.length) {
      if (q && resolvedHits.length) {
        const preview = resolvedHits.slice(0, 4).map(function (idx) {
          const p = gridProps[idx];
          const val = resolved.values[idx] === 1;
          const direct = activePins.has(p.i);
          return p.n + " (" + (direct ? (val ? "required" : "excluded") : (val ? "implied true" : "implied false")) + ")";
        });
        const suffix = resolvedHits.length > 4 ? " …" : "";
        frag.appendChild(el("li", "q-muted", "Already resolved by the current query: " + preview.join(", ") + suffix));
      } else if (resolvedHits.length) {
        frag.appendChild(el("li", "q-muted", "All catalogue properties are resolved by the current query."));
      } else {
        frag.appendChild(el("li", "q-muted", "No matching properties."));
      }
    } else {
      for (let k = 0; k < hits.length; k++) {
        const p = gridProps[hits[k]];
        const li = document.createElement("li");
        const a = el("a", null, p.n);
        a.href = siteRoot + p.u;
        li.appendChild(a);

        const yesBtn = el("button", null, "Has");
        yesBtn.type = "button";
        yesBtn.dataset.propYes = p.i;
        yesBtn.setAttribute("aria-pressed", "false");
        yesBtn.setAttribute("aria-label", "Require " + p.n);
        li.appendChild(yesBtn);

        const noBtn = el("button", null, "Lacks");
        noBtn.type = "button";
        noBtn.dataset.propNo = p.i;
        noBtn.setAttribute("aria-pressed", "false");
        noBtn.setAttribute("aria-label", "Exclude " + p.n);
        li.appendChild(noBtn);

        frag.appendChild(li);
      }
    }
    optionsList.replaceChildren(frag);
  }

  // ---------- Instant Grid Finder results renderer ----------

  function cellHrefPrefix(spaceUrl) {
    return spaceUrl.indexOf("#") >= 0 ? spaceUrl + "--" : spaceUrl + "#prop-";
  }

  function renderGridAnswer(info) {
    if (!gridData || !window.TBX_FIND_EXAMPLES) return false;
    const seen = new Map();
    info.conjuncts.forEach(function (c) {
      const idx = gridPropIdxById[c.propId];
      if (idx !== undefined) seen.set(idx, c.positive);
    });
    const pairs = Array.from(seen.entries());
    const answer = window.TBX_FIND_EXAMPLES(gridData, pairs);

    // If grid has no direct examples/conditional and no ZFC refutation, let WASM also solve
    // (it can find compound constructions, cardinal derivations, or consistent axiom branches!).
    if (!answer.proof.length && !answer.examples.length && !answer.conditional.length) {
      return false;
    }

    findPanel.hidden = false;
    queryPanel.hidden = true;
    findResults.replaceChildren();
    setLiveStatus("");

    if (answer.proof.length) {
      findStatus.textContent = "Impossible in ZFC";
      const p = el("p", null, "These verified theorems rule out the requested combination:");
      const ol = el("ol", "q-theorem-list");
      answer.proof.forEach(function (step) {
        const li = document.createElement("li");
        const a = el("a", null, step.rule.n);
        a.href = siteRoot + step.rule.u;
        li.appendChild(a);
        const suffix = step.property === null
          ? " — contradiction"
          : " ⇒ " + (step.value ? "" : "Not ") + gridProps[step.property].n;
        li.appendChild(document.createTextNode(suffix));
        ol.appendChild(li);
      });
      findResults.append(p, ol);
      return true;
    }

    const count = answer.examples.length;
    findStatus.textContent = count
      ? count + (count === 1 ? " example" : " examples") + " in ZFC"
      : "No unconditional example in the catalogue — conditional examples below.";

    function appendList(rows) {
      const ul = document.createElement("ul");
      findResults.append(ul);
      let offset = 0;
      const btn = el("button", "op-btn op-btn-sm", "Show more");
      btn.type = "button";
      function more() {
        const batch = rows.slice(offset, offset + 10);
        batch.forEach(function (item) {
          const sp = item.space;
          const li = document.createElement("li");
          const a = el("a", "q-witness-link", sp.n);
          a.href = siteRoot + sp.u;
          li.appendChild(a);
          if (item.assumptions && item.assumptions.length) {
            li.appendChild(el("div", "q-muted", "Assuming " + item.assumptions.join(" and ")));
          }
          const ev = el("div", "evidence");
          let firstEv = true;
          pairs.forEach(function (pair) {
            if (item.unknown && item.unknown.includes(pair[0])) return;
            if (!firstEv) ev.appendChild(document.createTextNode(" · "));
            firstEv = false;
            const pi = pair[0];
            const href = /[A-Z]/.test(sp.c[pi]) ? sp.u : cellHrefPrefix(sp.u) + gridProps[pi].i;
            const ea = el("a", null, (pair[1] ? "" : "Not ") + gridProps[pi].n);
            ea.href = siteRoot + href;
            ev.appendChild(ea);
          });
          li.appendChild(ev);
          if (item.unknown && item.unknown.length) {
            li.appendChild(
              el(
                "div",
                "q-muted",
                "Unknown: " + item.unknown.map(function (i) { return gridProps[i].n; }).join(", ")
              )
            );
          }
          ul.appendChild(li);
        });
        offset += batch.length;
        btn.hidden = offset >= rows.length;
      }
      btn.onclick = more;
      findResults.append(btn);
      more();
    }

    if (count) appendList(answer.examples);
    if (answer.conditional.length) {
      findResults.append(el("h2", null, "Conditional examples"));
      appendList(answer.conditional);
    }
    if (answer.possible.length) {
      findResults.append(el("h2", null, "Possible matches"));
      appendList(answer.possible);
    }
    return true;
  }

  // ---------- Clean human-readable WASM answer renderer ----------

  function appendMathText(parent, text) {
    if (!text) return;
    const parts = String(text).split(/\$([^$]+)\$/g);
    for (let i = 0; i < parts.length; i++) {
      if (i % 2 === 0) {
        if (parts[i]) parent.appendChild(document.createTextNode(parts[i]));
      } else {
        const expr = parts[i]
          .replace(/\\aleph_0/g, "ℵ₀")
          .replace(/\\aleph_1/g, "ℵ₁")
          .replace(/\\aleph_2/g, "ℵ₂")
          .replace(/\\aleph_\\omega/g, "ℵ_ω")
          .replace(/\\omega_1/g, "ω₁")
          .replace(/\\omega_0/g, "ω₀")
          .replace(/\\omega/g, "ω")
          .replace(/\\mathfrak\{c\}/g, "𝔠")
          .replace(/\\mathfrak\{b\}/g, "𝔟")
          .replace(/\\mathfrak\{d\}/g, "𝔡")
          .replace(/\\mathfrak\{s\}/g, "𝔰")
          .replace(/\\mathfrak\{t\}/g, "𝔱")
          .replace(/\\mathfrak\{p\}/g, "𝔭")
          .replace(/\\mathbb\{R\}/g, "ℝ")
          .replace(/\\mathbb\{Q\}/g, "ℚ")
          .replace(/\\mathbb\{N\}/g, "ℕ")
          .replace(/\\mathbb\{Z\}/g, "ℤ")
          .replace(/\\mathrm\{([^}]+)\}/g, "$1")
          .replace(/\\text\{([^}]+)\}/g, "$1")
          .replace(/\\neg\s*/g, "¬")
          .replace(/\\le\b/g, "≤")
          .replace(/\\ge\b/g, "≥")
          .replace(/\\neq\b/g, "≠")
          .replace(/\\to\b/g, "→")
          .replace(/\\times\b/g, "×")
          .replace(/\\sqcup\b/g, "⊔")
          .replace(/\\diamondsuit|\\Diamond/g, "◊")
          .replace(/T_\{?0\}?/g, "T₀")
          .replace(/T_\{?1\}?/g, "T₁")
          .replace(/T_\{?2\}?/g, "T₂")
          .replace(/T_\{?3\}?/g, "T₃")
          .replace(/T_\{?4\}?/g, "T₄")
          .replace(/T_\{?3\\frac\{1\}\{2\}\}?/g, "T₃½")
          .replace(/T_\{?2\\frac\{1\}\{2\}\}?/g, "T₂½")
          .replace(/G_\\delta/g, "G_δ")
          .replace(/F_\\sigma/g, "F_σ")
          .replace(/\\beta\\mathbb?\{?N\}?/g, "βℕ")
          .replace(/[{}]/g, "");
        if (/^[a-zA-Z]$/.test(expr)) {
          parent.appendChild(el("em", null, expr));
        } else {
          parent.appendChild(document.createTextNode(expr));
        }
      }
    }
  }

  function makeSpaceLink(id, cls) {
    const info = meta.spaces[id];
    const a = el("a", cls || "q-space-link");
    a.href = siteRoot + (info ? info.href : ("spaces/" + id + ".html"));
    appendMathText(a, info ? info.name : id);
    return a;
  }

  function makeTheoremLink(id) {
    const info = meta.theorems[id];
    if (!info) return null;
    const a = el("a", "q-theorem-link");
    a.href = siteRoot + info.href;
    appendMathText(a, info.name);
    return a;
  }

  function appendAxiomNode(parent, lit) {
    const neg = lit.startsWith("~");
    const rawId = neg ? lit.slice(1) : lit;
    const info = meta.axioms[rawId];
    if (info) {
      if (neg) parent.appendChild(document.createTextNode("¬("));
      const a = el("a", "q-axiom-link");
      a.href = siteRoot + info.href;
      appendMathText(a, info.name);
      parent.appendChild(a);
      if (neg) parent.appendChild(document.createTextNode(")"));
    } else {
      const pretty = lit
        .replace(/aleph_0/g, "ℵ₀")
        .replace(/aleph_1/g, "ℵ₁")
        .replace(/aleph_2/g, "ℵ₂")
        .replace(/aleph_omega/g, "ℵ_ω")
        .replace(/<=/g, "≤")
        .replace(/>=/g, "≥")
        .replace(/!=/g, "≠");
      parent.appendChild(el("code", "q-card-constraint", pretty));
    }
  }

  function appendAxiomList(parent, axioms, largeCardinal) {
    (axioms || []).forEach(function (ax, idx) {
      if (idx > 0) parent.appendChild(document.createTextNode(idx === axioms.length - 1 ? " and " : ", "));
      appendAxiomNode(parent, ax);
    });
    if (largeCardinal) {
      parent.appendChild(el("span", "q-muted", " (relative to large cardinals)"));
    }
  }

  function makeOperatorLink(id, cls) {
    const info = meta.operators && meta.operators[id];
    const a = el("a", cls || "q-space-link");
    a.href = siteRoot + (info ? info.href : ("constructions/" + id + ".html"));
    appendMathText(a, info ? info.name : id);
    return a;
  }

  function makeFamilyLink(id, cls) {
    const info = meta.families && meta.families[id];
    const a = el("a", cls || "q-space-link");
    a.href = siteRoot + (info ? info.href : ("families/" + id + ".html"));
    appendMathText(a, info ? info.name : id);
    return a;
  }

  function appendFormattedSpaceExpr(parent, expr) {
    if (meta.spaces[expr]) {
      parent.appendChild(makeSpaceLink(expr, "q-witness-link"));
      return;
    }
    const pretty = String(expr)
      .replace(/\s*\*\s*/g, " × ")
      .replace(/\s*\+\s*/g, " ⊔ ")
      .replace(/aleph_0/g, "ℵ₀")
      .replace(/aleph_1/g, "ℵ₁")
      .replace(/aleph_2/g, "ℵ₂");
    const tokenRe = /[a-z0-9][a-z0-9-]*/gi;
    let last = 0;
    let m;
    let matchedAny = false;
    while ((m = tokenRe.exec(pretty)) !== null) {
      const tok = m[0];
      let link = null;
      if (meta.spaces && meta.spaces[tok]) {
        link = makeSpaceLink(tok, "q-witness-link");
      } else if (meta.operators && meta.operators[tok]) {
        link = makeOperatorLink(tok, "q-witness-link");
      } else if (meta.families && meta.families[tok]) {
        link = makeFamilyLink(tok, "q-witness-link");
      }
      if (link) {
        if (m.index > last) parent.appendChild(document.createTextNode(pretty.slice(last, m.index)));
        parent.appendChild(link);
        last = m.index + tok.length;
        matchedAny = true;
      }
    }
    if (!matchedAny) {
      parent.appendChild(el("code", "q-witness-expr", pretty));
    } else if (last < pretty.length) {
      parent.appendChild(document.createTextNode(pretty.slice(last)));
    }
  }

  function problemHref(item) {
    const id = item.id || "";
    if (/^TBE-OP-/i.test(id)) return siteRoot + "problems/" + id.toLowerCase() + ".html";
    if (id.startsWith("content-problem:")) {
      const parts = id.split(":");
      if (parts.length >= 2 && parts[1]) return siteRoot + "problems/" + parts[1] + ".html";
    }
    return null;
  }

  function extractKeyNotes(english, citedTheorems, hasNamedWitness) {
    if (!english) return [];
    const lines = String(english).split("\n").map(function (l) { return l.trim(); }).filter(Boolean);
    const notes = [];
    const theoremSet = new Set(citedTheorems || []);
    for (let i = 0; i < lines.length; i++) {
      const line = lines[i].replace(/^[-•*]\s*/, "").trim();
      if (!line) continue;
      if (/^Take\s+`[^`]+`\s*=/.test(line)) continue;
      if (/^Let\s+`[^`]+`\s+be an arbitrary\b/i.test(line)) continue;
      if (/^Goal\s+`[^`]+`\s+follows from the theory:?$/.test(line)) continue;
      if (/^By assumption:/i.test(line)) continue;
      if (/^By theorem\s+"/.test(line)) continue;
      if (/^satisfies side condition/i.test(line)) continue;
      if (hasNamedWitness) {
        if (/\bsatisfies side condition\b/.test(line)) continue;
        if (/^Cardinal equivalence for `/.test(line)) continue;
        if (/^Cardinal order:/.test(line)) continue;
        const isInteresting =
          /\b(embeds|surjects|image|projection|summand|compactification|duplicate|cone|extension|diagonal|homeomorphic|Tychonoff|arbitrary product|for every|every nonempty)\b/i.test(line);
        if (!isInteresting) continue;
      }
      const idMatch = line.match(/\(`([a-z0-9-]+)`\)/);
      if (idMatch && theoremSet.has(idMatch[1])) continue;
      if (!notes.includes(line)) notes.push(line);
    }
    return notes;
  }

  function renderDerivationDetails(proof, label) {
    const citedTh = (proof.cited_theorems || []).filter(function (tid) { return !!meta.theorems[tid]; });
    const rawLines = String(proof.english || "")
      .split("\n")
      .map(function (l) { return l.trim().replace(/^[-•*]\s*/, ""); })
      .filter(function (l) {
        return l && !/^Goal\s+`[^`]+`\s+follows from the theory:?$/.test(l) && !/^By theorem\s+"/.test(l);
      });
    if (!citedTh.length && !rawLines.length) return null;

    const details = el("details", "q-details");
    const countNote = citedTh.length ? " (" + citedTh.length + (citedTh.length === 1 ? " theorem" : " theorems") + ")" : "";
    details.appendChild(el("summary", null, (label || "Show derivation details") + countNote));

    const body = el("div", "q-details-body");
    if (citedTh.length) {
      body.appendChild(el("p", "q-details-subhead", "Verified theorems used:"));
      const ul = el("ul", "q-theorem-list");
      citedTh.forEach(function (tid) {
        const a = makeTheoremLink(tid);
        if (a) {
          const li = el("li");
          li.appendChild(a);
          ul.appendChild(li);
        }
      });
      body.appendChild(ul);
    }
    const extraNotes = rawLines.filter(function (l) {
      return (
        !/^Take\s+`[^`]+`\s*=/.test(l) &&
        !/^Let\s+`[^`]+`\s+be an arbitrary\b/i.test(l) &&
        !/\bsatisfies side condition\b/.test(l)
      );
    });
    if (extraNotes.length) {
      body.appendChild(el("p", "q-details-subhead", "Steps:"));
      const ul = el("ul", "q-step-list");
      extraNotes.slice(0, 12).forEach(function (line) {
        const li = el("li");
        appendMathText(li, line.replace(/`([^`]+)`/g, "$1"));
        ul.appendChild(li);
      });
      body.appendChild(ul);
    }
    details.appendChild(body);
    return details;
  }

  function renderProofCard(proof, opts) {
    opts = opts || {};
    const card = el("section", "q-card" + (opts.cardClass ? " " + opts.cardClass : ""));

    if (opts.headingFn) {
      const h = el("h3", "q-card-heading");
      opts.headingFn(h);
      card.appendChild(h);
    }

    const witnesses = proof.witness_assignments || [];
    if (witnesses.length > 0) {
      const list = el("ul", "q-witness-list");
      let allSimpleNamed = true;
      witnesses.forEach(function (pair) {
        const varName = pair[0];
        const expr = pair[1];
        if (!meta.spaces[expr]) allSimpleNamed = false;
        const li = el("li", "q-witness-item");
        if (witnesses.length > 1) {
          li.appendChild(el("code", "q-var-pill", varName));
          li.appendChild(document.createTextNode(" = "));
        }
        appendFormattedSpaceExpr(li, expr);
        list.appendChild(li);
      });
      card.appendChild(list);

      const keyNotes = extractKeyNotes(proof.english, proof.cited_theorems, allSimpleNamed);
      if (keyNotes.length) {
        const ul = el("ul", "q-note-list");
        keyNotes.slice(0, 4).forEach(function (line) {
          const li = el("li");
          appendMathText(li, line.replace(/`([^`]+)`/g, "$1"));
          ul.appendChild(li);
        });
        card.appendChild(ul);
      } else if (allSimpleNamed) {
        const roleWord = opts.isCounterexample ? "counterexample" : "example";
        const hint = el("p", "q-card-note");
        hint.textContent = witnesses.length === 1
          ? "Verified " + roleWord + " — see its page for the full property profile and Lean proofs."
          : "Verified " + roleWord + "s — see each space’s page for its full property profile and Lean proofs.";
        card.appendChild(hint);
      }

      const details = renderDerivationDetails(proof, "Show derivation details");
      if (details) card.appendChild(details);
    } else {
      const citedTh = (proof.cited_theorems || []).filter(function (tid) { return !!meta.theorems[tid]; });
      const keyNotes = extractKeyNotes(proof.english, proof.cited_theorems, false);

      if (keyNotes.length) {
        const ul = el("ul", "q-step-list");
        keyNotes.forEach(function (line) {
          const li = el("li");
          appendMathText(li, line.replace(/`([^`]+)`/g, "$1"));
          ul.appendChild(li);
        });
        card.appendChild(ul);
      }

      if (citedTh.length) {
        card.appendChild(
          el("p", "q-details-subhead", opts.isRefutation ? "Ruled out by these verified theorems:" : "Verified theorems used:")
        );
        const ul = el("ul", "q-theorem-list");
        citedTh.forEach(function (tid) {
          const a = makeTheoremLink(tid);
          if (a) {
            const li = el("li");
            li.appendChild(a);
            ul.appendChild(li);
          }
        });
        card.appendChild(ul);
      } else if (!keyNotes.length) {
        card.appendChild(
          el(
            "p",
            "q-card-note",
            opts.isRefutation
              ? "Contradictory by the axioms and logic of the query."
              : "Holds directly from the logical structure of the query."
          )
        );
      }

      const citedSpaces = (proof.cited_spaces || []).filter(function (sid) { return !!meta.spaces[sid]; });
      if (citedSpaces.length) {
        const p = el("p", "q-refs");
        p.appendChild(el("strong", null, "Spaces referenced: "));
        citedSpaces.forEach(function (sid, idx) {
          if (idx > 0) p.appendChild(document.createTextNode(" · "));
          p.appendChild(makeSpaceLink(sid));
        });
        card.appendChild(p);
      }
    }

    return card;
  }

  function formatUnknownItem(item) {
    const s = String(item || "");
    if (meta.properties && meta.properties[s]) return meta.properties[s].name;
    const gidx = gridPropIdxById[s];
    if (gidx !== undefined && gridProps[gidx]) return gridProps[gidx].n;
    return s
      .replace(/aleph_0/g, "ℵ₀")
      .replace(/aleph_1/g, "ℵ₁")
      .replace(/aleph_2/g, "ℵ₂")
      .replace(/<=/g, "≤")
      .replace(/>=/g, "≥")
      .replace(/!=/g, "≠");
  }

  function renderMatchListSection(headingText, rows, opts) {
    opts = opts || {};
    if (!rows || !rows.length) return null;
    const sec = el("section", "q-card" + (opts.cardClass ? " " + opts.cardClass : ""));
    if (headingText) {
      sec.appendChild(el("h3", "q-card-heading", headingText));
    }
    const ul = el("ul", "q-witness-list");
    sec.appendChild(ul);
    const pageSize = opts.pageSize || 10;
    let offset = 0;
    const moreBtn = el("button", "op-btn op-btn-sm", "Show more");
    moreBtn.type = "button";

    function appendBatch() {
      const batch = rows.slice(offset, offset + pageSize);
      batch.forEach(function (row) {
        const li = el("li", "q-witness-item");
        const assigns = row.assignments || [];
        const line = el("div", null);
        assigns.forEach(function (pair, idx) {
          if (idx > 0) line.appendChild(document.createTextNode(", "));
          if (assigns.length > 1) {
            line.appendChild(el("code", "q-var-pill", pair[0]));
            line.appendChild(document.createTextNode(" = "));
          }
          appendFormattedSpaceExpr(line, pair[1]);
        });
        li.appendChild(line);

        if (row.axioms && row.axioms.length) {
          const axDiv = el("div", "q-muted");
          axDiv.appendChild(document.createTextNode("Assuming "));
          appendAxiomList(axDiv, row.axioms, false);
          li.appendChild(axDiv);
        }
        if (row.unknown && row.unknown.length) {
          const unkDiv = el("div", "q-muted");
          unkDiv.textContent = "Unknown: " + row.unknown.map(formatUnknownItem).join(", ");
          li.appendChild(unkDiv);
        }
        ul.appendChild(li);
      });
      offset += batch.length;
      moreBtn.hidden = offset >= rows.length;
      if (!moreBtn.hidden) {
        const rem = rows.length - offset;
        moreBtn.textContent = "Show more (" + rem + " remaining)";
      }
    }

    moreBtn.onclick = appendBatch;
    sec.appendChild(moreBtn);
    appendBatch();

    if (opts.proofForDetails) {
      const details = renderDerivationDetails(opts.proofForDetails, opts.detailsLabel || "Show derivation details");
      if (details) sec.appendChild(details);
    }
    return sec;
  }

  function renderWasmResult(res) {
    queryOutput.innerHTML = "";

    const condMatches = res.conditional_matches || [];
    const partialMatches = res.partial_matches || [];
    const zfcMatches = res.matches || [];
    const hasCond = (res.conditional && res.conditional.length > 0) || condMatches.length > 0;
    const hasPartialBanner = res.status === "unknown" && hasCond;
    const verdictCls = hasPartialBanner
      ? "query-verdict query-verdict-unknown query-verdict-partial"
      : "query-verdict query-verdict-" + res.status;

    const header = el("div", verdictCls);
    let badgeText = res.status.toUpperCase();
    if (res.status === "independent") {
      badgeText = "INDEPENDENT";
    } else if (hasPartialBanner) {
      const dir =
        res.conditional && res.conditional.length > 0 && res.conditional[0].answer === "no"
          ? "CONSISTENT NO"
          : "CONSISTENT YES";
      badgeText = "UNKNOWN IN ZFC · " + dir;
    }
    header.appendChild(el("span", "query-badge", badgeText));

    const summary = el("span", "query-verdict-summary");
    if (res.status === "yes" || res.status === "no") {
      if (zfcMatches.length > 1) {
        const noun = res.status === "yes" ? "examples" : "counterexamples";
        if (res.axioms && res.axioms.length) {
          summary.appendChild(document.createTextNode(zfcMatches.length + " " + noun + " assuming "));
          appendAxiomList(summary, res.axioms, false);
        } else {
          summary.textContent = zfcMatches.length + " " + noun + " in ZFC";
        }
      } else if (res.axioms && res.axioms.length) {
        summary.appendChild(document.createTextNode("Assuming "));
        appendAxiomList(summary, res.axioms, false);
      } else {
        summary.textContent = "Proved in ZFC";
      }
    } else if (res.status === "independent") {
      if (res.base_axioms && res.base_axioms.length) {
        summary.appendChild(document.createTextNode("Independent of ZFC + "));
        appendAxiomList(summary, res.base_axioms, false);
      } else {
        summary.textContent = "Independent of ZFC — both outcomes hold in consistent models";
      }
    } else if (hasPartialBanner) {
      if (res.conditional && res.conditional.length > 0) {
        const c0 = res.conditional[0];
        summary.appendChild(document.createTextNode("Open in ZFC, but "));
        summary.appendChild(el("strong", null, c0.answer === "yes" ? "holds" : "fails"));
        summary.appendChild(document.createTextNode(" assuming "));
        appendAxiomList(summary, c0.axioms, c0.large_cardinal);
      } else {
        summary.textContent =
          "Open in ZFC — " +
          condMatches.length +
          (condMatches.length === 1 ? " conditional example" : " conditional examples") +
          " below";
      }
    } else {
      summary.textContent = "Not settled by the current verified library";
    }
    header.appendChild(summary);
    queryOutput.appendChild(header);

    if (res.status === "yes") {
      if (zfcMatches.length > 1) {
        queryOutput.appendChild(
          renderMatchListSection(
            zfcMatches.length + " verified examples",
            zfcMatches,
            { proofForDetails: res.proof, detailsLabel: "Show primary derivation details" }
          )
        );
      } else {
        queryOutput.appendChild(renderProofCard(res.proof, { isCounterexample: false, isRefutation: false }));
      }
      if (condMatches.length) {
        queryOutput.appendChild(
          renderMatchListSection(
            "Conditional examples (" + condMatches.length + ")",
            condMatches,
            { cardClass: "q-card-yes" }
          )
        );
      }
      if (partialMatches.length) {
        queryOutput.appendChild(
          renderMatchListSection("Possible matches (" + partialMatches.length + ")", partialMatches)
        );
      }
    } else if (res.status === "no") {
      if (zfcMatches.length > 1) {
        queryOutput.appendChild(
          renderMatchListSection(
            zfcMatches.length + " verified counterexamples",
            zfcMatches,
            { proofForDetails: res.proof, detailsLabel: "Show primary derivation details" }
          )
        );
      } else {
        const hasW = !!(res.proof && res.proof.witness_assignments && res.proof.witness_assignments.length);
        queryOutput.appendChild(renderProofCard(res.proof, { isCounterexample: hasW, isRefutation: !hasW }));
      }
      if (condMatches.length) {
        queryOutput.appendChild(
          renderMatchListSection(
            "Conditional counterexamples (" + condMatches.length + ")",
            condMatches,
            { cardClass: "q-card-no" }
          )
        );
      }
      if (partialMatches.length) {
        queryOutput.appendChild(
          renderMatchListSection("Possible counterexamples (" + partialMatches.length + ")", partialMatches)
        );
      }
    } else if (res.status === "independent") {
      const grid = el("div", "q-branches");
      grid.appendChild(
        renderProofCard(res.yes_branch.proof, {
          cardClass: "q-card-yes",
          headingFn: function (h) {
            h.appendChild(el("span", "q-branch-tag q-branch-yes", "YES"));
            h.appendChild(document.createTextNode(" Assuming "));
            appendAxiomList(h, res.yes_branch.axioms, res.yes_branch.large_cardinal);
          },
        })
      );
      const noHasW = !!(res.no_branch.proof && res.no_branch.proof.witness_assignments && res.no_branch.proof.witness_assignments.length);
      grid.appendChild(
        renderProofCard(res.no_branch.proof, {
          cardClass: "q-card-no",
          isCounterexample: noHasW,
          isRefutation: !noHasW,
          headingFn: function (h) {
            h.appendChild(el("span", "q-branch-tag q-branch-no", "NO"));
            h.appendChild(document.createTextNode(" Assuming "));
            appendAxiomList(h, res.no_branch.axioms, res.no_branch.large_cardinal);
          },
        })
      );
      queryOutput.appendChild(grid);
      if (res.yes_matches && res.yes_matches.length > 1) {
        queryOutput.appendChild(
          renderMatchListSection(
            "All conditional examples (" + res.yes_matches.length + ")",
            res.yes_matches,
            { cardClass: "q-card-yes" }
          )
        );
      }
      if (res.no_matches && res.no_matches.length > 1) {
        queryOutput.appendChild(
          renderMatchListSection(
            "All conditional counterexamples (" + res.no_matches.length + ")",
            res.no_matches,
            { cardClass: "q-card-no" }
          )
        );
      }
    } else {
      const primaryYesCond = (res.conditional || []).find(function (c) { return c.answer === "yes"; });
      if (condMatches.length > 0) {
        queryOutput.appendChild(
          renderMatchListSection(
            "Conditional examples (" + condMatches.length + ")",
            condMatches,
            {
              cardClass: "q-card-yes",
              proofForDetails: primaryYesCond ? primaryYesCond.proof : null,
              detailsLabel: "Show primary conditional derivation",
            }
          )
        );
        // Also render any non-yes conditional branches (e.g. a consistent NO theorem).
        (res.conditional || []).forEach(function (c) {
          if (c.answer === "yes") return;
          const hasW = !!(c.proof && c.proof.witness_assignments && c.proof.witness_assignments.length);
          queryOutput.appendChild(
            renderProofCard(c.proof, {
              cardClass: "q-card-no",
              isCounterexample: hasW,
              isRefutation: !hasW,
              headingFn: function (h) {
                h.appendChild(el("span", "q-branch-tag q-branch-no", "CONSISTENT NO"));
                h.appendChild(document.createTextNode(" Assuming "));
                appendAxiomList(h, c.axioms, c.large_cardinal);
              },
            })
          );
        });
      } else {
        (res.conditional || []).forEach(function (c) {
          const isYes = c.answer === "yes";
          const hasW = !!(c.proof && c.proof.witness_assignments && c.proof.witness_assignments.length);
          queryOutput.appendChild(
            renderProofCard(c.proof, {
              cardClass: isYes ? "q-card-yes" : "q-card-no",
              isCounterexample: !isYes && hasW,
              isRefutation: !isYes && !hasW,
              headingFn: function (h) {
                h.appendChild(
                  el("span", "q-branch-tag " + (isYes ? "q-branch-yes" : "q-branch-no"), isYes ? "CONSISTENT YES" : "CONSISTENT NO")
                );
                h.appendChild(document.createTextNode(" Assuming "));
                appendAxiomList(h, c.axioms, c.large_cardinal);
              },
            })
          );
        });
      }

      if (partialMatches.length > 0) {
        queryOutput.appendChild(
          renderMatchListSection("Possible matches (" + partialMatches.length + ")", partialMatches)
        );
      }

      const impact = res.impact || {};
      if ((impact.if_yes && impact.if_yes.length) || (impact.if_no && impact.if_no.length)) {
        const sec = el("section", "query-impact");
        sec.appendChild(el("h3", null, "Related open problems"));
        [["A YES answer would resolve:", impact.if_yes], ["A NO answer would resolve:", impact.if_no]].forEach(
          function (pair) {
            if (!pair[1] || !pair[1].length) return;
            sec.appendChild(el("h4", null, pair[0]));
            const ul = el("ul", "q-impact-list");
            pair[1].forEach(function (item) {
              const li = el("li");
              const href = problemHref(item);
              if (href) {
                const a = el("a", null);
                a.href = href;
                appendMathText(a, item.title || item.id);
                li.appendChild(a);
              } else {
                appendMathText(li, item.title || item.id);
              }
              if (item.reason) {
                li.appendChild(document.createTextNode(" — "));
                li.appendChild(el("span", "q-muted", item.reason));
              }
              ul.appendChild(li);
            });
            sec.appendChild(ul);
          }
        );
        queryOutput.appendChild(sec);
      } else if (!hasPartialBanner && !partialMatches.length) {
        queryOutput.appendChild(
          el("p", "q-card-note", "No witness or refutation was found in the current verified library (including consistent axiom extensions when enabled).")
        );
      }
    }
  }

  // ---------- Worker lifecycle & incremental evaluation ----------

  function appendInlineCode(parent, text) {
    const parts = String(text).split(/(`[^`]+`)/g);
    for (const part of parts) {
      if (part.length >= 2 && part.startsWith("`") && part.endsWith("`")) {
        parent.appendChild(el("code", "query-error-code", part.slice(1, -1)));
      } else if (part) {
        parent.appendChild(document.createTextNode(part));
      }
    }
  }

  function showError(msgText) {
    findPanel.hidden = true;
    queryPanel.hidden = false;
    queryStatus.textContent = "";
    queryOutput.innerHTML = "";

    const raw = String(msgText || "").trim();
    const lines = raw.split(/\r?\n/);
    const box = el("div", "query-error");
    box.setAttribute("role", "alert");

    // Parse rustc-style diagnostic into wrapped headline, aligned monospace snippet, and wrapped help text.
    let helpIdx = -1;
    for (let i = 1; i < lines.length; i++) {
      if (/^\s*help:\s*/.test(lines[i])) {
        helpIdx = i;
        break;
      }
    }
    const snippetEnd = helpIdx === -1 ? lines.length : helpIdx;
    const snippetLines = lines.slice(1, snippetEnd);
    const hasSnippet = snippetLines.some((l) => /^\s*\d*\s*\|/.test(l));

    if (hasSnippet) {
      const title = el("div", "query-error-title");
      appendInlineCode(title, lines[0]);
      box.appendChild(title);

      // Trim leading blank gutter line if present for tighter vertical rhythm.
      const trimmedSnippet = snippetLines.filter((l, idx) => !(idx === 0 && /^\s*\|\s*$/.test(l)));
      if (trimmedSnippet.length) {
        box.appendChild(el("pre", "query-error-snippet", trimmedSnippet.join("\n")));
      }

      if (helpIdx !== -1) {
        const helpText = lines
          .slice(helpIdx)
          .join(" ")
          .replace(/^\s*help:\s*/, "")
          .trim();
        if (helpText) {
          const helpP = el("p", "query-error-help");
          helpP.appendChild(el("strong", "query-error-help-label", "Help: "));
          appendInlineCode(helpP, helpText);
          box.appendChild(helpP);
        }
      }
    } else {
      const p = el("div", "query-error-title");
      appendInlineCode(p, raw);
      box.appendChild(p);
    }

    queryOutput.appendChild(box);
    setLiveStatus("Syntax error");
  }

  function startWorker() {
    if (worker) return worker;
    worker = new Worker(workerUrl, { type: "module" });
    worker.onmessage = function (ev) {
      const msg = ev.data || {};
      if (msg.type === "ready") {
        workerReady = true;
        mergeWorkerMeta(msg.meta);
        renderBuilder(analyzeQuery(input.value));
        if (pendingQuery !== null) {
          const pq = pendingQuery;
          pendingQuery = null;
          dispatchWasm(pq, true);
        } else {
          setLiveStatus("Engine ready");
        }
      } else if (msg.type === "result") {
        if (msg.id !== reqId) return;
        clearTimeout(errorDelayTimer);
        findPanel.hidden = true;
        queryPanel.hidden = false;
        queryStatus.textContent = "Answered in " + msg.elapsedMs.toFixed(0) + " ms.";
        setLiveStatus("Answered in " + msg.elapsedMs.toFixed(0) + " ms");
        renderWasmResult(msg.result);
      } else if (msg.type === "error") {
        if (msg.id !== undefined && msg.id !== reqId) return;
        const sinceTyped = Date.now() - lastTypedAt;
        if (sinceTyped < ERROR_GRACE_MS) {
          clearTimeout(errorDelayTimer);
          setLiveStatus("Checking syntax…");
          const expectedId = reqId;
          errorDelayTimer = setTimeout(function () {
            if (expectedId === reqId) showError(msg.error);
          }, ERROR_GRACE_MS - sinceTyped);
        } else {
          showError(msg.error);
        }
      }
    };
    worker.onerror = function (err) {
      setLiveStatus("WASM engine unavailable: " + (err.message || err));
    };
    setLiveStatus("Loading query engine…");
    worker.postMessage({ type: "init", wasmUrl, kbUrl });
    return worker;
  }

  function dispatchWasm(q, immediateError) {
    if (immediateError) lastTypedAt = 0;
    const w = startWorker();
    if (!workerReady) {
      pendingQuery = q;
      findPanel.hidden = true;
      queryPanel.hidden = false;
      queryStatus.textContent = "Loading query engine…";
      setLiveStatus("Loading query engine…");
      return;
    }
    reqId += 1;
    setLiveStatus("Solving…");
    w.postMessage({
      type: "run",
      id: reqId,
      query: q,
      maxDepth: parseInt(depthInput.value, 10) || 2,
      maxNodes: 256,
      sweepAxioms: sweepInput.checked,
      maxWitnesses: 200,
      includePartial: true,
    });
  }

  function syncUrl(q) {
    try {
      const u = new URL(window.location.href);
      if (q) u.searchParams.set("q", q);
      else u.searchParams.delete("q");
      u.hash = "";
      window.history.replaceState(null, "", u.toString());
    } catch (_) {}
  }

  function renderEmptyState() {
    reqId += 1;
    clearTimeout(debounceTimer);
    clearTimeout(errorDelayTimer);
    pendingQuery = null;
    findPanel.hidden = false;
    queryPanel.hidden = true;
    findStatus.textContent = "Pick properties on the left or type any query above.";
    findResults.innerHTML =
      "<p>Simple property combinations match the catalogue instantaneously; adding cardinals, relations, constructions, quantifiers, or axioms evaluates automatically in the query engine.</p>";
    setLiveStatus(workerReady ? "Ready" : "Loading query engine…");
  }

  function evaluateCurrent(opts) {
    opts = opts || {};
    const q = input.value.trim();
    const info = analyzeQuery(input.value);
    renderBuilder(info);
    syncUrl(q);

    if (info.isEmpty) {
      renderEmptyState();
      return;
    }

    // Show an instant TBX_GRID preview while WASM initializes; once WASM is ready, run every query
    // through the unified query engine so equivalent formulations (e.g. `~finite(x)` vs `size(x) >= aleph_0`)
    // always produce identical examples, conditional examples, possible matches, and open-problem impact.
    if (!workerReady && info.isPureGridExists && renderGridAnswer(info)) {
      pendingQuery = q;
      startWorker();
      return;
    }

    clearTimeout(debounceTimer);
    clearTimeout(errorDelayTimer);
    if (opts.immediate) {
      dispatchWasm(q, true);
    } else {
      setLiveStatus("Updating…");
      debounceTimer = setTimeout(function () {
        dispatchWasm(q, false);
      }, TYPING_DEBOUNCE_MS);
    }
  }

  // ---------- Event wiring ----------

  if (form) {
    form.addEventListener("submit", function (ev) {
      ev.preventDefault();
      evaluateCurrent({ immediate: true });
    });
  }

  input.addEventListener("input", function () {
    lastTypedAt = Date.now();
    evaluateCurrent({ immediate: false });
  });

  input.addEventListener("blur", function () {
    // If user leaves the input box, show any pending syntax error immediately.
    if (errorDelayTimer) {
      clearTimeout(errorDelayTimer);
      errorDelayTimer = null;
      evaluateCurrent({ immediate: true });
    }
  });

  input.addEventListener("keydown", function (ev) {
    if ((ev.ctrlKey || ev.metaKey) && ev.key === "Enter") {
      ev.preventDefault();
      evaluateCurrent({ immediate: true });
    }
  });

  depthInput.addEventListener("change", function () {
    if (input.value.trim()) evaluateCurrent({ immediate: true });
  });

  sweepInput.addEventListener("change", function () {
    if (input.value.trim()) evaluateCurrent({ immediate: true });
  });

  if (clearBtn) {
    clearBtn.addEventListener("click", function () {
      input.value = "";
      if (searchInput) searchInput.value = "";
      evaluateCurrent({ immediate: true });
      input.focus();
    });
  }

  if (searchInput) {
    searchInput.addEventListener("input", function () {
      renderBuilder(analyzeQuery(input.value));
    });
  }

  if (jumpBtn) {
    jumpBtn.addEventListener("click", function () {
      if (!queryPanel.hidden && queryStatus) queryStatus.focus();
      else if (findStatus) findStatus.focus();
    });
  }

  if (finderBox) {
    finderBox.addEventListener("click", function (ev) {
      const btn = ev.target.closest("button");
      if (!btn) return;
      const d = btn.dataset;
      if (d.var) {
        activeVar = d.var;
        renderBuilder(analyzeQuery(input.value));
        return;
      }
      if (d.removeProp) {
        input.value = applyPropertyEdit(input.value, activeVar, d.removeProp, null);
        evaluateCurrent({ immediate: true });
        return;
      }
      if (d.propYes || d.propNo) {
        const pid = d.propYes || d.propNo;
        const desired = !!d.propYes;
        const info = analyzeQuery(input.value);
        const curPins = currentVarPins(info);
        // Clicking the already-active Has/Lacks button toggles it off cleanly.
        const nextVal = curPins.get(pid) === desired ? null : desired;
        input.value = applyPropertyEdit(input.value, activeVar, pid, nextVal);
        if (searchInput && searchInput.value) {
          searchInput.value = "";
        }
        evaluateCurrent({ immediate: true });
      }
    });
  }

  document.querySelectorAll(".query-example").forEach(function (btn) {
    btn.addEventListener("click", function () {
      input.value = btn.dataset.query || btn.textContent;
      form.scrollIntoView({ behavior: "smooth", block: "nearest" });
      evaluateCurrent({ immediate: true });
    });
  });

  // ---------- Initial load (supports ?q=... and legacy #prop=1&prop2=0 hashes) ----------

  function initFromPage() {
    registerGridData();
    const urlQ = new URLSearchParams(window.location.search).get("q");
    if (urlQ && urlQ.trim()) {
      input.value = urlQ.trim();
    } else if (window.location.hash && window.location.hash.length > 1) {
      const hp = new URLSearchParams(window.location.hash.slice(1));
      const parts = [];
      hp.forEach(function (v, id) {
        if (v === "1" || v === "0") {
          parts.push((v === "1" ? "" : "~") + id + "(x)");
        }
      });
      if (parts.length) {
        input.value = "exists(x, " + parts.join(" & ") + ")";
      }
    }
    evaluateCurrent({ immediate: true });
    startWorker();
  }

  if (window.TBX_GRID) {
    initFromPage();
  } else {
    window.addEventListener("load", initFromPage);
  }
})();
