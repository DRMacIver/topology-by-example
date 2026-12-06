#!/usr/bin/env python3
"""Split glossaries (DECISIONS F2): show a chapter's parts, and combine the parts' outputs.

  hb_glossary.py plan --chapter N [--part-max 40]   the parts (k, pages, ids, done) or "not split"
  hb_glossary.py combine --chapter N [--check]      after the last part's review: write
        glossary/chNN.md            one doc: every part's Conventions, Named objects and Summary merged under one
                                    heading each (tables merged), then every part's entries in part order
        glossary/chNN.dropped.json  the union of the parts' glossary/chNN.partK.dropped.json, each notion with its "part"
        status/glossary/chNN.json   a roll-up of the parts' status files (no review roll-up: hb_log.py reads the
                                    parts' chNN.partK.review.json directly)
      so that every consumer of a chapter glossary (statements work-list and prompts, hb_log, later chapters' glossary
      agents) sees the usual files. --check: exit 1 if a combined file is missing or stale, write nothing.
  The Lean umbrella Halbeisen/Glossary/ChNN.lean that imports the parts is written by hb_wire.py, not here.

A chapter is split when it has more than hb_common.GLOSSARY_SPLIT_ABOVE IN_SCOPE definition/notation items; the
parts come from hb_common.glossary_parts (layer pages in GLOSSARY_LAYERS). Files of part K: Lean
Halbeisen/Glossary/ChNN/PartK.lean (module Halbeisen.Glossary.ChNN.PartK), doc glossary/chNN.partK.md, dropped
conditions glossary/chNN.partK.dropped.json, status status/glossary/chNN.partK.json and .review.json.
"""
from __future__ import annotations

import argparse
import json
import re
import sys

from hb_common import DEF_KINDS, HAL, HB, STATUS, glossary_parts, load_items, nn, read_json

STANDARD = ["Conventions", "Named objects", "Summary"]


def chapter_parts(ch: int, part_max: int | None = None) -> list[dict]:
    defs = [it for it in load_items(ch) if it.get("kind") in DEF_KINDS and it.get("class") == "IN_SCOPE"]
    return glossary_parts(ch, defs, part_max)


def sections(md: str) -> tuple[str, list[tuple[str, str]]]:
    """(preamble, [(title, body)]) split at level-2 headings ("## ")."""
    chunks = re.split(r"(?m)^## +(.+?)\s*$", md)
    pre, rest = chunks[0], chunks[1:]
    return pre, [(rest[i].strip(), rest[i + 1].strip("\n")) for i in range(0, len(rest), 2)]


def merge_table(bodies: list[str]) -> str:
    """Concatenate markdown bodies; when a later body starts its table with the same header as the first table seen,
    drop that header and its separator line so the rows form one table."""
    out: list[str] = []
    header = None
    for body in bodies:
        lines = body.splitlines()
        i = 0
        while i < len(lines):
            line = lines[i]
            is_head = line.lstrip().startswith("|") and i + 1 < len(lines) and re.match(r"^\s*\|[\s:|-]+\|\s*$", lines[i + 1])
            if is_head:
                if header is None:
                    header = line.strip()
                elif line.strip() == header:
                    i += 2
                    continue
            out.append(line)
            i += 1
    return "\n".join(out).strip("\n")


def combined(ch: int, parts: list[dict]) -> dict:
    """{path: text} of the three combined files; raises FileNotFoundError naming the first missing part file."""
    stem = f"ch{nn(ch)}"
    docs, drops, stats = [], [], []
    for p in parts:
        k = p["k"]
        d = HB / "glossary" / f"{stem}.part{k}.md"
        dj = HB / "glossary" / f"{stem}.part{k}.dropped.json"
        st = STATUS / "glossary" / f"{stem}.part{k}.json"
        for f in (d, dj, st):
            if not f.exists():
                raise FileNotFoundError(str(f.relative_to(HB)))
        docs.append((p, d.read_text()))
        drops += [{**n, "part": k} for n in (read_json(dj) or {}).get("notions", [])]
        stats.append(read_json(st) or {})
    by_title: dict[str, list[str]] = {t: [] for t in STANDARD}
    rest: list[tuple[dict, str, str]] = []
    for p, md in docs:
        _, secs = sections(md)
        for title, body in secs:
            if title in by_title:
                by_title[title].append(f"<!-- part {p['k']} -->\n{body}" if title == "Conventions" else body)
            else:
                rest.append((p, title, body))
    lean = ", ".join(f"`lean/Textbooks/Halbeisen/Glossary/Ch{nn(ch)}/Part{p['k']}.lean`" for p in parts)
    head = [f"# Glossary, Chapter {ch} (combined from {len(parts)} parts by scripts/hb_glossary.py; do not edit)", "",
            f"Lean: module `Halbeisen.Glossary.Ch{nn(ch)}` (an umbrella importing the parts: {lean}). Each part's",
            "own doc is `glossary/" + stem + ".partK.md`; this file merges them. Parts, in page order:", ""]
    head += [f"- Part {p['k']} (PDF pages {p['first']}–{p['last']}): {p['title']}" for p in parts]
    body = []
    for t in STANDARD:
        body += ["", f"## {t}", "", merge_table(by_title[t]) if t != "Conventions" else "\n\n".join(by_title[t])]
    last = None
    for p, title, text in rest:
        if p["k"] != last:
            body += ["", f"<!-- part {p['k']} -->"]
            last = p["k"]
        body += ["", f"## {title}", "", text]
    doc = "\n".join(head + body).rstrip() + "\n"
    kinds = {k: sum((s.get("kinds") or {}).get(k, 0) for s in stats) for k in ("mathlib", "variant", "new")}
    roll = {"entries": sum(s.get("entries", 0) for s in stats), "kinds": kinds,
            "named_objects": [x for s in stats for x in s.get("named_objects") or []],
            "files": [x for s in stats for x in s.get("files") or []],
            "builds": all(s.get("builds") for s in stats),
            "unproved_bridges": [x for s in stats for x in s.get("unproved_bridges") or []],
            "missing_defs": [x for s in stats for x in s.get("missing_defs") or []],
            "concerns": [x for s in stats for x in s.get("concerns") or []],
            "dropped_conditions": [x for s in stats for x in s.get("dropped_conditions") or []],
            "parts": len(parts), "combined_by": "scripts/hb_glossary.py"}
    return {HB / "glossary" / f"{stem}.md": doc,
            HB / "glossary" / f"{stem}.dropped.json":
                json.dumps({"chapter": stem, "notions": drops, "parts": len(parts)}, indent=1, ensure_ascii=False) + "\n",
            STATUS / "glossary" / f"{stem}.json": json.dumps(roll, indent=1, ensure_ascii=False) + "\n"}


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    pl = sub.add_parser("plan")
    pl.add_argument("--chapter", type=int, required=True)
    pl.add_argument("--part-max", type=int)
    co = sub.add_parser("combine")
    co.add_argument("--chapter", type=int, required=True)
    co.add_argument("--check", action="store_true")
    a = ap.parse_args()
    parts = chapter_parts(a.chapter, getattr(a, "part_max", None))
    if a.cmd == "plan":
        if not parts:
            print(f"chapter {a.chapter}: not split (single glossary file Halbeisen/Glossary/Ch{nn(a.chapter)}.lean)")
            return 0
        for p in parts:
            lean = HAL / "Glossary" / f"Ch{nn(a.chapter)}" / f"Part{p['k']}.lean"
            rv = read_json(STATUS / "glossary" / f"ch{nn(a.chapter)}.part{p['k']}.review.json") or {}
            print(f"part {p['k']}: pages {p['first']}-{p['last']}, {len(p['def_ids'])} ids, "
                  f"{'exists' if lean.exists() else 'not written'}, review {rv.get('verdict', '-')}: {p['title']}")
        return 0
    if not parts:
        print(f"chapter {a.chapter} is not split: nothing to combine (its glossary agent writes ch{nn(a.chapter)}.md)")
        return 0
    try:
        files = combined(a.chapter, parts)
    except FileNotFoundError as e:
        print(f"COMBINE FAIL: missing {e}; run the glossary workflow for every part first", file=sys.stderr)
        return 1
    stale = [p for p, t in files.items() if not p.exists() or p.read_text() != t]
    if a.check:
        for p in stale:
            print(f"stale: {p.relative_to(HB)}")
        return 1 if stale else 0
    for p in stale:
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(files[p])
        print(f"wrote {p.relative_to(HB)}")
    print(f"COMBINE OK chapter {a.chapter}: {len(parts)} parts")
    return 0


if __name__ == "__main__":
    sys.exit(main())
