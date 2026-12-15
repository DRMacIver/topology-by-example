"""Drop ledger 'open' entries that a later witness space or theorem has settled."""
import json
from pathlib import Path

P = Path(__file__).parent / "ledger.jsonl"
L = [json.loads(l) for l in P.read_text().splitlines() if l.strip()]
spaces = [e for e in L if e["kind"] == "space"]
thms = [e for e in L if e["kind"] == "theorem"]
keep = []
for e in L:
    if e["kind"] == "open" and e.get("verdict") != "independent":
        it = e["literals"].items()
        w = next((s for s in spaces if it <= s["literals"].items()), None)
        t = next((t for t in thms if t["literals"].items() <= it), None)
        if w or t:
            print("settled:", e["id"], "by", (w or t)["id"], "-", e["statement"][:70])
            continue
    keep.append(e)
P.write_text("".join(json.dumps(e, sort_keys=True) + "\n" for e in keep))
print(len(L), "->", len(keep))
