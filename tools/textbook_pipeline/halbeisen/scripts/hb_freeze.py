#!/usr/bin/env python3
"""Statement snapshots of the Halbeisen tree, without git (agents may run `diff`; they never run git).

  hb_freeze.py snapshot [--chapter N]   record every declaration's statement into status/freeze/snapshot.json
                                        (run by the coordinator at the statement-freeze commit)
  hb_freeze.py diff FILE                compare FILE's statements with the snapshot; exit 1 on any change
  hb_freeze.py diff --all               the same for every snapshotted file
  hb_freeze.py accept FILE [FILE…]      re-snapshot the files after a logged, reviewed statement change; a file that no
                                        longer exists is recorded as removed (empty: nothing frozen in it any more)

A statement is the declaration header up to `:=`, `where` or the first `|`, with whitespace normalised and
binder underscores ignored (the same normalisation as scripts/audit.py). Proof bodies are ignored.
"""
from __future__ import annotations

import argparse
import json
import pathlib
import re
import sys

from hb_common import HAL, LT, STATUS, mask_comments, nn

SNAP = STATUS / "freeze" / "snapshot.json"
DECL = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+)?(?:protected\s+)?"
                  r"(theorem|lemma|def|abbrev|structure|class|instance|inductive)\s+(\S+)(.*?)(?=:=|\bwhere\b|\n\s*\|)",
                  re.M | re.S)


def norm(sig: str) -> str:
    return re.sub(r"(?<![\w.])_(?=[^\W\d_]|\w*')", "", " ".join(sig.split()))


def decls(path: pathlib.Path) -> dict[str, str]:
    # Comments masked with nesting respected (a non-greedy /-.*?-/ stops at a nested comment's end and lets
    # docstring prose through as a "declaration").
    text = mask_comments(path.read_text())
    out = {}
    for m in DECL.finditer(text):   # `private` declarations do not match (the pattern starts at the keyword)
        out[m.group(2)] = norm(m.group(1) + " " + m.group(3))
    return out


def key(path: pathlib.Path) -> str:
    return path.resolve().relative_to(LT).as_posix()


def files(ch: int | None) -> list[pathlib.Path]:
    if ch is None:
        return sorted(p for p in HAL.rglob("*.lean"))
    gl = set((HAL / "Glossary").rglob(f"Ch{nn(ch)}*.lean")) | set((HAL / "Glossary" / f"Ch{nn(ch)}").rglob("*.lean"))
    return sorted((HAL / f"Ch{nn(ch)}").glob("*.lean")) + sorted(gl)   # Glossary/ChNN/*.lean: split glossary parts


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("snapshot"); s.add_argument("--chapter", type=int)
    d = sub.add_parser("diff"); d.add_argument("file", nargs="?"); d.add_argument("--all", action="store_true")
    c = sub.add_parser("accept"); c.add_argument("files", nargs="+", metavar="FILE")
    a = ap.parse_args()
    snap = json.loads(SNAP.read_text()) if SNAP.exists() else {}
    if a.cmd == "snapshot":
        for p in files(a.chapter):
            snap[key(p)] = decls(p)
        SNAP.parent.mkdir(parents=True, exist_ok=True)
        SNAP.write_text(json.dumps(snap, indent=1, ensure_ascii=False))
        print(f"snapshot: {len(snap)} files")
        return 0
    if a.cmd == "accept":
        for f in a.files:
            p = pathlib.Path(f)
            gone = not p.exists()
            snap[key(p)] = {} if gone else decls(p)
            print(f"accepted {key(p)}" + (" (file removed: recorded as empty)" if gone else ""))
        SNAP.parent.mkdir(parents=True, exist_ok=True)
        SNAP.write_text(json.dumps(snap, indent=1, ensure_ascii=False))
        return 0
    targets = [LT / k for k in snap] if a.all else [pathlib.Path(a.file)]
    bad = 0
    for p in targets:
        k = key(p)
        if k not in snap:
            print(f"{k}: not in the snapshot (no frozen statements)")
            continue
        now = decls(p) if p.exists() else {}
        for name, sig in snap[k].items():
            if name not in now:
                print(f"MISSING {k}: {name}"); bad += 1
            elif now[name] != sig:
                print(f"CHANGED {k}: {name}\n  frozen: {sig}\n  now:    {now[name]}"); bad += 1
    print("FREEZE OK" if not bad else f"FREEZE FAIL: {bad} statement(s) changed or missing")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
