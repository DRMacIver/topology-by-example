#!/usr/bin/env python3
"""Cheap, Lake-free staleness test for the Halbeisen imports of one file (used by check.sh).

  freshness.py check FILE   print the file's direct `Halbeisen.*` imports (one per line);
                            exit 0 if every module in their transitive closure is certainly
                            up to date, 1 if any may be stale (then check.sh asks Lake).
  freshness.py stamp FILE T0
                            after a successful `lake build` of those imports that started at time
                            T0 (ns since epoch): record the closure as built at T0 (per-module stamp
                            mtimes T0, T0+1, ... deps first), so an edit made during the build
                            still counts as newer.

Make-style rule: module M is fresh iff its .olean exists, built(M) > mtime(source of M), and for
every Halbeisen import N of M, N is fresh and built(N) <= built(M); built(M) = max(mtime of
M.olean, mtime of M's stamp). Lake decides by content hashes; this rule only errs towards "stale"
(e.g. a source rewritten with identical content), and stale just means Lake is consulted.
"""
import os, re, sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
BUILD = HERE.parent / "build"
SRC = (BUILD / "../../../lean/Textbooks").resolve()
OLEAN = BUILD / ".lake/build/lib/lean"
STAMPS = BUILD / ".lake/halbeisen-stamps"
IMPORT = re.compile(r"^\s*(?:(?:public|private)\s+)?(?:meta\s+)?import\s+(.*)$")


def imports(path):
    out = []
    try:
        text = path.read_text(errors="replace")
    except FileNotFoundError:
        return None
    for line in text.splitlines():
        m = IMPORT.match(line)
        if m:
            out += [w for w in m.group(1).split() if w == "Halbeisen" or w.startswith("Halbeisen.")]
    return out


def src_of(mod):
    return SRC / (mod.replace(".", "/") + ".lean")


def mtime(p):
    try:
        return p.stat().st_mtime_ns
    except FileNotFoundError:
        return None


def built(mod):
    o = mtime(OLEAN / (mod.replace(".", "/") + ".olean"))
    if o is None:
        return None
    s = mtime(STAMPS / mod)
    return max(o, s or 0)


def closure(direct):
    order, seen = [], set()

    def visit(mod, depth=0):
        if mod in seen or depth > 10000:
            return
        seen.add(mod)
        for n in imports(src_of(mod)) or []:
            visit(n, depth + 1)
        order.append(mod)  # post-order: deps first

    for m in direct:
        visit(m)
    return order


def fresh(order):
    for mod in order:
        b, s = built(mod), mtime(src_of(mod))
        if b is None or s is None or s >= b:
            return False
        for n in imports(src_of(mod)) or []:
            bn = built(n)
            if bn is None or bn > b:
                return False
    return True


def main():
    cmd, f = sys.argv[1], Path(sys.argv[2])
    direct = sorted(set(imports(f) or []))
    order = closure(direct)
    if cmd == "check":
        print("\n".join(direct))
        sys.exit(0 if fresh(order) else 1)
    elif cmd == "stamp":
        t0 = int(sys.argv[3])
        STAMPS.mkdir(parents=True, exist_ok=True)
        for i, mod in enumerate(order):
            p = STAMPS / mod
            p.touch()
            os.utime(p, ns=(t0 + i, t0 + i))
    else:
        sys.exit(f"unknown command {cmd}")


if __name__ == "__main__":
    main()
