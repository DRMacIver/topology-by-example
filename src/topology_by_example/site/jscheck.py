"""Run the browser's decision procedure (``static/site.js``, ``decideCombination``) with Node, so
that the tests can check it against the package's ``decide`` on every combination of a study.

Only the tests use this; the site itself never runs Node."""

from __future__ import annotations

import json
import shutil
import subprocess
from pathlib import Path

SITE_JS = Path(__file__).parent / "static" / "site.js"

_HARNESS = r"""
const { decideCombination, decisionHtml } = require(process.argv[1]);
const html = process.argv[2] === "html";
const models = JSON.parse(require("fs").readFileSync(0, "utf8"));
const out = {};
for (const [key, m] of Object.entries(models)) {
  out[key] = {};
  for (let r = 0; r < 2 ** m.n; r++) {
    let code = "";
    for (let i = 0; i < m.n; i++) code += (r >> i) & 1 ? "1" : "0";
    const d = decideCombination(m, code);
    out[key][code] = html ? decisionHtml(m, d, code) : d;
  }
}
process.stdout.write(JSON.stringify(out));
"""


_GRID_HARNESS = r"""
const { gridRowMatches } = require(process.argv[1]);
const cases = JSON.parse(require("fs").readFileSync(0, "utf8"));
process.stdout.write(JSON.stringify(cases.map(c => gridRowMatches(c.text, c.codes, c.query, c.conds))));
"""


def grid_rows_in_node(cases: list[dict]) -> list[bool]:
    """The grid page's row filter (``gridRowMatches``) on each case ``{text, codes, query, conds}``."""
    exe = node()
    if exe is None:
        raise RuntimeError("node is not available")
    proc = subprocess.run([exe, "-e", _GRID_HARNESS, str(SITE_JS)], input=json.dumps(cases), capture_output=True,
                          text=True, check=False, timeout=60)
    if proc.returncode != 0:
        raise RuntimeError(f"node failed: {proc.stderr}")
    return json.loads(proc.stdout)


def node() -> str | None:
    return shutil.which("node")


def decide_in_node(models: dict[str, dict], html: bool = False) -> dict[str, dict[str, dict]]:
    """For each model (a study's computed-mode decide data, by any key), the browser's decision for
    every combination, by its code (with ``html``, the answer the control shows for it instead)."""
    exe = node()
    if exe is None:
        raise RuntimeError("node is not available")
    proc = subprocess.run([exe, "-e", _HARNESS, str(SITE_JS), "html" if html else "decision"],
                          input=json.dumps(models), capture_output=True, text=True, check=False, timeout=120)
    if proc.returncode != 0:
        raise RuntimeError(f"node failed: {proc.stderr}")
    return json.loads(proc.stdout)
