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
const { decideCombination } = require(process.argv[1]);
const models = JSON.parse(require("fs").readFileSync(0, "utf8"));
const out = {};
for (const [key, m] of Object.entries(models)) {
  out[key] = {};
  for (let r = 0; r < 2 ** m.n; r++) {
    let code = "";
    for (let i = 0; i < m.n; i++) code += (r >> i) & 1 ? "1" : "0";
    out[key][code] = decideCombination(m, code);
  }
}
process.stdout.write(JSON.stringify(out));
"""


def node() -> str | None:
    return shutil.which("node")


def decide_in_node(models: dict[str, dict]) -> dict[str, dict[str, dict]]:
    """For each model (a study's computed-mode decide data, by any key), the browser's decision for
    every combination, by its code."""
    exe = node()
    if exe is None:
        raise RuntimeError("node is not available")
    proc = subprocess.run([exe, "-e", _HARNESS, str(SITE_JS)], input=json.dumps(models), capture_output=True,
                          text=True, check=False, timeout=120)
    if proc.returncode != 0:
        raise RuntimeError(f"node failed: {proc.stderr}")
    return json.loads(proc.stdout)
