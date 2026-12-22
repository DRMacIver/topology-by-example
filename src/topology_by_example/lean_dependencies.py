"""Map local Lean imports and replay recent first-parent changes against the graph.

Run from the repository root. Use --dot PATH for Graphviz or --csv PATH for
the complete ranking. The scores count potentially invalidated modules, not
seconds. Each commit counts once per module even if several imports changed.
"""
from __future__ import annotations

import argparse
import csv
import re
import subprocess
from collections import defaultdict
from pathlib import Path

ROOT = "TopologyByExample"
PROBLEMS = ROOT + ".OpenProblems"
IMPORT = re.compile(
    r"^(?:(?:public|meta|private)\s+)*import\s+(?:all\s+)?(TopologyByExample(?:\.\w+)*)\b"
)


def header_lines(source, chunk=4096):
    """The lines of ``source`` as ``source.splitlines()`` gives them, split a piece at a time
    (each piece ends at a line feed, so the lines are the same): a reader of the header stops
    after the imports, without splitting the thousands of lines below them."""
    start = 0
    while start < len(source):
        end = source.find("\n", start + chunk)
        if end < 0:
            yield from source[start:].splitlines()
            return
        yield from source[start:end + 1].splitlines()
        start = end + 1


def imports(source):
    """Read local imports from the header, skipping nested Lean comments."""
    depth = 0
    for line in header_lines(source):
        code = []
        for part in re.split(r"(/-|-/|--)", line):
            if part == "/-":
                depth += 1
            elif part == "-/" and depth:
                depth -= 1
            elif not depth:
                if part == "--":
                    break
                code.append(part)
        line = "".join(code).strip()
        if not line or line in {"module", "prelude"}:
            continue
        if match := IMPORT.match(line):
            yield match[1]
        elif not re.search(r"\bimport\b", line):
            return


def graph(lean=Path("lean")):
    try:
        from ._query import scan_lean_dir_imports as _native_scan
    except ImportError:
        _native_scan = None
    if _native_scan is not None:
        edges = {}
        root_file = lean / f"{ROOT}.lean"
        if root_file.is_file():
            edges[ROOT] = set(imports(root_file.read_text()))
        sub_root = lean / ROOT
        if sub_root.is_dir():
            prefix = ROOT + "."
            for rel, imps in _native_scan(str(sub_root), [], ["Wip"]):
                mod = ROOT + "." + rel.removesuffix(".lean").replace("/", ".")
                edges[mod] = {imp for imp in imps if imp == ROOT or imp.startswith(prefix)}
        return edges
    files = [lean / f"{ROOT}.lean", *(lean / ROOT).rglob("*.lean")]
    return {
        ".".join(p.relative_to(lean).with_suffix("").parts): set(imports(p.read_text()))
        for p in files if "Wip" not in p.parts
    }


def closure(edges, starts):
    pending = list(starts)
    seen = set()
    while pending:
        m = pending.pop()
        if m not in seen:
            seen.add(m)
            pending.extend(edges.get(m, ()))
    return seen


def history(count):
    log = subprocess.check_output([
        "git", "log", "--first-parent", "--diff-merges=first-parent", "--no-renames",
        f"-{count}", "--format=commit:%h", "--name-only", "--", "lean/TopologyByExample",
        "lean/TopologyByExample.lean",
    ], text=True)
    for commit in log.split("commit:")[1:]:
        yield {".".join(Path(p).with_suffix("").parts[1:])
               for p in commit.splitlines()[1:] if p.endswith(".lean")}


def rank(edges, changes):
    """Rank by affected commits times downstream modules. Scores overlap across paths."""
    reverse = defaultdict(set)
    for m, deps in edges.items():
        for dep in deps:
            reverse[dep].add(m)
    touched = defaultdict(int)
    affected = defaultdict(int)
    for commit in changes:
        for m in commit:
            touched[m] += 1
        for m in closure(reverse, commit):
            affected[m] += 1
    for m in edges:
        downstream = len(closure(reverse, [m])) - 1
        yield (affected[m] * downstream, m, touched[m], affected[m], downstream, len(edges[m]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--commits", type=int, default=100)
    parser.add_argument("--csv", type=Path)
    parser.add_argument("--dot", type=Path)
    args = parser.parse_args()
    edges = graph()
    rows = sorted(rank(edges, history(args.commits)), reverse=True)
    headings = ["exposure", "module", "edits", "invalidations", "downstream", "imports"]
    if args.csv:
        with args.csv.open("w", newline="") as f:
            csv.writer(f).writerows([headings, *rows])
    if args.dot:
        with args.dot.open("w") as f:
            print("digraph imports {", file=f)
            for m in sorted(edges):
                for dep in sorted(edges[m]):
                    print(f'  "{m}" -> "{dep}";', file=f)
            print("}", file=f)
    print(*headings)
    for row in rows[:20]:
        print(*row)


if __name__ == "__main__":
    main()
