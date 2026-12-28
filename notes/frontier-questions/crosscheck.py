"""Replay the pilot, catalogue and release checks with CaDiCaL and Python integer bitsets."""

import argparse
from collections import Counter
from itertools import combinations
import json
import math
from pathlib import Path
import subprocess
import tempfile

from pysat.solvers import Cadical195


def dimacs(lit):
    """Even codes are positive. DIMACS variables start at one."""
    return (lit // 2 + 1) * (-1 if lit % 2 else 1)


def closure(solver, query):
    """A literal is forced iff its opposite admits no model extending the query."""
    assumptions = [dimacs(lit) for lit in query]
    if not solver.solve(assumptions=assumptions):
        return None
    forced = set(assumptions)
    candidates = set(solver.get_model()) - forced
    while candidates:
        lit = candidates.pop()
        if solver.solve(assumptions=[*assumptions, -lit]):
            # Any sign changed in this model is also unforced.
            candidates.intersection_update(solver.get_model())
        else:
            forced.add(lit)
    return tuple(sorted(2 * (abs(v) - 1) + (v < 0) for v in forced))


def profile_columns(pool, min_coverage):
    """Transpose the exported signed profiles. A bit identifies one whole witness."""
    n = len(pool["profiles"])
    width = len(pool["prop_ids"])
    cols = [bytearray((n + 7) // 8) for _ in range(2 * width)]
    even = (4**width - 1) // 3
    high = 0
    for i, profile in enumerate(pool["profiles"]):
        mask = sum(w << (64 * j) for j, w in enumerate(profile["bits"]["words"]))
        if (profile["is_shadow"] or mask.bit_count() != profile["coverage"]
                or mask >> (2 * width) or mask & (mask >> 1) & even):
            raise ValueError("invalid profile")
        if mask.bit_count() >= min_coverage:
            high |= 1 << i
        while mask:
            bit = mask & -mask
            cols[bit.bit_length() - 1][i // 8] |= 1 << (i % 8)
            mask ^= bit
    return [int.from_bytes(col, "little") for col in cols], high


def check_faces(query, cols, high):
    """Check minimality, explicit counterexamples to each sign and the coverage veto."""
    compatible = high
    for lit in query:
        compatible &= ~cols[lit ^ 1]
        face = -1
        for other in query:
            if other != lit:
                face &= cols[other]
        if not face or face & cols[lit] or face & ~cols[lit ^ 1]:
            raise ValueError("expected a witnessed face with the missing sign always reversed")
    if compatible:
        raise ValueError("compatible high-coverage profile")


def probability(query, consequences, ids, model):
    """Recompute the linear predictor independently of the Rust scorer."""
    head = model["strict_solve"]
    weights = head["weights"]
    known = set(model["count_properties"])
    projected = [lit for lit in consequences if ids[lit // 2] in known]
    positives = sum(lit % 2 == 0 for lit in projected)
    features = {"n:ar": len(query), "n:cs": len(projected), "n:cp": positives,
                "n:cn": len(projected) - positives}
    terms = [head["intercept"]]
    for prefix, lits in (("r", query), ("c", projected)):
        terms.extend(weights.get(f"{prefix}:{'+-'[lit % 2]}{ids[lit // 2]}", 0) for lit in lits)
    for key, mean, std in zip(model["numeric_features"], model["numeric_means"],
                              model["numeric_stds"], strict=True):
        terms.append(weights.get(key, 0) * (features[key] - mean) / std)
    return 1 / (1 + math.exp(math.fsum(terms)))


def implication_masks(queries, closures, width):
    """For each target, intersect the sets of source questions forcing its signs."""
    forcing = [0] * (2 * width)
    for i, consequences in enumerate(closures):
        for lit in consequences:
            forcing[lit] |= 1 << i
    for query in queries:
        sources = -1
        for lit in query:
            sources &= forcing[lit]
        yield sources


def check_antichain(queries, closures, width, other_queries=(), other_closures=()):
    """No implications within the release or between it and the held-out targets."""
    for i, sources in enumerate(implication_masks(queries, closures, width)):
        if sources != 1 << i:
            raise ValueError("same-space implication between release questions")
    if any(implication_masks(queries, other_closures, width)):
        raise ValueError("a held-out target implies a release question")
    if any(implication_masks(other_queries, closures, width)):
        raise ValueError("a release question implies a held-out target")


def read(path):
    return json.loads(path.read_bytes())


def check_pilot_inputs(work, ids, frozen):
    """Translate the new inputs back to the signed names used during training."""
    original = read(frozen / "vocabulary.json")["properties"]
    model = read(frozen / "model.json")
    projected = read(work / "scoring.json")
    if (projected.pop("count_properties") != original
            or projected.pop("training_kb_fingerprint") != model["kb_fingerprint"]):
        raise ValueError("training vocabulary mismatch")
    projected["kb_fingerprint"] = model["kb_fingerprint"]
    if projected != model:
        raise ValueError("fitted model mismatch")

    def names(rows, vocab):
        return [sorted((vocab[lit // 2], lit % 2) for lit in row) for row in rows]

    if names(read(work / "pilots.json"), ids) != names(read(frozen / "holdout.json"), original):
        raise ValueError("signed pilot mismatch")


def check_release(work, bundle, binary, pool, solver, held_out):
    """Use the unpacked archive and rebuilt pool, without any screening files."""
    ids = pool["prop_ids"]
    model = read(work / "scoring.json")
    scores = json.loads(subprocess.check_output([
        binary, "score-release", "--dir", bundle, "--pool", work / "pool.bin",
        "--model-json", work / "scoring.json", "--holdout", work / "exclusions.json",
    ]))
    codes = {prefix + pid: 2 * i + sign for i, pid in enumerate(ids)
             for sign, prefix in enumerate(("", "~"))}
    queries = [[codes[lit] for lit in json.loads(line)["literals"]]
               for line in (bundle / "questions.jsonl").read_bytes().splitlines()]
    if len(queries) != 10_000:
        raise ValueError("expected 10,000 questions")
    with tempfile.TemporaryDirectory() as directory:
        source, dest = Path(directory) / "questions.json", Path(directory) / "closures.json"
        source.write_text(json.dumps(queries))
        subprocess.run([binary, "dump-closures", "--pool", work / "pool.bin", "--queries", source,
                        "--fingerprint", pool["kb_fingerprint"], "--out", dest], check=True)
        expected = read(dest)

    cols, high = profile_columns(pool, 340)
    excluded = set(map(tuple, pool["excluded_queries"]))
    vocabulary = set(model["count_properties"])
    frequencies, pairs, triples, faces = Counter(), Counter(), Counter(), Counter()
    closures = []
    for i, (q, result, row) in enumerate(zip(queries, expected, scores, strict=True), 1):
        props = [l // 2 for l in q]
        if (not 3 <= len(q) <= 6 or props != sorted(set(props)) or tuple(q) in excluded
                or any(ids[p] not in vocabulary for p in props)
                or row["order_rank"] != i or row["lits"] != q):
            raise ValueError(f"invalid signed question at rank {i}")
        check_faces(q, cols, high)
        cl = closure(solver, q)
        if cl is None or cl in held_out or list(cl) != result:
            raise ValueError(f"closure mismatch, contradiction or held-out overlap at rank {i}")
        if not math.isclose(probability(q, cl, ids, model), row["p_strict_unsolved"],
                            rel_tol=0, abs_tol=1e-12):
            raise ValueError(f"score mismatch at rank {i}")
        frequencies.update(props)
        pairs.update(combinations(props, 2))
        triples.update(combinations(props, 3))
        faces.update(combinations(q, len(q) - 1))
        closures.append(cl)
    other = read(work / "exclusions.json")["incomparable_to"]
    check_antichain(queries, closures, len(ids), other, held_out)
    print(f"Checked {len(queries)} questions, {sum(map(len, queries))} faces, "
          f"{len(frequencies)} properties, maximum frequency {max(frequencies.values())}, "
          f"maximum pair frequency {max(pairs.values())}, "
          f"maximum triple frequency {max(triples.values())}, "
          f"maximum signed face frequency {max(faces.values())}.")
    print("Counts by arity", dict(sorted(Counter(map(len, queries)).items())))


def check_exclusions(work, pool, solver):
    """Recover all withheld equivalence classes without trusting the selection file."""
    signed = []
    valid = set()
    for name, queries in (("pilots", read(work / "pilots.json")), ("catalogue", pool["excluded_queries"])):
        results = [closure(solver, q) for q in queries]
        if [None if cl is None else list(cl) for cl in results] != read(work / f"{name}-closures.json"):
            raise ValueError(f"{name} replay mismatch")
        keep = [q for q, cl in zip(queries, results, strict=True) if cl is not None]
        if name == "pilots" and keep != read(work / "holdout.json"):
            raise ValueError("pilot holdout mismatch")
        signed.extend(keep)
        classes = {cl for cl in results if cl is not None}
        valid.update(classes)
        print(f"Checked {len(queries)} entries from {name}, {results.count(None)} inconsistent, "
              f"{len(classes)} distinct satisfiable closures.", flush=True)
    if {"incomparable_to": signed} != read(work / "exclusions.json"):
        raise ValueError("combined exclusions mismatch")
    return valid


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path, help="rebuilt inputs and pilot closures")
    parser.add_argument("--bundle", type=Path, help="also check this unpacked release directory")
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    args = parser.parse_args()
    work = args.work
    pool = read(work / "pool.json")
    if (not pool["zero_shadow"] or pool["shadow_rule_ids"] or pool["shadow_space_ids"]
            or pool["inconsistent_skipped"]
            or pool["kb_fingerprint"] != read(work / "scoring.json")["kb_fingerprint"]):
        raise ValueError("wrong pool or inconsistent inputs")
    check_pilot_inputs(work, pool["prop_ids"], Path(__file__).resolve().parent)
    clauses = [[dimacs(lit) for lit in clause] for clause in pool["zfc_clauses"]]
    width = len(pool["prop_ids"])
    clauses.append([width, -width])  # Declare even variables missing from every clause.
    with Cadical195(bootstrap_with=clauses) as solver:
        valid = check_exclusions(work, pool, solver)
        if args.bundle:
            check_release(work, args.bundle, args.binary, pool, solver, valid)


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
