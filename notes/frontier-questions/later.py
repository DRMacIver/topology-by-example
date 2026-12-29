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

from crosscheck import (
    check_antichain, closure, compare_library, deletion_witnesses, dimacs, profile_columns, read,
)
from prepare import RELEASE_KB
from previous import additional_rows, check_archive, closures, encoder, historical, shortlist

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


def containing(closures, width):
    """Index source questions by the signs forced by their closures."""
    columns = [bytearray((len(closures) + 7) // 8) for _ in range(2 * width)]
    for i, bits in enumerate(closures):
        byte, shift = divmod(i, 8)
        bit = 1 << shift
        while bits:
            first = bits & -bits
            columns[first.bit_length() - 1][byte] |= bit
            bits -= first
    by_lit = [int.from_bytes(column, "little") for column in columns]

    def sources(query):
        mask = -1
        for lit in query:
            mask &= by_lit[lit]
        return mask

    return sources


def questions_with_links(candidates, earlier, development, width):
    """Reject either direction of implication. Allow an exact development repeat alone."""
    exposed = list(earlier.items()) + list(development.items())
    sources = containing(list(candidates.values()), width)
    held = containing([c for _, c in exposed], width)
    indexes = {q: i for i, q in enumerate(candidates)}
    repeated = {q: j for j, (q, _) in enumerate(exposed) if j >= len(earlier)}
    links = 0
    for j, (target, _) in enumerate(exposed):
        mask = sources(target)
        if j >= len(earlier) and target in indexes:
            mask &= ~(1 << indexes[target])
        links |= mask
    from_candidates = links.bit_count()
    for i, q in enumerate(candidates):
        mask = held(q)
        if q in repeated:
            mask &= ~(1 << repeated[q])
        if mask:
            links |= 1 << i
    print(f"Linked to earlier questions among {len(candidates)} candidates: {links.bit_count()}, "
          f"including {from_candidates} implying an earlier target.", flush=True)
    return {q for i, q in enumerate(candidates) if (links >> i) & 1}


def new_implications(first, second, width):
    """Remove a source whenever an implication to another candidate is new."""
    if list(first) != list(second):
        raise ValueError("unaligned questions in the two libraries")
    # Only additional signs can give rise to an additional implication.
    changed = [q for q in first if second[q] & ~first[q]]
    before = containing([first[q] for q in changed], width)
    after = containing([second[q] for q in changed], width)
    remove = 0
    targets = edges = 0
    for q in first:
        if extra := after(q) & ~before(q):
            remove |= extra
            targets += 1
            edges += extra.bit_count()
    print(f"Extra signs in {len(changed)} of {len(first)} questions. "
          f"{edges} new implications from {remove.bit_count()} sources to {targets} targets.", flush=True)
    return {q for i, q in enumerate(changed) if (remove >> i) & 1}


def exclusions(first, second, initial_targets, later_targets, public, unavailable, width):
    """Compare only candidates that can reach the graph with the original exclusions.

    Entries for the development set include all attempted questions, without
    any responses. An exact repeat still needs separate approval for reuse.
    """
    if not second.keys() <= first.keys() or not (first.keys() - second.keys()) <= unavailable:
        raise ValueError("inconsistent coverage of later contradictions")
    new_history = {q for q, c in second.items() if c in public} - unavailable
    old = {q: c for q, c in first.items() if q not in unavailable and q not in new_history}
    original_links = questions_with_links(old, *initial_targets, width)
    active = {q: second[q] for q in old if q not in original_links}
    linked = questions_with_links(active, *later_targets, width)
    remaining = {q: c for q, c in active.items() if q not in linked}
    extra = new_implications({q: first[q] for q in remaining}, remaining, width)
    print(f"Additional exclusions: {len(new_history)} historical repeats, {len(linked)} links "
          f"to reserved questions, {len(extra)} new implication sources.", flush=True)
    return new_history | linked | extra


def target_lists(work):
    """Use only the signed conditions when comparing with earlier questions."""
    base = read(work / "extended-exclusions.json")
    extra = read(Path(__file__).with_name("development.json"))
    return (sorted(set(map(tuple, base["incomparable_to"]))),
            sorted(map(tuple, extra["incomparable_to"] + extra["only_as_written"])),
            set(map(tuple, extra["only_as_written"])))


def compare_implications(work, later, binary, kb, questions, remove, history):
    """Project extra links onto the original graph before selecting an antichain."""
    def initial(rows):
        return dict(closures(work, binary, rows))

    def newer(rows):
        return dict(closures(later, binary, rows, fingerprint=LATER_KB))

    original = initial(questions)
    if len(original) != len(questions):
        raise ValueError("inconsistent question in original shortlist")
    updated = newer(questions)
    known = initial(list(map(tuple, history)))
    covered = {original[q] for q in remove} | set(known.values())
    unavailable = {q for q, c in original.items() if c in covered}
    targets = target_lists(work)[:2]
    public = set(newer(historical(encoder(kb))).values())
    extra = exclusions(original, updated, tuple(map(initial, targets)), tuple(map(newer, targets)),
                       public, unavailable, len(kb["properties"]))
    return distinct(known.items(), ((q, original[q]) for q in sorted(remove | extra)))


def check_archive_links(archive, work, kb, pool):
    """Independent SAT checks on the selected questions in the second library."""
    from topology_by_example.evaluations import read_bundle

    manifest, files = read_bundle(archive)
    if manifest["kb_fingerprint"] != RELEASE_KB:
        raise ValueError("unexpected archive library")
    questions = [json.loads(line) for line in files["questions.jsonl"].splitlines()]
    code = encoder(kb)
    rows = [code(q["literals"]) for q in questions]
    targets, development, allowed = target_lists(work)
    width = len(pool["prop_ids"])
    clauses = [[dimacs(lit) for lit in clause] for clause in pool["zfc_clauses"]]
    with Cadical195(bootstrap_with=[*clauses, [width, -width]]) as solver:
        result = compare_library(kb, pool, solver, json.loads(files["properties.json"]), questions)
        if result != Counter(neither=len(rows)):
            raise ValueError(f"failed later profile or clause checks: {dict(result)}")
        consequences = [closure(solver, q) for q in rows]
        # A newly inconsistent target does not pose a comparison question.
        exposed = {q: c for q in targets if (c := closure(solver, q)) is not None}
        check_antichain(rows, consequences, width, exposed.keys(), exposed.values())
        if set(rows).intersection(development) != allowed:
            raise ValueError("unexpected development repeats")
        # Comparisons among the exact repeats and the rest of the archive
        # have already been checked as part of the full antichain.
        other = {q: c for q in development if q not in allowed and (c := closure(solver, q)) is not None}
        check_antichain(rows, consequences, width, other.keys(), other.values())
    if check_archive(pool, rows, historical(code)) != (0, 0):
        raise ValueError("historical repeat in the later library")
    print(f"Checked {len(rows)} questions and {len(rows) - len(allowed)} fresh questions "
          "against the later clauses, profiles, exclusions and historical questions.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path, help="directory of the original five searches")
    parser.add_argument("revision", type=Path, help="directory of the two additional shortlists")
    parser.add_argument("later", type=Path, help="directory of the later kb.json, pool.bin and pool.json")
    parser.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    parser.add_argument("--archive", type=Path, help="check a release archive instead of rebuilding the exclusions")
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
    if args.archive:
        check_archive_links(args.archive, args.work, kb, pool)
        return
    original = shortlist(args.work, args.binary)
    more = additional_rows(args.binary, [args.revision / f"{batch}-short.bin"
                                         for batch in ("expanded", "further")])
    queries = sorted(set(map(tuple, original + more)))
    direct = set(changed(pool, queries))
    hits = operator_hits(args.later, args.binary, pool, queries)
    print(f"Constructions witness {len(hits)} questions, {len(hits - direct)} additional.", flush=True)
    remove = direct | hits
    history = read(args.work / "revision-previous.json")
    rows = compare_implications(args.work, args.later, args.binary, kb, queries, remove, history)
    print(f"{len(rows)} additional closures to exclude.")
    lines = ",\n".join("  " + json.dumps(row) for row in rows)
    (args.work / "later.json").write_text("[\n" + lines + "\n]\n")


if __name__ == "__main__":
    main()

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
