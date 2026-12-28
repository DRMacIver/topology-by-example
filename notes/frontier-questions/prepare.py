"""Project the frozen pilot model and exclusions onto the release library."""

import argparse
import hashlib
import json
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
RELEASE_KB = "ef36ca6a0689575f"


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


def satisfiable_pilots(pilots, closures):
    """Only satisfiable questions can appear in a reserve or have equivalents."""
    keep = []
    distinct = set()
    for question, closure in zip(pilots, closures, strict=True):
        if closure is not None:
            if not set(question) <= set(closure):
                raise ValueError("pilot closure is missing a condition")
            keep.append(question)
            distinct.add(tuple(sorted(closure)))
    return keep, len(distinct)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path, help="directory containing kb.json and pool.bin")
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    args = parser.parse_args()
    work = args.work
    model, pilots, excluded = prepare(
        json.loads((work / "kb.json").read_bytes()),
        *(json.loads((HERE / name).read_bytes())
          for name in ("vocabulary.json", "model.json", "holdout.json")),
    )
    (work / "scoring.json").write_text(json.dumps(model, indent=2) + "\n")
    (work / "pilots.json").write_text(json.dumps(pilots) + "\n")
    (work / "exclude-props.txt").write_text(",".join(excluded) + "\n")
    closures = work / "pilot-closures.json"
    subprocess.run([
        args.binary, "dump-closures", "--pool", work / "pool.bin",
        "--queries", work / "pilots.json", "--fingerprint", RELEASE_KB, "--out", closures,
    ], check=True)
    holdout, distinct = satisfiable_pilots(pilots, json.loads(closures.read_bytes()))
    counts = len(pilots), len(holdout), distinct
    if counts != (984, 966, 963):
        raise ValueError(f"unexpected pilot, satisfiable and distinct closure counts {counts}")
    (work / "holdout.json").write_text(json.dumps(holdout) + "\n")
    print(f"Remapped {len(pilots)} pilot questions and excluded {len(excluded)} new predicates from mining.")
    print(f"Holding out {len(holdout)} satisfiable questions with {distinct} distinct closures.")


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
