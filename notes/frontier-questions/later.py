"""Recheck all seven shortlists with a second library snapshot.

Project the additional exclusions back onto the release library. Selection
uses only the resulting signed questions, in the original property order.
"""

import argparse
from collections import Counter
import json
from pathlib import Path
import subprocess
import tempfile

from pysat.solvers import Cadical195

from crosscheck import deletion_witnesses, dimacs, profile_columns, read
from prepare import RELEASE_KB
from previous import additional_rows, closures, shortlist

LATER_KB = "d6c1d115a62379d1"


def reasons(query, solver, cols, high):
    """Return all the gap tests that fail in the larger pool."""
    if not solver.solve(assumptions=[dimacs(lit) for lit in query]):
        yield "contradiction"
    witness = -1
    for lit in query:
        witness &= cols[lit]
        high &= ~cols[lit ^ 1]
    if witness:
        yield "witness"
    if high:
        yield "high coverage"
    faces = list(deletion_witnesses(query, cols))
    if any(not face for _, face in faces):
        yield "missing deletion"
    if any(face & ~(cols[lit] | cols[lit ^ 1]) for lit, face in faces):
        yield "undecided sign"


def changed(pool, queries):
    clauses = [[dimacs(lit) for lit in clause] for clause in pool["zfc_clauses"]]
    cols, high = profile_columns(pool, 340)
    counts = Counter()
    remove = []
    with Cadical195(bootstrap_with=clauses) as solver:
        if not solver.solve():
            raise ValueError("inconsistent comparison library")
        for query in queries:
            failures = list(reasons(query, solver, cols, high))
            if failures:
                counts.update(failures)
                remove.append(query)
    print(f"Of {len(queries)} questions, {len(remove)} fail at least one test. {dict(counts)}", flush=True)
    return remove


def distinct(earlier, changed_rows):
    """Use one representative per closure. Keep the earlier index intact."""
    seen = {mask for _, mask in earlier}
    result = []
    for row, mask in changed_rows:
        if mask not in seen:
            seen.add(mask)
            result.append(row)
    return result


def operator_hits(later, binary, pool, queries):
    """Transport only the signed conditions. The later library has its own pool."""
    probes = dict(kb_fingerprint=pool["kb_fingerprint"], prop_ids=pool["prop_ids"], queries=queries)
    with tempfile.TemporaryDirectory() as tmp:
        source, dest = Path(tmp) / "probes.json", Path(tmp) / "survivors.json"
        source.write_text(json.dumps(probes))
        subprocess.run([
            binary, "sweep-queries", "--kb", later / "kb.json", "--pool", later / "pool.bin",
            "--queries", source, "--out", dest, "--stream",
        ], check=True)
        survivors = list(map(tuple, read(dest)))
    remaining = set(survivors)
    if len(remaining) != len(survivors) or not remaining.issubset(queries):
        raise ValueError("unexpected output of construction sweep")
    return set(queries) - remaining


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path, help="directory of the original five searches")
    parser.add_argument("revision", type=Path, help="directory of the two additional shortlists")
    parser.add_argument("later", type=Path, help="directory of the later kb.json, pool.bin and pool.json")
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    args = parser.parse_args()
    base = read(args.work / "kb.json")
    kb = read(args.later / "kb.json")
    pool = read(args.later / "pool.json")
    if (base["fingerprint"] != RELEASE_KB or kb["fingerprint"] != LATER_KB
            or pool["kb_fingerprint"] != LATER_KB or not pool["zero_shadow"]
            or pool["shadow_rule_ids"] or pool["shadow_space_ids"] or pool["inconsistent_skipped"]):
        raise ValueError("wrong library or pool")
    for field in ("id", "lean"):
        if [p[field] for p in base["properties"]] != [p[field] for p in kb["properties"]]:
            raise ValueError("changed predicates or property order")
    if [p["id"] for p in kb["properties"]] != pool["prop_ids"]:
        raise ValueError("predicate order disagrees with pool")
    original = shortlist(args.work, args.binary)
    more = additional_rows(args.binary, [args.revision / f"{batch}-short.bin"
                                         for batch in ("expanded", "further")])
    queries = sorted(set(map(tuple, original + more)))
    direct = set(changed(pool, queries))
    hits = operator_hits(args.later, args.binary, pool, queries)
    print(f"Constructions witness {len(hits)} questions, {len(hits - direct)} additional.", flush=True)
    remove = sorted(direct | hits)
    history = read(args.work / "revision-previous.json")
    rows = distinct(closures(args.work, args.binary, history), closures(args.work, args.binary, remove))
    print(f"{len(rows)} additional closures to exclude.")
    lines = ",\n".join("  " + json.dumps(row) for row in rows)
    (args.work / "later.json").write_text("[\n" + lines + "\n]\n")


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
