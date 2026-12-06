#!/usr/bin/env python3
"""Item files of the Halbeisen pipeline.

  hb_items.py show ID                 print one item (used by agents: `python3 scripts/hb_items.py show 4.0`)
  hb_items.py merge --chapter N       merge items/chNN/chunk*.json + chunk*.missing.json + items/chNN.review.json
                                      into items/chNN.json, then apply the erratum deferrals returned by later
                                      gates (status/statements/<id>/review.json and status/proofs/<id>/triage.json
                                      with verdict "suspected_erratum"), validate, print a summary (exit 1 on errors).
                                      Rerun it after any stage that returns suspected_errata.
  hb_items.py list --chapter N [--class C]   one line per item
  hb_items.py validate --chapter N    validate items/chNN.json only
"""
from __future__ import annotations

import argparse
import collections
import json
import re
import sys

from hb_common import (CHAPTERS, CLASSES, ERRATUM_REASON, ID_DEF, ID_NUM, ID_RR, ID_STMT, ITEMS, KINDS, PROOF_STATUS,
                       STATUS, find_item, items_path, load_items, nn, read_json)

REQUIRED = ["id", "kind", "title", "pages", "statement", "proof", "proof_status", "cited_source", "defines",
            "refs", "class", "class_reason", "deferred_parts", "rr_number", "chunk"]


def validate(ch: int, items: list[dict]) -> list[str]:
    errs: list[str] = []
    seen: set[str] = set()
    nums: list[int] = []
    for i, it in enumerate(items):
        iid = it.get("id", f"<#{i}>")
        for k in REQUIRED:
            if k not in it:
                errs.append(f"{iid}: missing field {k}")
        if iid in seen:
            errs.append(f"{iid}: duplicate id")
        seen.add(iid)
        if m := ID_NUM.match(iid):
            if int(m.group(1)) != ch:
                errs.append(f"{iid}: numbered id from another chapter")
            nums.append(int(m.group(2)))
        elif m := (ID_DEF.match(iid) or ID_STMT.match(iid)):
            if int(m.group(1)) != ch:
                errs.append(f"{iid}: id from another chapter")
        elif ID_RR.match(iid):
            if it.get("rr_number") != int(iid[3:]):
                errs.append(f"{iid}: rr_number {it.get('rr_number')} does not match the id")
        else:
            errs.append(f"{iid}: malformed id (DECISIONS F1)")
        if it.get("kind") not in KINDS:
            errs.append(f"{iid}: kind {it.get('kind')!r}")
        if it.get("proof_status") not in PROOF_STATUS:
            errs.append(f"{iid}: proof_status {it.get('proof_status')!r}")
        c = it.get("class")
        if c not in CLASSES:
            errs.append(f"{iid}: class {c!r}")
        elif (c.startswith("RR_")) != (it.get("kind") == "related_result"):
            errs.append(f"{iid}: RR_ class iff kind related_result")
        elif c not in ("IN_SCOPE", "RR_IN_SCOPE") and not it.get("class_reason"):
            errs.append(f"{iid}: deferred class without class_reason")
        if c in ("DEFERRED_ERRATUM", "RR_DEFERRED_ERRATUM"):
            e = it.get("erratum") or {}
            if len(e.get("readings") or []) < 2 or not e.get("book_says"):
                errs.append(f"{iid}: {c} needs an erratum record with book_says and at least two readings (DECISIONS E1)")
        if it.get("kind") in ("definition", "notation") and not ID_DEF.match(iid) and not re.match(r"^\d+\.\d+$", iid):  # a numbered Definition (15.8) keeps its number
            errs.append(f"{iid}: definitions use <ch>.D.<slug> ids")
    if nums:
        missing = sorted(set(range(0, max(nums) + 1)) - set(nums))
        if missing:
            errs.append(f"numbered results missing from the shared counter: {', '.join(f'{ch}.{n}' for n in missing)}")
    rr = sorted(it["rr_number"] for it in items if it.get("kind") == "related_result" and isinstance(it.get("rr_number"), int))
    if rr and rr != list(range(rr[0], rr[-1] + 1)):
        errs.append(f"Related Result numbers not contiguous: {rr}")
    if rr and ch - 1 in CHAPTERS:
        prev = [it.get("rr_number") for it in load_items(ch - 1) if it.get("kind") == "related_result"]
        if prev and max(prev) + 1 != rr[0]:
            errs.append(f"Related Results start at {rr[0]}, previous chapter ends at {max(prev)}")
    return errs


def apply_corrections(items: dict[str, dict], corrections: list[dict], log: list[str], who: str) -> None:
    for c in corrections:
        iid, field, val = c.get("id"), c.get("field"), c.get("new_value")
        if iid not in items:
            log.append(f"{who}: correction for unknown id {iid}")
            continue
        if field == "id":
            items[val] = {**items.pop(iid), "id": val}
        else:
            items[iid][field] = val


def merge(ch: int) -> int:
    d = ITEMS / f"ch{nn(ch)}"
    chunks = sorted(d.glob("chunk*.json"), key=lambda p: p.name)
    base = [p for p in chunks if not p.name.endswith(".missing.json")]
    if not base:
        print(f"no chunk files in {d}", file=sys.stderr)
        return 1
    order: list[str] = []
    items: dict[str, dict] = {}
    notes: list[str] = []
    for p in sorted(base, key=lambda p: int(p.stem.removeprefix("chunk"))):
        data = read_json(p)
        if not isinstance(data, list):
            print(f"{p}: not a JSON array", file=sys.stderr)
            return 1
        miss = read_json(p.with_name(p.stem + ".missing.json"), {"missing": [], "corrections": []}) or {}
        for it in data + miss.get("missing", []):
            if it.get("id") in items:
                notes.append(f"duplicate {it['id']} (chunk {it.get('chunk')}); kept the first")
                continue
            items[it["id"]] = it
            order.append(it["id"])
        apply_corrections(items, miss.get("corrections", []), notes, p.name)
    review = read_json(ITEMS / f"ch{nn(ch)}.review.json")
    if review is None:
        notes.append("WARNING: no Opus classification review (items/chNN.review.json) yet")
    else:
        for dr in review.get("drop", []):
            items.pop(dr.get("id"), None)
        for it in review.get("add", []):
            items[it["id"]] = it
            order.append(it["id"])
        for o in review.get("overrides", []):
            apply_corrections(items, [o], notes, "review")
        for it in items.values():
            if any(o.get("id") == it["id"] for o in review.get("overrides", [])):
                it["review"] = {"by": "opus", "note": "; ".join(o.get("reason", "") for o in review["overrides"] if o.get("id") == it["id"])}
    # Erratum deferrals from the statement review and the proof-stage triage (DECISIONS E1): the item gets no
    # Lean file and is listed for the owner. They override the classification review.
    for iid, it in items.items():
        for src in (STATUS / "statements" / iid / "review.json", STATUS / "proofs" / iid / "triage.json"):
            r = read_json(src) or {}
            if r.get("verdict") == "suspected_erratum" and r.get("erratum"):
                it["class"] = "RR_DEFERRED_ERRATUM" if it.get("kind") == "related_result" else "DEFERRED_ERRATUM"
                it["class_reason"] = ERRATUM_REASON
                it["erratum"] = r["erratum"]
                it["review"] = {"by": "opus", "note": f"erratum deferral from {src.relative_to(STATUS.parent).as_posix()}"}
                notes.append(f"{iid}: reclassified {it['class']} ({src.parent.parent.name} gate)")
    # Book order: by first page, then by the order encountered.
    pos = {iid: k for k, iid in enumerate(dict.fromkeys(order))}
    out = sorted(items.values(), key=lambda it: (min(it.get("pages") or [10**6]), pos.get(it["id"], 10**6)))
    for it in out:
        it.setdefault("review", None)
    items_path(ch).write_text(json.dumps(out, indent=1, ensure_ascii=False) + "\n")
    errs = validate(ch, out)
    by = collections.Counter(it.get("class") for it in out)
    print(json.dumps({"chapter": ch, "items": len(out), "by_class": by, "notes": notes, "errors": errs}, indent=1, ensure_ascii=False))
    return 1 if errs else 0


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("show"); s.add_argument("id")
    for name in ("merge", "list", "validate"):
        q = sub.add_parser(name); q.add_argument("--chapter", type=int, required=True)
        if name == "list":
            q.add_argument("--class", dest="cls")
    a = ap.parse_args()
    if a.cmd == "show":
        r = find_item(a.id)
        if not r:
            print(f"no item {a.id}", file=sys.stderr)
            return 1
        ch, it = r
        print(json.dumps({"chapter": ch, **it}, indent=1, ensure_ascii=False))
        return 0
    if a.cmd == "merge":
        return merge(a.chapter)
    items = load_items(a.chapter)
    if a.cmd == "validate":
        errs = validate(a.chapter, items)
        print("\n".join(errs) or "OK")
        return 1 if errs else 0
    for it in items:
        if a.cls and it.get("class") != a.cls:
            continue
        print(f"{it['id']:<34} {it.get('kind', ''):<14} {it.get('class', ''):<20} {it.get('proof_status', ''):<20} p{it.get('pages')} {it.get('title', '')}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
