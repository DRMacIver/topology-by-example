"""Run the browser's decision procedure (``static/site.js``, ``decideCombination``) with Node, so
that the tests can check it against the package's ``decide`` on every combination of a study.

Only the tests use this; the site itself never runs Node."""

from __future__ import annotations

import atexit
import json
import os
import shutil
import subprocess
import threading
from pathlib import Path
from typing import Any

SITE_JS = Path(__file__).parent / "static" / "site.js"

_SERVER_SCRIPT = r"""
const fs = require("fs");
const readline = require("readline");
const site = require(process.argv[1]);

const handlers = {
  decide({ models, rows, html }) {
    const out = {};
    for (const [key, m] of Object.entries(models)) {
      out[key] = {};
      let codes = rows && rows[key];
      if (!codes && m.mode === "sparse") {
        codes = Object.keys(m.answers);
        for (let r = 0; r <= codes.length && r < 2 ** m.n; r++) {
          const code = Array.from({length: m.n}, (_, i) => Math.floor(r / 2 ** i) % 2 ? "1" : "0").join("");
          if (!(code in m.answers)) { codes = codes.concat([code]); break; }
        }
      }
      if (!codes) {
        if (m.n > 20) throw new Error("Large models require explicit query rows");
        codes = Array.from({length: 2 ** m.n}, (_, r) => Array.from({length: m.n}, (_, i) => Math.floor(r / 2 ** i) % 2 ? "1" : "0").join(""));
      }
      for (const code of codes) {
        const d = site.decideCombination(m, code);
        out[key][code] = html ? site.decisionHtml(m, d, code) : d;
      }
    }
    return out;
  },
  grid_rows({ cases }) {
    return cases.map(c => site.gridRowMatches(c.text, c.codes, c.query, c.conds));
  },
  grid_views({ data, states }) {
    return states.map(st => {
      const v = site.computeGridView(data, st);
      return {
        cols: v.cols,
        pins: v.pins,
        determined: v.determined,
        contradiction: v.contradiction,
        mode: v.mode,
        matchedSpaces: v.matchedSpaces,
        omittedUnknown: v.omittedUnknown,
        totalSpaces: v.totalSpaces,
        rows: v.rows.map(r => ({
          key: r.key,
          space: r.space.i,
          others: r.others.map(o => o.i),
        })),
      };
    });
  },
  grid_reorder({ cases }) {
    return cases.map(c => site.reorderGridItems(c.items, c.from, c.to, c.after));
  },
  grid_determined({ data, cases }) {
    return cases.map(pins => site.computeDeterminedByPins(data, pins));
  },
  grid_suggestions({ data, cases }) {
    return cases.map(c => site.suggestGridProperties(data, c.state, c.limit));
  },
  grid_determined_and_suggestions({ data, dataJsPath, detCases, sugCases }) {
    if (!data && dataJsPath) {
      const raw = fs.readFileSync(dataJsPath, "utf8");
      const eq = raw.indexOf("=");
      data = JSON.parse(raw.slice(eq + 1, raw.lastIndexOf(";")));
    }
    return {
      determined: detCases.map(pins => site.computeDeterminedByPins(data, pins)),
      suggestions: sugCases.map(c => site.suggestGridProperties(data, c.state, c.limit)),
    };
  },
  glossary({ entries, queries }) {
    return queries.map(opts => ({
      names: site.filterGlossaryEntries(entries, opts).map(e => e.n),
      counts: site.glossaryFacetCounts(entries, opts),
    }));
  },
};

const rl = readline.createInterface({ input: process.stdin, crlfDelay: Infinity });
rl.on("line", (line) => {
  if (!line) return;
  try {
    const req = JSON.parse(line);
    const result = handlers[req.op](req.payload);
    process.stdout.write(JSON.stringify({ ok: true, result }) + "\n");
  } catch (err) {
    process.stdout.write(JSON.stringify({ ok: false, error: String(err && err.stack ? err.stack : err) }) + "\n");
  }
});
"""


class _NodeWorker:
    """Persistent Node process hosting ``site.js`` across calls in one Python process."""

    def __init__(self) -> None:
        self._lock = threading.Lock()
        self._proc: subprocess.Popen[str] | None = None
        self._pid: int | None = None
        self._exe: str | None = None

    def _stop(self) -> None:
        proc = self._proc
        self._proc = None
        self._pid = None
        if proc is not None:
            try:
                if proc.stdin is not None:
                    proc.stdin.close()
                proc.wait(timeout=2)
            except Exception:  # noqa: BLE001
                try:
                    proc.kill()
                except Exception:  # noqa: BLE001
                    pass

    def call(self, op: str, payload: Any) -> Any:
        exe = node()
        if exe is None:
            raise RuntimeError("node is not available")
        with self._lock:
            cur_pid = os.getpid()
            if (
                self._proc is None
                or self._proc.poll() is not None
                or self._pid != cur_pid
                or self._exe != exe
            ):
                if self._pid == cur_pid:
                    self._stop()
                self._proc = subprocess.Popen(
                    [exe, "-e", _SERVER_SCRIPT, str(SITE_JS)],
                    stdin=subprocess.PIPE,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.PIPE,
                    text=True,
                    bufsize=1,
                )
                self._pid = cur_pid
                self._exe = exe
            assert self._proc.stdin is not None and self._proc.stdout is not None
            self._proc.stdin.write(json.dumps({"op": op, "payload": payload}) + "\n")
            self._proc.stdin.flush()
            line = self._proc.stdout.readline()
            if not line:
                err = self._proc.stderr.read() if self._proc.stderr is not None else ""
                self._stop()
                raise RuntimeError(f"node failed: {err}")
            resp = json.loads(line)
            if not resp.get("ok"):
                raise RuntimeError(f"node failed: {resp.get('error', 'unknown error')}")
            return resp["result"]


_WORKER = _NodeWorker()
atexit.register(_WORKER._stop)


def grid_rows_in_node(cases: list[dict]) -> list[bool]:
    """The grid page's row filter (``gridRowMatches``) on each case ``{text, codes, query, conds}``."""
    return _WORKER.call("grid_rows", {"cases": cases})


def grid_views_in_node(data: dict, states: list[dict]) -> list[dict]:
    """The dynamic grid's view builder (``computeGridView``) on ``data`` for each state in ``states``."""
    return _WORKER.call("grid_views", {"data": data, "states": states})


def grid_reorder_in_node(cases: list[dict]) -> list[list[int]]:
    """The dynamic grid's column/label reorder helper (``reorderGridItems``) on each case."""
    return _WORKER.call("grid_reorder", {"cases": cases})


def grid_determined_in_node(data: dict, cases: list) -> list[dict]:
    """The dynamic grid's pin-deduction helper (``computeDeterminedByPins``) on each pin list."""
    return _WORKER.call("grid_determined", {"data": data, "cases": cases})


def grid_suggestions_in_node(data: dict, cases: list[dict]) -> list[list[dict]]:
    """The dynamic grid's property suggester (``suggestGridProperties``) on each ``{state, limit}``."""
    return _WORKER.call("grid_suggestions", {"data": data, "cases": cases})


def grid_determined_and_suggestions_in_node(
    data: dict | None,
    det_cases: list,
    sug_cases: list[dict],
    *,
    data_js_path: Path | str | None = None,
) -> tuple[list[dict], list[list[dict]]]:
    """Run both ``computeDeterminedByPins`` and ``suggestGridProperties`` in a single Node round-trip
    so ``grid-data.js`` is serialized and parsed only once (or read directly from ``data_js_path``)."""
    payload: dict[str, Any] = {"detCases": det_cases, "sugCases": sug_cases}
    if data_js_path is not None:
        payload["dataJsPath"] = str(data_js_path)
    else:
        payload["data"] = data
    res = _WORKER.call("grid_determined_and_suggestions", payload)
    return res["determined"], res["suggestions"]


def glossary_filter_in_node(entries: list[dict], queries: list[dict]) -> list[dict]:
    """The glossary page's faceted search helpers (``filterGlossaryEntries`` and
    ``glossaryFacetCounts``) run in Node on ``entries`` for each query dict."""
    return _WORKER.call("glossary", {"entries": entries, "queries": queries})


def node() -> str | None:
    return shutil.which("node")


def decide_in_node(models: dict[str, dict], html: bool = False, *, rows: dict[str, list[str]] | None = None) -> dict[str, dict[str, dict]]:
    """For each model (a study's computed-mode decide data, by any key), the browser's decision for
    every combination, by its code (with ``html``, the displayed answer). Sparse models
    default to their candidates plus one complement query. ``rows`` supplies explicit
    queries; large dense models require it rather than silently scanning the cube."""
    return _WORKER.call("decide", {"models": models, "rows": rows, "html": html})
