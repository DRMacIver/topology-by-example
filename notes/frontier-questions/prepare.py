"""Project the frozen model and exclude implications to or from pilots and catalogue targets."""

import argparse
import hashlib
import json
import mmap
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


def longer_targets(kb, pool, extra):
    """Recover catalogue conjunctions beyond the mining limit of six signs."""
    # The pinned export puts this array after hundreds of MB of profiles.
    # Decode only its tail. The replay separately pins the signed targets.
    with extra.open("rb") as stream, mmap.mmap(stream.fileno(), 0, access=mmap.ACCESS_READ) as data:
        offset = data.rfind(b'"excluded_queries":')
        if offset < 0:
            raise ValueError("missing catalogue queries in extra pool")
        generated = json.loads(b"{" + data[offset:])["excluded_queries"]
    ids = pool["prop_ids"]
    if ids != [p["id"] for p in kb["properties"]] or len(ids) != len(set(ids)):
        raise ValueError("catalogue and pool property orders disagree")
    codes = {pid: 2 * i for i, pid in enumerate(ids)}
    targets = set()
    rows = [p["facts"] for p in kb["open_problems"] if p["kind"] == "existence"]
    for facts in generated + rows:
        if any(pid not in codes or type(value) is not bool for pid, value in facts):
            raise ValueError("invalid catalogue condition")
        q = tuple(sorted({codes[pid] + (not value) for pid, value in facts}))
        if len(q) >= 2:
            targets.add(q)
    if {q for q in targets if len(q) <= 6} != set(map(tuple, pool["excluded_queries"])):
        raise ValueError("catalogue queries disagree with mining exclusions")
    return [list(q) for q in sorted(targets) if len(q) > 6]


def exclusions(work, binary, name, queries, expected, *, output=None):
    """Keep a separate record of conflicts and closures for the second solver."""
    directory = work if output is None else output
    source, dest = directory / f"{name}.json", directory / f"{name}-closures.json"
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


def revised_policy(work, output, binary, pool, inputs):
    """Protect all further pilot questions and the longer catalogue targets."""
    inherited = json.loads((work / "extended-exclusions.json").read_bytes())
    model = json.loads((inputs / "revised-model.json").read_bytes())
    if (model["kb_fingerprint"] != pool["kb_fingerprint"]
            or model["count_properties"] != pool["prop_ids"]):
        raise ValueError("revision model uses a different vocabulary")
    groups = json.loads((inputs / "development.json").read_bytes())
    if (not isinstance(groups, dict) or set(groups) != {"incomparable_to", "only_as_written"}
            or any(not isinstance(part, list) or part != sorted(part) for part in groups.values())):
        raise ValueError("invalid development groups")
    development = sorted(groups["incomparable_to"] + groups["only_as_written"])
    if not development or len(development) < model["sample_size"]:
        raise ValueError("incomplete or unordered development set")
    for row in development:
        if (not 3 <= len(row) <= 6 or row != sorted(row)
                or any(type(lit) is not int or not 0 <= lit < 2 * len(pool["prop_ids"]) for lit in row)
                or len(set(lit // 2 for lit in row)) != len(row)):
            raise ValueError("invalid development question")
    earlier = json.loads((inputs / "revision-previous.json").read_bytes())
    original = json.loads((inputs / "previous.json").read_bytes())
    if not set(map(tuple, original)) <= set(map(tuple, earlier)):
        raise ValueError("missing earlier questions from the original searches")
    # The second snapshot can rule out a question that passed the original
    # tests. Exclude its whole equivalence class in the release library.
    blocked = earlier + json.loads((inputs / "later.json").read_bytes())
    output.mkdir(parents=True, exist_ok=True)
    for name, queries in [("development", development), ("blocked", blocked)]:
        exclusions(work, binary, name, queries, (len(queries),) * 3, output=output)
    policy = dict(incomparable_to=inherited["incomparable_to"] + groups["incomparable_to"],
                  only_as_written=groups["only_as_written"], exclude_equivalent=blocked)
    (output / "policy.json").write_text(json.dumps(policy) + "\n")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path, help="directory containing kb.json, pool.bin and pool.json")
    parser.add_argument("--long-targets", action="store_true",
                        help="also prepare extended-exclusions.json using extra_pool.json")
    parser.add_argument("--history", action="store_true",
                        help="also prepare history-exclusions.json with longer targets and historical repeats")
    parser.add_argument("--revision", type=Path, metavar="DIR",
                        help="extend the existing long-target policy for the revised searches in DIR")
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    args = parser.parse_args()
    work = args.work
    if args.revision:
        if args.history or args.long_targets or args.revision.resolve() == work.resolve():
            parser.error("--revision needs a separate output directory and a prepared base")
        pool = json.loads((work / "pool.json").read_bytes())
        if pool["kb_fingerprint"] != RELEASE_KB or not pool["zero_shadow"]:
            raise ValueError("expected the release pool")
        revised_policy(work, args.revision, args.binary, pool, HERE)
        return
    kb = json.loads((work / "kb.json").read_bytes())
    model, pilots, excluded = prepare(
        kb,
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
    if args.long_targets or args.history:
        queries = longer_targets(kb, pool, work / "extra_pool.json")
        longer = exclusions(work, args.binary, "long-targets", queries, (998, 936, 929))
        extended = {"incomparable_to": holdout + catalogue + longer}
        (work / "extended-exclusions.json").write_text(json.dumps(extended) + "\n")
        if args.history:
            previous = json.loads((HERE / "previous.json").read_bytes())
            repeats = exclusions(work, args.binary, "historical", previous, (501, 501, 501))
            policy = dict(extended, exclude_equivalent=repeats)
            (work / "history-exclusions.json").write_text(json.dumps(policy) + "\n")


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
