"""Cross-check archived result tables with the standard library only."""
import ast
import csv
import json
import subprocess
import sys
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
CAPS = ROOT / "replay/caps"
DIV = ROOT / "replay/diversity"
ROUNDS = ROOT / "shadow/rounds"


def rows(path):
    with path.open(newline="", encoding="utf8") as f:
        return list(csv.DictReader(f))


def recompute(directory, script, inputs, output):
    with TemporaryDirectory() as tmp:
        for name in inputs:
            (Path(tmp) / name).write_bytes((directory / name).read_bytes())
        subprocess.run([sys.executable, directory / script], cwd=tmp, check=True)
        assert rows(Path(tmp) / output) == rows(directory / output), output


def main():
    for source in ROOT.rglob("*.py"):
        ast.parse(source.read_text(), filename=str(source))
    for path in ROOT.rglob("*.json"):
        json.loads(path.read_text())
    recompute(CAPS, "stats.py", ["0raw.csv", "1raw.csv", "2size.csv"], "comparison.csv")
    inputs = [p.name for p in DIV.glob("*.csv")
              if p.name.endswith(("out.csv", "extra.csv", "extended.csv"))]
    recompute(DIV, "summary.py", inputs, "means.csv")
    assert len(rows(DIV / "means.csv")) == 874
    assert len(rows(CAPS / "comparison.csv")) == 77
    audit = rows(CAPS / "audit.csv")
    assert len({r["index"] for r in audit}) == len(audit) == 100
    assert Counter(r["rating"] for r in audit) == {"T": 6, "A": 4, "-": 90}
    assert sorted(Counter((r["threshold"], r["cap"]) for r in audit).values()) == [20] * 5
    trial = rows(CAPS / "candidates.csv")
    ids = {r["reserve_index"] for r in trial}
    assert len(trial) == len(ids) == len({r["query"] for r in trial}) == 10000
    assert ids.isdisjoint(r["index"] for r in audit if r["rating"] != "-")
    assert all(int(r["maximum_compatible_coverage"]) * 100 < 95 * 313 for r in trial)
    for i in range(1, 5):
        assert max(Counter(r[f"bucket{i}"] for r in trial).values()) <= 10
    for name in ("0size", "1size", "2size"):
        runs = rows(CAPS / (name + ".csv"))
        assert len({(r["seed"], r["threshold"], r["cap"]) for r in runs}) == 385
        for r in runs:
            assert int(r["cap"]) <= 0 or int(r["maxbucket"]) <= int(r["cap"])
    effort = rows(ROUNDS / "effort.csv")
    assert Counter(r["effort"] for r in effort) == {"T": 24, "A": 20, "-": 56}
    n = 11074
    for r in rows(ROUNDS / "changes.csv"):
        assert int(r["before"]) == n
        n += sum(int(r[k]) for k in ("new", "other"))
        n -= sum(int(r[k]) for k in ("yes", "no", "compat"))
        assert n == int(r["after"])
    assert n == 15112
    print("Archived summaries, counts and candidate constraints agree.")


if __name__ == "__main__":
    main()
