#!/usr/bin/env python3
"""Check the imports of the umbrella modules of the Halbeisen tree (DECISIONS F3).

  lean/Textbooks/Halbeisen.lean            library root: imports Halbeisen.Glossary and every chapter umbrella
  lean/Textbooks/Halbeisen/Glossary.lean   imports Basic and every Glossary/ChNN.lean
  lean/Textbooks/Halbeisen/Glossary/ChNN.lean   only for a split glossary (Glossary/ChNN/PartK.lean exist):
                                           imports the parts in order (DECISIONS F2)
  lean/Textbooks/Halbeisen/ChNN.lean       imports every item file of the chapter, in book order

Only files that exist are imported. Usage: hb_wire.py [--check]  (--check: exit 1 if an umbrella is stale).
"""
from __future__ import annotations

import argparse
import re
import sys

from hb_common import HAL, LT, lean_rel, load_items, module_of, nn

def glossary_parts_present() -> dict[int, list[str]]:
    """{chapter: [part modules in part order]} for every Glossary/ChNN/ directory holding PartK.lean files."""
    out = {}
    for d in sorted((HAL / "Glossary").glob("Ch[0-9][0-9]")) if (HAL / "Glossary").is_dir() else []:
        ks = sorted(int(m.group(1)) for p in d.glob("Part*.lean") if (m := re.fullmatch(r"Part(\d+)", p.stem)))
        if d.is_dir() and ks:
            out[int(d.name[2:])] = [f"Halbeisen.Glossary.{d.name}.Part{k}" for k in ks]
    return out


def chapter_imports(ch: int) -> list[str]:
    d = HAL / f"Ch{nn(ch)}"
    if not d.is_dir():
        return []
    present = {p.relative_to(LT).as_posix() for p in d.glob("*.lean")}
    ordered = []
    for it in load_items(ch):
        rel = lean_rel(it["id"], ch)
        if rel in present:
            ordered.append(rel)
            present.discard(rel)
    ordered += sorted(present)          # files not (or no longer) in the item list: still imported, reported
    return [module_of(r) for r in ordered]


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    ap.parse_args()
    files: dict = {}
    gl = []
    if (HAL / "Glossary" / "Basic.lean").exists():
        gl.append("Halbeisen.Glossary.Basic")
    chs = sorted(int(p.stem[2:]) for p in (HAL / "Glossary").glob("Ch[0-9][0-9].lean")) if (HAL / "Glossary").is_dir() else []
    for c, parts in glossary_parts_present().items():
        files[HAL / "Glossary" / f"Ch{nn(c)}.lean"] = parts
        if c not in chs:
            chs = sorted(chs + [c])
    gl += [f"Halbeisen.Glossary.Ch{nn(c)}" for c in chs]
    files[HAL / "Glossary.lean"] = gl
    root = ["Halbeisen.Glossary"]
    for d in sorted(HAL.glob("Ch[0-9][0-9]")):
        ch = int(d.name[2:])
        imps = chapter_imports(ch)
        if imps:
            files[HAL / f"Ch{nn(ch)}.lean"] = imps
            root.append(f"Halbeisen.Ch{nn(ch)}")
    files[LT / "Halbeisen.lean"] = root
    failed = False
    for path, expected in files.items():
        text = path.read_text() if path.is_file() else ""
        actual = re.findall(r"^(?:public\s+)?import\s+(\S+)", text, re.M)
        if actual != expected:
            print(f"{path.relative_to(LT)} should import {expected}")
            failed = True
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
