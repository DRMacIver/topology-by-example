#!/usr/bin/env python3
"""Dependency scan of a chapter's items (after merge, before the glossary and statement stages).

For every IN_SCOPE / RR_IN_SCOPE item, resolve its `refs` ("Theorem 4.0", "Lemma 14.2", "Related Result 7",
"Chapter 18", "Proposition 8.9") to item ids and report:
  - deferred_dep:  an in-scope item that relies on a deferred item (reviewer: is the class right? is the
                   dependency only motivational?)
  - forward_ref:   an in-scope item that relies on a LATER in-scope result (expect NEEDS_LATER_RESULT)
  - cited_dep:     relies on an item whose proof_status is cited_without_proof (becomes a Cited hypothesis)
  - unresolved:    references that match no item yet (later chapters not segmented, or a segmentation gap)
  - cited_suspect: items marked cited_without_proof whose proof text is non-empty (segmenter error pattern)
Writes status/deps/chNN.json and prints a summary. Usage: hb_deps.py --chapter N
"""
from __future__ import annotations

import argparse
import json
import re
import sys

from hb_common import CHAPTERS, STATUS, all_items, nn

REF_NUM = re.compile(r"(Theorem|Lemma|Proposition|Corollary|Fact)\s+(\d+)\.(\d+)", re.I)
REF_RR = re.compile(r"Related\s+Results?\s+(\d+)", re.I)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--chapter", type=int, required=True)
    a = ap.parse_args()
    every = all_items()
    index: dict[str, tuple[int, int, dict]] = {}
    for ch, items in every.items():
        for k, it in enumerate(items):
            index[it["id"]] = (ch, k, it)
    report = {"deferred_dep": [], "forward_ref": [], "cited_dep": [], "unresolved": [], "cited_suspect": []}
    for k, it in enumerate(every.get(a.chapter, [])):
        if it.get("proof_status") == "cited_without_proof" and (it.get("proof") or "").strip():
            report["cited_suspect"].append(it["id"])
        if it.get("class") not in ("IN_SCOPE", "RR_IN_SCOPE"):
            continue
        for ref in it.get("refs", []):
            targets = [f"{m.group(2)}.{m.group(3)}" for m in REF_NUM.finditer(ref)] + [f"RR.{m.group(1)}" for m in REF_RR.finditer(ref)]
            for t in targets:
                if t == it["id"]:
                    continue
                if t not in index:
                    if not (t.startswith("RR.") or int(t.split(".")[0]) in every):
                        report["unresolved"].append(f"{it['id']} -> {t} (chapter not segmented yet)")
                    else:
                        report["unresolved"].append(f"{it['id']} -> {t}")
                    continue
                tch, tk, tit = index[t]
                if not tit.get("class", "").endswith("IN_SCOPE"):
                    report["deferred_dep"].append(f"{it['id']} -> {t} [{tit.get('class')}: {tit.get('class_reason', '')}]")
                elif (tch, tk) > (a.chapter, k) and not it.get("kind") == "related_result":
                    report["forward_ref"].append(f"{it['id']} -> {t}")
                if tit.get("proof_status") == "cited_without_proof":
                    report["cited_dep"].append(f"{it['id']} -> {t}")
    out = STATUS / "deps" / f"ch{nn(a.chapter)}.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(report, indent=1, ensure_ascii=False))
    print(json.dumps({k: len(v) for k, v in report.items()}))
    for k, v in report.items():
        for line in v:
            print(f"{k}: {line}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
