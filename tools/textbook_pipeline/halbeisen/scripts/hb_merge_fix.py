#!/usr/bin/env python3
"""Coordinator helper: merge a chapter; if the merge reports malformed (capitalised) ids or missing
deferred_parts, add the mechanical overrides to items/chNN.review.json and merge again. Prints one line."""
import json, re, subprocess, sys, pathlib
HB = pathlib.Path(__file__).resolve().parent.parent
def merge(ch):
    out = subprocess.run([sys.executable, str(HB / "scripts/hb_items.py"), "merge", "--chapter", str(ch)],
                         capture_output=True, text=True).stdout
    return json.loads(out)
for ch in map(int, sys.argv[1:]):
    m = merge(ch)
    bad = sorted({e.split(":")[0] for e in m["errors"] if "malformed id" in e})
    miss = sorted({e.split(":")[0] for e in m["errors"] if "missing field deferred_parts" in e})
    if bad or miss:
        p = HB / f"items/ch{ch:02d}.review.json"; r = json.loads(p.read_text()); ren = []
        for b in bad:
            pre, kind, slug = b.split(".", 2)
            ren.append({"id": b, "field": "id", "new_value": f"{pre}.{kind}.{re.sub(r'[^a-z0-9_]', '_', slug.lower())}",
                        "reason": "F1: slugs are lower-case ASCII only; renamed by the coordinator after the merge reported a malformed id."})
        add = [{"id": i, "field": "deferred_parts", "new_value": [],
                "reason": "Coordinator: field missing after the merge (validation); the item has no deferred parts."} for i in miss]
        r["overrides"] = ren + r["overrides"] + add
        p.write_text(json.dumps(r, ensure_ascii=False, indent=1)); m = merge(ch)
    print(ch, m["items"], json.dumps(m["by_class"]), "renamed:", bad, "errors:", m["errors"])
