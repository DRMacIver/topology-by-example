"""Add an agent's checked claims to the ledger: ingest.py <result.md> (needs <result>.check.md)."""
import json, re, sys
from pathlib import Path

HERE = Path(__file__).parent
LEDGER = HERE / "ledger.jsonl"


def last_json(path):
    blocks = re.findall(r"```json\s*(.*?)```", Path(path).read_text(), flags=re.S)
    return json.loads(blocks[-1])


res = Path(sys.argv[1])
# further arguments: claim indices to leave out (e.g. a witness that needs an axiom beyond ZFC)
skip = {int(x) for x in sys.argv[2:]}
claims = last_json(res)
checks = {c["index"]: c for c in last_json(res.with_suffix(".check.md"))}
have = {l for l in LEDGER.read_text().splitlines()} if LEDGER.exists() else set()
kinds = {"impossible": "theorem", "space": "space", "open": "open", "independent": "open"}
n = Counter = 0
with LEDGER.open("a") as f:
    for i, c in enumerate(claims):
        chk = {"verdict": "skipped by hand"} if i in skip else checks.get(i, {"verdict": "unchecked"})
        if chk["verdict"] not in ("confirmed", "repaired"):
            print("skip", i, chk["verdict"], c["statement"][:80])
            continue
        verdict = c["verdict"]
        if chk.get("zfc") is False and verdict in ("space", "impossible"):
            verdict = "independent"  # needs an axiom beyond ZFC: excluded, neither witness nor theorem
        e = {"kind": kinds[verdict], "id": f"{res.stem}#{i}", "literals": c["literals"],
             "statement": c["statement"], "verdict": verdict, "check": chk["verdict"],
             "check_note": chk.get("note", ""), "source": res.name}
        line = json.dumps(e, sort_keys=True)
        if line not in have:
            f.write(line + "\n")
            n += 1
print("added", n)
