/* Web Worker hosting the Rust/WASM Topological Space Query Engine.
 * Loads `wasm/tbe_query_wasm.js` + `query-kb.json` once, sends lightweight
 * human-readable metadata (space/theorem/axiom names & URLs) to the UI, and
 * answers queries off the main thread.
 * Licence: Apache-2.0.
 */
"use strict";

let engine = null;
let meta = null;
let initPromise = null;

function buildMeta(kb) {
  const spaces = Object.create(null);
  for (const s of kb.spaces || []) {
    spaces[s.id] = {
      name: s.name || s.id,
      href: s.family ? ("families/" + s.family + ".html#m-" + s.id) : ("spaces/" + s.id + ".html"),
      family: s.family || null,
    };
  }
  const theorems = Object.create(null);
  for (const t of kb.implications || []) {
    theorems[t.id] = { name: t.name || t.id, href: "theorems/" + t.id + ".html" };
  }
  for (const t of kb.transfers || []) {
    theorems[t.id] = { name: t.name || t.id, href: "theorems/" + t.id + ".html" };
  }
  const axioms = Object.create(null);
  for (const a of kb.axioms || []) {
    axioms[a.id] = {
      name: a.name || a.id,
      negation: a.negation || ("not " + (a.name || a.id)),
      href: "axioms/" + a.id + ".html",
    };
  }
  const properties = Object.create(null);
  for (const p of kb.properties || []) {
    properties[p.id] = {
      name: p.name || p.id,
      aliases: p.aliases || [],
      href: "properties/" + p.id + ".html",
    };
  }
  const syntheticOps = new Set(["compact-open-function-space", "vietoris-hyperspace", "subcontinua-hyperspace"]);
  const operators = Object.create(null);
  for (const o of kb.operators || []) {
    if (o.stub || syntheticOps.has(o.id)) continue;
    operators[o.id] = {
      name: o.name || o.id,
      href: "constructions/" + o.id + ".html",
    };
  }
  const families = Object.create(null);
  for (const f of kb.families || []) {
    families[f.id] = {
      name: f.name || f.id,
      href: "families/" + f.id + ".html",
    };
  }
  return { spaces, theorems, axioms, properties, operators, families };
}

async function ensureInit(wasmUrl, kbUrl) {
  if (engine) return engine;
  if (!initPromise) {
    initPromise = (async () => {
      const mod = await import(wasmUrl);
      await mod.default();
      const resp = await fetch(kbUrl);
      if (!resp.ok) {
        throw new Error("Failed to load knowledge base (" + resp.status + ")");
      }
      const kbText = await resp.text();
      try {
        meta = buildMeta(JSON.parse(kbText));
      } catch (_) {
        meta = { spaces: {}, theorems: {}, axioms: {} };
      }
      engine = new mod.WasmQueryEngine(kbText);
      return engine;
    })();
  }
  return initPromise;
}

self.onmessage = async function (ev) {
  const msg = ev.data || {};
  try {
    if (msg.type === "init") {
      await ensureInit(msg.wasmUrl, msg.kbUrl);
      self.postMessage({ type: "ready", meta });
      return;
    }
    if (msg.type === "run") {
      const eng = await ensureInit(msg.wasmUrl, msg.kbUrl);
      const t0 = performance.now();
      const raw = eng.run(
        msg.query || "",
        msg.maxDepth ?? 2,
        msg.maxNodes ?? 256,
        msg.sweepAxioms !== false,
        msg.timeoutMs ?? 1000,
        msg.maxWitnesses ?? undefined,
        msg.includePartial ?? false
      );
      const elapsedMs = performance.now() - t0;
      self.postMessage({
        type: "result",
        id: msg.id,
        result: JSON.parse(raw),
        elapsedMs,
      });
    }
  } catch (err) {
    self.postMessage({
      type: "error",
      id: msg.id,
      error: String(err && err.message ? err.message : err),
    });
  }
};
