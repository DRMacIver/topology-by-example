"""Replay the pilot, catalogue and release checks with CaDiCaL and Python integer bitsets."""

import argparse
from collections import Counter, defaultdict
from fractions import Fraction
import hashlib
from itertools import combinations
import json
import math
from pathlib import Path
import subprocess
import tempfile

from pysat.solvers import Cadical195

# Independently enumerated from the pinned open problems and generated targets.
LONG_TARGETS_SHA256 = "c6361c80dc3bc1dcdc709f03db397563134eb79e06c876040d06e964b8fef83e"
EARLIER_SHA256 = "2f752586715047b2a2b77e35ac10d376e87929fcb9a19088e59fe561cb3f28c1"


def dimacs(lit):
    """Even codes are positive. DIMACS variables start at one."""
    return (lit // 2 + 1) * (-1 if lit % 2 else 1)


def closure(solver, query):
    """A literal is forced iff its opposite admits no model extending the query."""
    assumptions = [dimacs(lit) for lit in query]
    # Unit propagation can certify many signs at once. A consistent trail
    # can still have no model, and further signs can require a SAT check.
    consistent, implied = solver.propagate(assumptions=assumptions)
    if not consistent or not solver.solve(assumptions=assumptions):
        return None
    forced = set(assumptions).union(implied)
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


def deletion_witnesses(query, cols):
    """Pair each omitted sign with the profiles witnessing all the other signs."""
    for lit in query:
        face = -1
        for other in query:
            if other != lit:
                face &= cols[other]
        yield lit, face


def check_faces(query, cols, high):
    """Check minimality, explicit counterexamples to each sign and the coverage veto."""
    unopposed = high
    near = 0
    for lit, face in deletion_witnesses(query, cols):
        unopposed &= ~cols[lit ^ 1]
        if not face or face & cols[lit] or face & ~cols[lit ^ 1]:
            raise ValueError("expected a witnessed face with the missing sign always reversed")
        near |= face
    if unopposed:
        raise ValueError("a high-coverage profile records no opposite sign")
    return near


def named_face_counts(queries, near, cols, named):
    """Count witnessed deletions with multiplicity and questions covered at every deletion."""
    total = complete = 0
    for query, witnesses in zip(queries, near, strict=True):
        # check_faces established that a deletion witness contradicts exactly
        # the omitted sign. Several named witnesses still count only once.
        available = witnesses & named
        count = sum(bool(available & cols[lit ^ 1]) for lit in query)
        total += count
        complete += count == len(query)
    return total, complete


def maximum_jaccard(masks):
    """Largest intersection/union ratio among distinct rows of the release."""
    ordered = sorted(masks, key=int.bit_count)
    sizes = [mask.bit_count() for mask in ordered]
    best, total = 0, 1
    for i, mask in enumerate(ordered):
        for j in range(i - 1, -1, -1):
            # Even containment cannot improve the maximum from here on.
            if sizes[j] * total <= best * sizes[i]:
                break
            common = (mask & ordered[j]).bit_count()
            union = sizes[i] + sizes[j] - common
            if common * total > best * union:
                best, total = common, union
    return Fraction(best, total)


def largest_bucket(masks, profile_count, seed):
    """Recompute the four MinHash bands from witnessed faces in pool order."""
    def mix(x):
        # SplitMix64 uses unsigned arithmetic, including on both products.
        word = (1 << 64) - 1
        x = (x + 0x9e3779b97f4a7c15) & word
        x = (x ^ (x >> 30)) * 0xbf58476d1ce4e5b9 & word
        x = (x ^ (x >> 27)) * 0x94d049bb133111eb & word
        return x ^ (x >> 31)

    def members(mask):
        if mask <= 0 or mask.bit_length() > profile_count:
            raise ValueError("expected a nonempty set of witnesses in the pool")
        for i, byte in enumerate(mask.to_bytes((mask.bit_length() + 7) // 8, "little")):
            while byte:
                yield 8 * i + byte.bit_length() - 1
                byte ^= 1 << (byte.bit_length() - 1)

    salts = [mix(seed + offset) for offset in range(11, 26, 2)]
    hashes = [[mix(i ^ salt) & 0xffffffff for i in range(profile_count)] for salt in salts]
    counts = Counter()
    for mask in masks:
        indices = list(members(mask))
        minima = [min(map(column.__getitem__, indices)) for column in hashes]
        for band in range(4):
            counts[band, minima[band], minima[band + 4]] += 1
    return max(counts.values(), default=0)


def support_features(query, cols, named, *, both_signs=False):
    """Count all and named profiles supplying a sign or a one-sign deletion."""
    def logs(masks):
        return [math.log1p(mask.bit_count()) for mask in masks]

    total = logs(cols[lit] for lit in query)
    examples = logs(cols[lit] & named for lit in query)
    faces = list(deletion_witnesses(query, cols))
    positive = logs(mask for lit, mask in faces if lit % 2 == 0)
    near = logs(mask & named for _, mask in faces)
    features = {
        "w:min": min(total), "w:max": max(total),
        "w:named-min": min(examples), "w:named-mean": math.fsum(examples) / len(query),
        "w:drop-positive-min": min(positive, default=0),
        "w:face-min": min(near), "w:face-max": max(near),
        "w:face-mean": math.fsum(near) / len(query),
    }
    if both_signs:
        for label, mask in [("", -1), ("named-", named)]:
            signs = [((cols[lit] & mask).bit_count(), (cols[lit ^ 1] & mask).bit_count())
                     for lit in query]
            for key, values in [
                ("odds", [math.log((x + 0.5) / (y + 0.5)) for x, y in signs]),
                ("known", [math.log1p(x + y) for x, y in signs]),
                ("minority", [math.log1p(min(x, y)) for x, y in signs]),
            ]:
                features[f"w:{label}{key}-min"] = min(values)
                features[f"w:{label}{key}-mean"] = math.fsum(values) / len(values)
                features[f"w:{label}{key}-max"] = max(values)
    return features


def probability(query, consequences, ids, model, *, cols=None, named=None):
    """Recompute the linear predictor independently of the Rust scorer."""
    head = model["strict_solve"]
    weights = head["weights"]
    known = set(model["count_properties"])
    projected = [lit for lit in consequences if ids[lit // 2] in known]
    positives = sum(lit % 2 == 0 for lit in projected)
    features = {"n:ar": len(query), "n:cs": len(projected), "n:cp": positives,
                "n:cn": len(projected) - positives}
    terms = [head["intercept"]]
    # The vocabulary mask restricts the three closure counts. An explicit
    # coefficient on a newly added predicate still contributes to the logit.
    for prefix, lits in (("r", query), ("c", consequences)):
        terms.extend(weights.get(f"{prefix}:{'+-'[lit % 2]}{ids[lit // 2]}", 0) for lit in lits)
    for key, mean, std in zip(model["numeric_features"], model["numeric_means"],
                              model["numeric_stds"], strict=True):
        terms.append(weights.get(key, 0) * (features[key] - mean) / std)
    if any(key.startswith("w:") for key in weights):
        if cols is None or named is None or not model.get("pool_digest"):
            raise ValueError("profile features require the original pool")
        support = support_features(query, cols, named, both_signs=True)
        terms.extend(weights[key] * support[key] for key in weights if key.startswith("w:"))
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


def sharing_groups(closures):
    """Group questions so each pair in a group forces opposite signs."""
    # A column has one bit per question. The sign bit is the low bit
    # of a literal code, so flipping that bit finds the opposite column.
    columns = defaultdict(int)
    for i, row in enumerate(closures):
        for literal in row:
            columns[literal] |= 1 << i

    conflicts = []
    for i, row in enumerate(closures):
        opposed = 0
        for literal in row:
            opposed |= columns[literal ^ 1]
        if opposed & (1 << i):
            raise ValueError("contradictory closure")
        conflicts.append(opposed)
    degrees = [c.bit_count() for c in conflicts]

    # First fit, starting with the questions with the fewest conflicts.
    # An assignment can witness at most one member of each group.
    groups = []
    for i in sorted(range(len(closures)), key=degrees.__getitem__):
        for j, group in enumerate(groups):
            if group & conflicts[i] == group:
                groups[j] |= 1 << i
                break
        else:
            groups.append(1 << i)
    return sum(degrees) // 2, groups


def sharing_bound(closures):
    count, groups = sharing_groups(closures)
    return count, len(groups)


def maximum_shared(queries, pool, groups):
    """Maximise simultaneous satisfaction in the unconditional propositional theory."""
    from pysat.examples.rc2 import RC2
    from pysat.formula import WCNF

    width = len(pool["prop_ids"])
    theory = [[dimacs(lit) for lit in row] for row in pool["zfc_clauses"]]
    formula = WCNF()
    for clause in theory:
        formula.append(clause)
    # Allocate one indicator per question after the property variables.
    # A true indicator requires every sign of its question.
    for i, row in enumerate(queries, width + 1):
        for lit in row:
            formula.append([-i, dimacs(lit)])
    # At most one member of each group can hold. Its disjunction therefore
    # earns exactly the same reward as the sum of its indicators.
    for mask in groups:
        indicators = []
        while mask:
            bit = mask & -mask
            index = bit.bit_length() - 1
            indicators.append(width + index + 1)
            mask ^= bit
        formula.append(indicators, weight=1)
    with RC2(formula, solver="cadical195") as solver:
        model = solver.compute()
        if model is None:
            raise ValueError("inconsistent background theory")
        optimum = len(groups) - solver.cost
    # Check the optimum on the original conditions, discarding auxiliary variables.
    signs = {v for v in model if abs(v) <= width}
    if any(not signs.intersection(clause) for clause in theory):
        raise ValueError("invalid assignment to properties")
    count = sum(all(dimacs(lit) in signs for lit in row) for row in queries)
    if count != optimum:
        raise ValueError("maximum disagrees with the number of satisfied questions")
    return count


def check_release(work, bundle, binary, pool, solver, held_out, *, long_targets=False,
                  previous=None, revision=None):
    """Use the unpacked archive and rebuilt pool, without any screening files."""
    ids = pool["prop_ids"]
    model_path = work / "scoring.json"
    policy = work / ("extended-exclusions.json" if long_targets else "exclusions.json")
    if revision is not None:
        model_path = Path(__file__).with_name("revised-model.json")
        policy = revision / "policy.json"
    elif previous is not None:
        policy = work / "history-exclusions.json"
    model = read(model_path)
    scores = json.loads(subprocess.check_output([
        binary, "score-release", "--dir", bundle, "--pool", work / "pool.bin",
        "--model-json", model_path, "--holdout", policy,
    ]))
    codes = {prefix + pid: 2 * i + sign for i, pid in enumerate(ids)
             for sign, prefix in enumerate(("", "~"))}
    queries = [[codes[lit] for lit in json.loads(line)["literals"]]
               for line in (bundle / "questions.jsonl").read_bytes().splitlines()]
    expected_count = 1_000 if revision is not None else 10_000
    if len(queries) != expected_count:
        raise ValueError(f"expected {expected_count:,} questions")
    with tempfile.TemporaryDirectory() as directory:
        source, dest = Path(directory) / "questions.json", Path(directory) / "closures.json"
        source.write_text(json.dumps(queries))
        subprocess.run([binary, "dump-closures", "--pool", work / "pool.bin", "--queries", source,
                        "--fingerprint", pool["kb_fingerprint"], "--out", dest], check=True)
        expected = read(dest)

    cols, high = profile_columns(pool, 340)
    named = sum(1 << i for i, p in enumerate(pool["profiles"]) if p["is_named"])
    excluded = set(map(tuple, pool["excluded_queries"]))
    vocabulary = set(model["count_properties"])
    frequencies, pairs, triples, faces = Counter(), Counter(), Counter(), Counter()
    closures, near = [], []
    for i, (q, result, row) in enumerate(zip(queries, expected, scores, strict=True), 1):
        props = [l // 2 for l in q]
        if (not 3 <= len(q) <= 6 or props != sorted(set(props)) or tuple(q) in excluded
                or any(ids[p] not in vocabulary for p in props)
                or row["order_rank"] != i or row["lits"] != q):
            raise ValueError(f"invalid signed question at rank {i}")
        near.append(check_faces(q, cols, high))
        cl = closure(solver, q)
        if cl is None or cl in held_out or list(cl) != result:
            raise ValueError(f"closure mismatch, contradiction or held-out overlap at rank {i}")
        if previous is not None and cl in previous:
            raise ValueError("release contains a blocked equivalence class")
        if not math.isclose(probability(q, cl, ids, model, cols=cols, named=named), row["p_strict_unsolved"],
                            rel_tol=0, abs_tol=1e-12):
            raise ValueError(f"score mismatch at rank {i}")
        frequencies.update(props)
        pairs.update(combinations(props, 2))
        triples.update(combinations(props, 3))
        faces.update(combinations(q, len(q) - 1))
        closures.append(cl)
    rules = read(policy)
    check_antichain(queries, closures, len(ids), rules["incomparable_to"], held_out)
    if allowed := rules.get("only_as_written"):
        # Allow the exact signed conditions in the archive. No other entry
        # can be equivalent to, stronger than or weaker than an allowed one.
        originals = set(map(tuple, allowed))
        fresh = [(q, c) for q, c in zip(queries, closures, strict=True) if tuple(q) not in originals]
        if not fresh:
            raise ValueError("no fresh questions")
        q, c = zip(*fresh, strict=True)
        check_antichain(q, c, len(ids), allowed, [closure(solver, a) for a in allowed])
        print(f"Of {len(queries)} questions, {len(fresh)} are eligible for validation.")
    print(f"Checked {len(queries)} questions, {sum(map(len, queries))} faces, "
          f"{len(frequencies)} properties, maximum frequency {max(frequencies.values())}, "
          f"maximum pair frequency {max(pairs.values())}, "
          f"maximum triple frequency {max(triples.values())}, "
          f"maximum signed face frequency {max(faces.values())}.")
    print("Counts by arity", dict(sorted(Counter(map(len, queries)).items())))
    with_named, complete = named_face_counts(queries, near, cols, named)
    print(f"{len(faces)} distinct signed faces. Named profiles witness {with_named} deletions, "
          f"including every deletion of {complete} questions.")
    property_sets = {tuple(lit // 2 for lit in q) for q in queries}
    if len(property_sets) != len(queries):
        raise ValueError("repeated property set ignoring signs")
    similarity = maximum_jaccard(near)
    bucket = largest_bucket(near, len(pool["profiles"]), 1773)
    limits = (90, 12, 4, 2, 13) if revision is not None else (900, 120, 44, 10, 125)
    observed = (max(frequencies.values()), max(pairs.values()), max(triples.values()),
                max(faces.values()), bucket)
    if similarity > Fraction(9, 10) or any(a > b for a, b in zip(observed, limits, strict=True)):
        raise ValueError("release exceeds a diversity cap")
    print(f"{len(property_sets)} distinct property sets ignoring signs. "
          f"Maximum near-witness Jaccard similarity {similarity}, largest MinHash bucket {bucket}.")
    pairs_in_conflict, groups = sharing_groups(closures)
    maximum = maximum_shared(queries, pool, groups)
    if revision is not None and maximum > 100:
        raise ValueError("one assignment can satisfy more than 100 questions")
    print(f"{pairs_in_conflict} of {math.comb(len(queries), 2)} pairs force opposing signs. "
          f"The grouping bound is {len(groups)}. A single assignment satisfying the unconditional "
          f"clauses can satisfy at most {maximum} questions, and this Boolean maximum is attained.")


def check_exclusions(work, pool, solver, *, long_targets=False):
    """Recover all withheld equivalence classes without trusting the selection file."""
    signed = []
    valid = set()
    groups = [("pilots", read(work / "pilots.json")), ("catalogue", pool["excluded_queries"])]
    if long_targets:
        data = (work / "long-targets.json").read_bytes()
        if hashlib.sha256(data).hexdigest() != LONG_TARGETS_SHA256:
            raise ValueError("long catalogue targets mismatch")
        groups.append(("long-targets", json.loads(data)))
    for name, queries in groups:
        results = [closure(solver, q) for q in queries]
        if [None if cl is None else list(cl) for cl in results] != read(work / f"{name}-closures.json"):
            raise ValueError(f"{name} replay mismatch")
        keep = [q for q, cl in zip(queries, results, strict=True) if cl is not None]
        if name == "pilots" and keep != read(work / "holdout.json"):
            raise ValueError("pilot holdout mismatch")
        signed.extend(keep)
        if name == "catalogue" and {"incomparable_to": signed} != read(work / "exclusions.json"):
            raise ValueError("combined exclusions mismatch")
        classes = {cl for cl in results if cl is not None}
        valid.update(classes)
        print(f"Checked {len(queries)} entries from {name}, {results.count(None)} inconsistent, "
              f"{len(classes)} distinct satisfiable closures.", flush=True)
    if long_targets and {"incomparable_to": signed} != read(work / "extended-exclusions.json"):
        raise ValueError("extended exclusions mismatch")
    return valid


def check_previous(work, solver):
    """Check repeats separately, leaving implications to and from the earlier studies eligible."""
    data = (work / "historical.json").read_bytes()
    if hashlib.sha256(data).hexdigest() != EARLIER_SHA256:
        raise ValueError("earlier questions mismatch")
    rows = json.loads(data)
    results = [closure(solver, q) for q in rows]
    if (None in results or len(set(results)) != len(rows)
            or list(map(list, results)) != read(work / "historical-closures.json")):
        raise ValueError("earlier closure mismatch")
    expected = dict(read(work / "extended-exclusions.json"), exclude_equivalent=rows)
    if read(work / "history-exclusions.json") != expected:
        raise ValueError("history exclusions mismatch")
    print(f"Checked {len(rows)} earlier satisfiable questions with distinct closures.", flush=True)
    return set(results)


def check_revision(work, revision, solver, inputs):
    """Check both kinds of exclusion independently of the Rust solver and policy writer."""
    expected = read(work / "extended-exclusions.json")
    groups = read(inputs / "development.json")
    development = sorted(groups["incomparable_to"] + groups["only_as_written"])
    checked = []
    blocked = read(inputs / "revision-previous.json") + read(inputs / "later.json")
    for name, rows in [("development", development), ("blocked", blocked)]:
        if not rows or read(revision / f"{name}.json") != rows:
            raise ValueError(f"{name} targets mismatch")
        results = [closure(solver, q) for q in rows]
        if (None in results or len(set(results)) != len(rows)
                or list(map(list, results)) != read(revision / f"{name}-closures.json")):
            raise ValueError(f"{name} closure mismatch")
        if name == "development":
            expected["incomparable_to"].extend(groups["incomparable_to"])
            expected["only_as_written"] = groups["only_as_written"]
            protected = set(map(tuple, groups["incomparable_to"]))
            checked.append({cl for q, cl in zip(rows, results, strict=True) if tuple(q) in protected})
        else:
            expected["exclude_equivalent"] = rows
            checked.append(set(results))
        print(f"Checked {len(rows)} distinct satisfiable closures for {name}.", flush=True)
    if read(revision / "policy.json") != expected:
        raise ValueError("revision exclusions mismatch")
    return checked


def compare_library(kb, pool, solver, glossary, questions):
    """Compare direct witnesses, Boolean contradictions and the remaining profile tests."""
    ids = pool["prop_ids"]
    predicates = {p["id"]: p["lean"] for p in kb["properties"]}
    if (kb["fingerprint"] != pool["kb_fingerprint"] or list(predicates) != ids
            or len(predicates) != len(kb["properties"])):
        raise ValueError("pool and library disagree")
    if any(predicates.get(p["id"]) != p["lean_expr"] for p in glossary):
        raise ValueError("missing or changed predicate in the comparison library")
    if not solver.solve():
        raise ValueError("inconsistent comparison library")
    codes = {prefix + pid: 2 * i + sign for i, pid in enumerate(ids)
             for sign, prefix in enumerate(("", "~"))}
    cols, high = profile_columns(pool, 340)
    counts = Counter()
    for row in questions:
        query = [codes[lit] for lit in row["literals"]]
        witnesses = -1
        unopposed = high
        for lit in query:
            witnesses &= cols[lit]
            unopposed &= ~cols[lit ^ 1]
        if not solver.solve(assumptions=[dimacs(lit) for lit in query]):
            if witnesses:
                raise ValueError("a witnessed conjunction contradicts the comparison library")
            counts["contradictions"] += 1
        elif witnesses:
            counts["witnesses"] += 1
        else:
            counts["neither"] += 1
            # With no full witness, a deletion witness either reverses the
            # omitted sign or leaves it undecided. Count each question once per test.
            faces = list(deletion_witnesses(query, cols))
            if any(not face for _, face in faces):
                counts["missing_face"] += 1
            if any(face & ~cols[lit ^ 1] for lit, face in faces):
                counts["undecided"] += 1
            if unopposed:
                counts["high_coverage"] += 1
    return counts


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path, help="rebuilt pool and library, plus pilot closures for a replay")
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--bundle", type=Path, help="also check this unpacked release directory")
    mode.add_argument("--compare", type=Path, metavar="ARCHIVE",
                      help="compare a release tarball with this library instead of replaying selection")
    parser.add_argument("--long-targets", action="store_true",
                        help="include catalogue targets with more than six conditions in the replay")
    policy = parser.add_mutually_exclusive_group()
    policy.add_argument("--history", action="store_true",
                        help="also check the longer targets and reject historical repeats")
    policy.add_argument("--revision", type=Path, metavar="DIR",
                        help="also check the development set and historical repeats for the revised dataset")
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    args = parser.parse_args()
    if args.compare and (args.long_targets or args.history or args.revision):
        parser.error("exclusion checks require a replay on the pinned library")
    work = args.work
    pool = read(work / "pool.json")
    if (not pool["zero_shadow"] or pool["shadow_rule_ids"] or pool["shadow_space_ids"]
            or pool["inconsistent_skipped"]):
        raise ValueError("wrong pool or inconsistent inputs")
    clauses = [[dimacs(lit) for lit in clause] for clause in pool["zfc_clauses"]]
    width = len(pool["prop_ids"])
    clauses.append([width, -width])  # Declare even variables missing from every clause.
    with Cadical195(bootstrap_with=clauses) as solver:
        if args.compare:
            from topology_by_example.evaluations import read_bundle

            manifest, files = read_bundle(args.compare)
            counts = compare_library(
                read(work / "kb.json"), pool, solver, json.loads(files["properties.json"]),
                map(json.loads, files["questions.jsonl"].splitlines()),
            )
            print(f"Release {manifest['kb_fingerprint']} against {pool['kb_fingerprint']}. "
                  f"Of {manifest['question_count']} questions, {counts['witnesses']} have a witness, "
                  f"{counts['contradictions']} contradict the clauses and {counts['neither']} have neither.")
            print(f"Among the remaining questions, {counts['missing_face']} have at least one unwitnessed deletion "
                  f"and {counts['undecided']} have a deletion witness leaving the omitted sign undecided. "
                  f"For {counts['high_coverage']} of these questions, a profile with at least 340 known signs "
                  "records no opposite sign. "
                  "These counts can overlap.")
            return
        if pool["kb_fingerprint"] != read(work / "scoring.json")["kb_fingerprint"]:
            raise ValueError("wrong scoring library")
        check_pilot_inputs(work, pool["prop_ids"], Path(__file__).resolve().parent)
        extended = args.long_targets or args.history or args.revision is not None
        valid = check_exclusions(work, pool, solver, long_targets=extended)
        previous = check_previous(work, solver) if args.history else None
        if args.revision:
            development, previous = check_revision(work, args.revision, solver, Path(__file__).resolve().parent)
            valid.update(development)
        if args.bundle:
            check_release(work, args.bundle, args.binary, pool, solver, valid,
                          long_targets=extended, previous=previous, revision=args.revision)


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
