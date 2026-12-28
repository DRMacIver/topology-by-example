"""Project the frozen model and exclude implications to or from pilots and catalogue targets."""

import argparse
import hashlib
import json
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
RELEASE_KB = "fe99f4c4868dff6c"


def prepare(kb, vocabulary, model, pilots):
    """Reindex by property ID. A position in an older export is not a stable name."""
    if kb["fingerprint"] != RELEASE_KB or vocabulary["kb_fingerprint"] != model["kb_fingerprint"]:
        raise ValueError("unexpected release or training library")
    names = vocabulary["properties"]
    current = {p["id"]: i for i, p in enumerate(kb["properties"])}
    if (len(current) != len(kb["properties"]) or len(set(names)) != len(names)
            or not set(names) <= current.keys()):
        raise ValueError("missing or duplicate property")
    predicates = [kb["properties"][current[name]]["lean"] for name in names]
    if hashlib.sha256(json.dumps(predicates).encode()).hexdigest() != vocabulary["lean_sha256"]:
        raise ValueError("a pilot predicate has changed")
    mapped = []
    for row in pilots:
        if (not 2 <= len(row) <= 6
                or any(type(lit) is not int or not 0 <= lit < 2 * len(names) for lit in row)
                or len({lit // 2 for lit in row}) != len(row)):
            raise ValueError("invalid pilot question")
        mapped.append(sorted(2 * current[names[lit // 2]] + lit % 2 for lit in row))
    if len(set(map(tuple, mapped))) != len(pilots):
        raise ValueError("duplicate pilot question")
    scoring = dict(model, training_kb_fingerprint=model["kb_fingerprint"],
                   kb_fingerprint=kb["fingerprint"], count_properties=names)
    return scoring, mapped, sorted(current.keys() - set(names))


def satisfiable_targets(queries, closures):
    """Only satisfiable questions can appear in a reserve or have equivalents."""
    keep = []
    distinct = set()
    for question, closure in zip(queries, closures, strict=True):
        if closure is not None:
            if not set(question) <= set(closure):
                raise ValueError("closure is missing a condition")
            keep.append(question)
            distinct.add(tuple(sorted(closure)))
    return keep, len(distinct)


def exclusions(work, binary, name, queries, expected):
    """Keep a separate record of conflicts and closures for the second solver."""
    source, dest = work / f"{name}.json", work / f"{name}-closures.json"
    source.write_text(json.dumps(queries) + "\n")
    subprocess.run([
        binary, "dump-closures", "--pool", work / "pool.bin",
        "--queries", source, "--fingerprint", RELEASE_KB, "--out", dest,
    ], check=True)
    keep, distinct = satisfiable_targets(queries, json.loads(dest.read_bytes()))
    counts = len(queries), len(keep), distinct
    if counts != expected:
        raise ValueError(f"unexpected {name} total, satisfiable and distinct closure counts {counts}")
    print(f"Holding out {len(keep)} of {len(queries)} entries from {name} with {distinct} distinct closures.")
    return keep


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path, help="directory containing kb.json, pool.bin and pool.json")
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    args = parser.parse_args()
    work = args.work
    model, pilots, excluded = prepare(
        json.loads((work / "kb.json").read_bytes()),
        *(json.loads((HERE / name).read_bytes())
          for name in ("vocabulary.json", "model.json", "holdout.json")),
    )
    (work / "scoring.json").write_text(json.dumps(model, indent=2) + "\n")
    (work / "exclude-props.txt").write_text(",".join(excluded) + "\n")
    print(f"Remapped {len(pilots)} pilot questions and excluded {len(excluded)} new predicates from mining.")
    pool = json.loads((work / "pool.json").read_bytes())
    if pool["kb_fingerprint"] != RELEASE_KB or not pool["zero_shadow"]:
        raise ValueError("expected the release pool")
    holdout = exclusions(work, args.binary, "pilots", pilots, (984, 966, 963))
    catalogue = exclusions(work, args.binary, "catalogue", pool["excluded_queries"], (5507, 4863, 4639))
    (work / "holdout.json").write_text(json.dumps(holdout) + "\n")
    policy = {"incomparable_to": holdout + catalogue}
    (work / "exclusions.json").write_text(json.dumps(policy) + "\n")


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
