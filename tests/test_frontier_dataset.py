"""Synthetic tests for frontier_dataset, deterministic tarballs, and equiv3 query packing."""
from __future__ import annotations

import hashlib
import importlib.util
import json
from pathlib import Path
import runpy
import struct
import subprocess
import sys
import tarfile
from types import SimpleNamespace

import pytest
from pysat.solvers import Glucose4

from topology_by_example import REPO_ROOT
from topology_by_example.evaluations import (
    BUNDLE_FILES,
    EvaluationError,
    check_releases_immutable,
    discover_evaluations,
    parse_semver,
    read_bundle,
)
from topology_by_example.frontier_dataset import (
    ensure_binary, export_property_metadata, pack_deterministic_tarball, typecheck_questions_lean,
)


def _load_frontier_closure():
    spec = importlib.util.spec_from_file_location(
        "frontier_closure_testmod", REPO_ROOT / "tools" / "frontier_closure.py"
    )
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_four_condition_search_covers_each_possible_gap_in_one_group():
    from itertools import combinations

    groups = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/short.py"))["groups"]
    properties = [f"p{i}" for i in range(36)]
    names = [s + p for p in properties for s in ("", "~")]
    # p0 through p4 each occur four times, their negations once.
    # A property in the next word also has enough supporting profiles.
    profiles = []
    for i in range(5):
        first = sum(1 << (2*j + (j == i)) for j in range(5))
        first |= 1 << (10 + (i < 3))  # p5 occurs only twice
        first |= 1 << 12  # no example of ~p6
        profiles.append(dict(bits=dict(words=[first, 1 << (i == 0)])))
    batches = list(groups(dict(prop_ids=properties, profiles=profiles), size=2))
    allowed = set(properties[:5]) | {"~p5", "p32"}
    assert {lit for anchors, _ in batches for lit in anchors} == allowed
    for query in combinations(allowed, 4):
        assert sum(bool(set(query) & set(a)) and set(query).isdisjoint(excluded)
                   for a, excluded in batches) == 1
    assert all({"p5", "p6", "~p32"} <= set(excluded) for _, excluded in batches)


def test_release_reindexes_signed_pilots_and_preserves_model(tmp_path):
    script = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/prepare.py"))
    kb = dict(fingerprint=script["RELEASE_KB"], properties=[
        dict(id="b", lean="B X"), dict(id="c", lean="C X"), dict(id="a", lean="A X"),
    ])
    vocab = dict(kb_fingerprint="pilot", properties=["a", "b"],
                 lean_sha256=hashlib.sha256(json.dumps(["A X", "B X"]).encode()).hexdigest())
    model = dict(kb_fingerprint="pilot", strict_solve={"intercept": 0, "weights": {"r:-b": 1}})
    prepare = script["prepare"]
    scoring, pilots, excluded = prepare(kb, vocab, model, [[0, 3], [1, 2]])
    assert scoring["kb_fingerprint"] == kb["fingerprint"]
    assert scoring["training_kb_fingerprint"] == model["kb_fingerprint"] == "pilot"
    assert scoring["strict_solve"] == model["strict_solve"]
    assert scoring["count_properties"] == ["a", "b"]
    assert pilots == [[1, 4], [0, 5]] and excluded == ["c"]
    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    for name, data in {
        "vocabulary": vocab, "model": model, "scoring": scoring,
        "holdout": [[0, 3], [1, 2]], "pilots": pilots,
    }.items():
        (tmp_path / f"{name}.json").write_text(json.dumps(data))
    check["check_pilot_inputs"](tmp_path, ["b", "c", "a"], tmp_path)
    with pytest.raises(ValueError, match="signed pilot"):
        check["check_pilot_inputs"](tmp_path, ["a", "c", "b"], tmp_path)
    (tmp_path / "scoring.json").write_text(json.dumps(dict(scoring, strict_solve={})))
    with pytest.raises(ValueError, match="fitted model"):
        check["check_pilot_inputs"](tmp_path, ["b", "c", "a"], tmp_path)
    with pytest.raises(ValueError, match="library"):
        prepare(dict(kb, fingerprint="other"), vocab, model, [[0, 3]])
    for bad in ([[0, 1]], [[0, 4]], [[0, -1]], [[0, 3], [3, 0]]):
        with pytest.raises(ValueError, match="pilot"):
            prepare(kb, vocab, model, bad)
    kb["properties"][2]["lean"] = "D X"
    with pytest.raises(ValueError, match="predicate"):
        prepare(kb, vocab, model, [[0, 3]])


def test_release_holdout_skips_unsatisfiable_pilots_and_counts_equivalences():
    script = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/prepare.py"))
    holdout = script["satisfiable_targets"]
    pilots = [[0, 2], [1, 2], [2, 4]]
    assert holdout(pilots, [[0, 2, 4], None, [0, 2, 4]]) == ([[0, 2], [2, 4]], 1)
    with pytest.raises(ValueError):
        holdout(pilots, [[0, 2, 4], None])
    with pytest.raises(ValueError, match="condition"):
        holdout(pilots, [[0, 2, 4], [0, 2], None])


def test_replay_closure_matches_all_models_across_successive_queries():
    from itertools import product
    from pysat.solvers import Cadical195

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    # The first two clauses force a without a unit clause. Assuming b
    # propagates a, then c and d. Forcing e adds f as a consequence.
    clauses = [[1, 2], [1, -2], [-1, 3], [-3, 4], [-3, -5, 6]]

    def signs(values):
        return {2 * i + x for i, x in enumerate(values) if x is not None}

    valid = []
    for v in product((0, 1), repeat=6):
        true_literals = {-(i + 1) if neg else i + 1 for i, neg in enumerate(v)}
        if all(true_literals.intersection(clause) for clause in clauses):
            valid.append(signs(v))
    with Cadical195(bootstrap_with=clauses) as solver:
        for assignment in product((None, 0, 1), repeat=6):
            q = signs(assignment)
            extensions = [m for m in valid if q <= m]
            expected = tuple(sorted(set.intersection(*extensions))) if extensions else None
            assert check["closure"](solver, sorted(q)) == expected


def test_replay_includes_catalogue_equivalents_in_addition_to_pilots(tmp_path):
    from pysat.solvers import Cadical195

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    # The pilot requires a. Catalogue targets request b or the impossible a and not a.
    # Since b and c are equivalent, withholding b must also withhold c.
    pool = {"excluded_queries": [[2], [0, 1]]}
    for name, data in {
        "pilots": [[0]], "pilots-closures": [[0]], "holdout": [[0]],
        "catalogue-closures": [[2, 4], None], "exclusions": {"incomparable_to": [[0], [2]]},
    }.items():
        (tmp_path / f"{name}.json").write_text(json.dumps(data))
    with Cadical195(bootstrap_with=[[1, -1], [-2, 3], [2, -3]]) as solver:
        assert check["closure"](solver, [4]) in check["check_exclusions"](tmp_path, pool, solver)
        for bad in ({"incomparable_to": [[0]]}, [[0], [2]]):
            (tmp_path / "exclusions.json").write_text(json.dumps(bad))
            with pytest.raises(ValueError, match="combined exclusions"):
                check["check_exclusions"](tmp_path, pool, solver)


def test_long_catalogue_uses_both_sources_and_checks_the_mining_cutoff(tmp_path):
    longer = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/prepare.py"))["longer_targets"]
    ids = list("abcdefgh")
    seven = [[p, True] for p in ids[:7]]
    six = seven[:6]
    eight = seven + [["h", False]]
    pool = {"prop_ids": ids, "excluded_queries": [list(range(0, 12, 2))]}
    kb = {"properties": [{"id": p} for p in ids], "open_problems": [
        {"kind": "existence", "facts": eight},
        {"kind": "existence", "facts": list(reversed(seven))},
        {"kind": "cell", "facts": [["a", False]]},
    ]}
    path = tmp_path / "extra_pool.json"
    path.write_text(json.dumps({"extra_profiles": [], "excluded_queries": [six + six[:1], seven],
                                "condition_transfers": []}))
    assert longer(kb, pool, path) == [list(range(0, 14, 2)), [*range(0, 14, 2), 15]]
    with pytest.raises(ValueError, match="mining exclusions"):
        longer(kb, dict(pool, excluded_queries=[]), path)
    with pytest.raises(ValueError, match="orders"):
        longer(kb, dict(pool, prop_ids=ids[::-1]), path)
    for fact in (["a", 1], ["unknown", True]):
        path.write_text(json.dumps({"excluded_queries": [seven + [fact]]}))
        with pytest.raises(ValueError, match="invalid catalogue"):
            longer(kb, pool, path)
    path.write_text("{}")
    with pytest.raises(ValueError, match="missing catalogue"):
        longer(kb, pool, path)


def test_extended_replay_preserves_shortlists_and_checks_both_directions(tmp_path, monkeypatch):
    from pysat.solvers import Cadical195

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    replay = check["check_exclusions"]
    long = list(range(0, 14, 2))
    pool = {"excluded_queries": [[14, 16]]}
    short = [[18, 20], [14, 16]]
    for name, data in {
        "pilots": short[:1], "pilots-closures": short[:1], "holdout": short[:1],
        "catalogue-closures": short[1:], "exclusions": {"incomparable_to": short},
        "long-targets": [long], "long-targets-closures": [long],
        "extended-exclusions": {"incomparable_to": [*short, long]},
    }.items():
        (tmp_path / f"{name}.json").write_text(json.dumps(data))
    digest = hashlib.sha256((tmp_path / "long-targets.json").read_bytes()).hexdigest()
    monkeypatch.setitem(replay.__globals__, "LONG_TARGETS_SHA256", digest)
    # A single positive sign on the last variable forces the whole long target.
    with Cadical195(bootstrap_with=[[-12, i] for i in range(1, 8)]) as solver:
        assert len(replay(tmp_path, pool, solver)) == 2
        extended = replay(tmp_path, pool, solver, long_targets=True)
        assert extended == set(map(tuple, [*short, long]))
        for question, match in [([0, 2, 4], "target implies"), ([22], "implies a held-out")]:
            cl = check["closure"](solver, question)
            with pytest.raises(ValueError, match=match):
                check["check_antichain"]([question], [cl], 12, [*short, long], extended)
        (tmp_path / "extended-exclusions.json").write_text(json.dumps({"incomparable_to": short}))
        with pytest.raises(ValueError, match="extended exclusions"):
            replay(tmp_path, pool, solver, long_targets=True)
        (tmp_path / "long-targets.json").write_text("[]")
        with pytest.raises(ValueError, match="long catalogue"):
            replay(tmp_path, pool, solver, long_targets=True)


def test_historical_questions_match_the_pinned_replay():
    directory = REPO_ROOT / "notes/frontier-questions"
    earlier = json.loads((directory / "previous.json").read_bytes())
    check = runpy.run_path(str(directory / "crosscheck.py"))
    assert hashlib.sha256((json.dumps(earlier) + "\n").encode()).hexdigest() == check["EARLIER_SHA256"]
    assert len(earlier) == 501
    assert list(map(tuple, earlier)) == sorted(set(map(tuple, earlier)))
    for row in earlier:
        props = [lit // 2 for lit in row]
        assert props and props == sorted(set(props))
        assert all(type(lit) is int and 0 <= lit < 2 * 394 for lit in row)


def test_history_index_compares_closures_and_keeps_one_earlier_representative(monkeypatch):
    directory = REPO_ROOT / "notes/frontier-questions"
    monkeypatch.syspath_prepend(str(directory))
    previous = runpy.run_path(str(directory / "previous.py"))
    codes = previous["encoder"]({"properties": [{"id": p} for p in "abcd"]})
    assert codes(["~d", "a", "~b", "c"]) == (0, 3, 4, 7)
    with pytest.raises(ValueError, match="signed question"):
        codes(["a", "~a"])
    # a and b are equivalent, so two differently worded earlier questions
    # and two candidates all share the closure {a, b, c}. Omit a weaker one.
    earlier = [((0, 4), 21), ((2, 4), 21)]
    candidates = [((0, 2, 4), 21), ((2, 4), 21), ((4,), 16)]
    assert previous["overlaps"](earlier, candidates) == ([(0, 4)], 2)
    pool = {"prop_ids": list("abcd"), "zfc_clauses": [[1, 2], [0, 3]]}
    check = previous["check_archive"]
    release = [q for q, _ in candidates]
    assert check(pool, release, [q for q, _ in earlier]) == (1, 2)
    # All three imply c. The equivalent one is last in release order.
    assert check(pool, release, [(4,)]) == (1, 1)
    assert check(pool, release, [(0, 4), (4,)]) == (2, 3)
    # Two incomparable stronger questions also imply c, but neither is equivalent.
    assert check(pool, [(0, 4), (1, 4)], [(4,)]) == (0, 0)
    assert check(pool, release, [(0,), (4, 6), (0, 3)]) == (0, 0)
    with pytest.raises(ValueError, match="inconsistent release"):
        check(pool, [(0, 3)], [])


def test_history_replay_checks_both_groups_and_keeps_their_rules_distinct(tmp_path, monkeypatch):
    from pysat.solvers import Cadical195

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    replay = check["check_previous"]
    earlier = [[0, 4]]
    strict = {"incomparable_to": [[6]]}
    mixed = dict(strict, exclude_equivalent=earlier)
    for name, data in {
        "historical": earlier, "historical-closures": [[0, 2, 4]],
        "extended-exclusions": strict, "history-exclusions": mixed,
    }.items():
        (tmp_path / f"{name}.json").write_text(json.dumps(data))
    digest = hashlib.sha256((tmp_path / "historical.json").read_bytes()).hexdigest()
    monkeypatch.setitem(replay.__globals__, "EARLIER_SHA256", digest)
    with Cadical195(bootstrap_with=[[-1, 2], [4, -4]]) as solver:
        result = replay(tmp_path, solver)
        assert result == {(0, 2, 4)}
        assert check["closure"](solver, [2, 4]) not in result
        assert check["closure"](solver, [0, 2, 4]) in result
        for invalid in (strict, dict(mixed, incomparable_to=[])):
            (tmp_path / "history-exclusions.json").write_text(json.dumps(invalid))
            with pytest.raises(ValueError, match="history exclusions"):
                replay(tmp_path, solver)
        (tmp_path / "historical-closures.json").write_text(json.dumps(earlier))
        with pytest.raises(ValueError, match="earlier closure"):
            replay(tmp_path, solver)
        (tmp_path / "historical.json").write_text("[]")
        with pytest.raises(ValueError, match="earlier questions"):
            replay(tmp_path, solver)


def test_revision_separates_pilot_implications_from_historical_repeats(tmp_path, monkeypatch):
    from pysat.solvers import Cadical195

    src = REPO_ROOT / "notes/frontier-questions"
    prepare = runpy.run_path(str(src / "prepare.py"))["revised_policy"]
    replay = runpy.run_path(str(src / "crosscheck.py"))["check_revision"]
    base, new = tmp_path / "base", tmp_path / "new"
    base.mkdir()
    pool = dict(kb_fingerprint="test", prop_ids=list("abcde"))
    model = dict(kb_fingerprint="test", count_properties=pool["prop_ids"], sample_size=1)
    earlier = [[3, 5], [6, 8]]
    pilot = [[0, 4, 7]]
    groups = dict(incomparable_to=pilot, only_as_written=[])
    for name, data in {
        "revised-model": model, "previous": earlier[:1], "revision-previous": earlier[:1],
        "later": earlier[1:], "development": groups,
    }.items():
        (tmp_path / f"{name}.json").write_text(json.dumps(data))
    (base / "extended-exclusions.json").write_text(json.dumps(dict(incomparable_to=[[1, 9]])))

    def dump(cmd, *, check):
        assert check and cmd[1] == "dump-closures"
        rows = json.loads(cmd[cmd.index("--queries") + 1].read_bytes())
        consequences = [[0, 2, 4, 7]] if rows == pilot else [[1, 3, 5], [6, 8]]
        cmd[cmd.index("--out") + 1].write_text(json.dumps(consequences))

    monkeypatch.setattr(subprocess, "run", dump)
    prepare(base, new, "solver", pool, tmp_path)
    policy = new / "policy.json"
    expected = dict(incomparable_to=[[1, 9], *pilot], exclude_equivalent=earlier, only_as_written=[])
    assert json.loads(policy.read_bytes()) == expected
    with Cadical195(bootstrap_with=[[-1, 2], [5, -5]]) as solver:
        assert replay(base, new, solver, tmp_path) == [{(0, 2, 4, 7)}, {(1, 3, 5), (6, 8)}]
        for bad in (dict(expected, incomparable_to=pilot), dict(expected, exclude_equivalent=[]),
                    dict(expected, exclude_equivalent=earlier[:1]),
                    dict(incomparable_to=[[1, 9]], exclude_equivalent=earlier + pilot)):
            policy.write_text(json.dumps(bad))
            with pytest.raises(ValueError, match="revision exclusions"):
                replay(base, new, solver, tmp_path)
        policy.write_text(json.dumps(expected))
        (new / "development-closures.json").write_text(json.dumps(pilot))
        with pytest.raises(ValueError, match="development closure"):
            replay(base, new, solver, tmp_path)
        permitted = dict(incomparable_to=[], only_as_written=pilot)
        (tmp_path / "development.json").write_text(json.dumps(permitted))
        prepare(base, new, "solver", pool, tmp_path)
        assert json.loads(policy.read_bytes()) == dict(
            incomparable_to=[[1, 9]], exclude_equivalent=earlier, only_as_written=pilot)
        assert replay(base, new, solver, tmp_path) == [set(), {(1, 3, 5), (6, 8)}]
        policy.write_text(json.dumps(dict(expected, incomparable_to=[[1, 9]])))
        with pytest.raises(ValueError, match="revision exclusions"):
            replay(base, new, solver, tmp_path)
    for invalid in ([], [[0, 1, 2]], [[0, 2, 10]], [[0, 2, 3.0]], [[4, 3, 0]]):
        (tmp_path / "development.json").write_text(json.dumps(dict(groups, only_as_written=invalid,
                                                                    incomparable_to=[])))
        with pytest.raises(ValueError, match="development"):
            prepare(base, new, "solver", pool, tmp_path)


def test_later_library_exclusions_preserve_the_release_equivalence_classes(monkeypatch):
    from pysat.solvers import Cadical195

    directory = REPO_ROOT / "notes/frontier-questions"
    monkeypatch.syspath_prepend(str(directory))
    later = runpy.run_path(str(directory / "later.py"))
    distinct = later["distinct"]
    assert distinct([((0, 4), 21)], [((2, 4), 21), ((0, 6), 69), ((2, 6), 69)]) == [(0, 6)]
    # Each of the first three profiles witnesses one deletion of a, b, c.
    # The fourth can have an undecided c, witness all three or know neither
    # b nor c. Its actual signs determine which tests fail.
    def reasons(extra, high=0, clauses=()):
        rows = [{1, 2, 4}, {0, 3, 4}, {0, 2, 5}, extra]
        cols = [sum(1 << i for i, row in enumerate(rows) if lit in row) for lit in range(6)]
        with Cadical195(bootstrap_with=clauses) as solver:
            return set(later["reasons"]([0, 2, 4], solver, cols, high))

    assert reasons({1}) == set()
    assert reasons({0, 2}) == {"undecided sign"}
    assert reasons({0, 2, 4}) == {"witness"}
    assert reasons({0}, 8) == {"high coverage"}
    assert reasons({0, 2}, 8, [[-1, -2, -3]]) == {"high coverage", "undecided sign", "contradiction"}
    with Cadical195() as solver:
        assert list(later["reasons"]([0, 2, 4], solver, [0] * 6, 0)) == ["missing deletion"]


def test_later_implications_in_both_directions_and_exact_reuse(monkeypatch):
    directory = REPO_ROOT / "notes/frontier-questions"
    monkeypatch.syspath_prepend(str(directory))
    later = runpy.run_path(str(directory / "later.py"))
    linked, extra = later["questions_with_links"], later["new_implications"]

    def mask(*lits):
        return sum(1 << i for i in lits)

    # The pilot may return as written, unless also implied by another held-out question.
    pilot, stronger, weaker, unrelated = (0, 2), (0, 2, 4), (0, 6), (2, 5)
    candidates = {pilot: mask(0, 2, 6), stronger: mask(0, 2, 4, 6),
                  weaker: mask(0, 6), unrelated: mask(2, 5)}
    attempts = {pilot: candidates[pilot]}
    assert linked(candidates, {}, attempts, 4) == {stronger, weaker}
    assert linked(candidates, attempts, attempts, 4) == {pilot, stronger, weaker}
    more = {**attempts, stronger: candidates[stronger]}
    assert linked(candidates, {}, more, 4) == {pilot, stronger, weaker}
    # One new sign makes the last question imply both the pilot and its weakening.
    second = candidates | {unrelated: mask(2, 5, 0, 6)}
    assert extra(candidates, candidates, 4) == set()
    assert extra(candidates, second, 4) == {unrelated}
    with pytest.raises(ValueError, match="unaligned"):
        extra(attempts, candidates, 4)


def test_later_exclusions_ignore_unavailable_targets_and_deduplicate(monkeypatch):
    directory = REPO_ROOT / "notes/frontier-questions"
    monkeypatch.syspath_prepend(str(directory))
    later = runpy.run_path(str(directory / "later.py"))
    qs = [(0, i) for i in range(2, 26, 2)]
    first = {q: 1 | (1 << q[1]) for q in qs}
    second = first.copy()
    del second[qs[0]]  # Contradiction already removed separately.
    second[qs[2]] |= first[qs[1]]  # A new implication to a historical question.
    second[qs[10]] |= first[qs[9]]  # An implication across a byte boundary.
    pilot = (4, 9)
    new = ({pilot: (1 << 4) | (1 << 9) | first[qs[11]]}, {})
    # Only the later library connects the last question to the pilot.
    check = later["exclusions"]
    args = (first, second, ({}, {}), new, {first[qs[1]]})
    with pytest.raises(ValueError, match="contradictions"):
        check(*args, set(), 13)
    assert check(*args, {qs[0]}, 13) == {qs[1], qs[10], qs[11]}


def test_later_archive_separates_every_fresh_question(monkeypatch, tmp_path):
    directory = REPO_ROOT / "notes/frontier-questions"
    monkeypatch.syspath_prepend(str(directory))
    later = runpy.run_path(str(directory / "later.py"))
    check = later["check_archive_links"]
    kb = dict(fingerprint="test", properties=[dict(id=p, lean=p) for p in "abcde"])
    rows = [dict(literals=list(names)) for names in ("abc", "ade")]
    payload = {
        "properties.json": json.dumps([dict(id=p, lean_expr=p) for p in "abcde"]),
        "questions.jsonl": "\n".join(json.dumps(q) for q in rows),
    }
    monkeypatch.setattr("topology_by_example.evaluations.read_bundle",
                        lambda path: ({"kb_fingerprint": later["RELEASE_KB"]}, payload))
    # Each question has its own three deletion witnesses with explicit negations.
    profiles = []
    for q in ((0, 2, 4), (0, 6, 8)):
        for omitted in q:
            mask = sum(1 << (lit ^ (lit == omitted)) for lit in q)
            profiles.append(dict(is_shadow=False, coverage=3, bits=dict(words=[mask])))
    pool = dict(kb_fingerprint="test", prop_ids=list("abcde"), profiles=profiles, zfc_clauses=[])
    archive = tmp_path / "test.tar.gz"
    held = [(0, 2, 4)]
    allowed = set(held)
    historical = []
    monkeypatch.setitem(check.__globals__, "target_lists", lambda work: ([], held, allowed))
    monkeypatch.setitem(check.__globals__, "historical", lambda code: historical)
    check(archive, tmp_path, kb, pool)
    held.append((2, 8))
    check(archive, tmp_path, kb, pool)
    pool["zfc_clauses"].append([7, 2])  # d implies b, so ade now implies the held-out be.
    with pytest.raises(ValueError, match="implies a held-out"):
        check(archive, tmp_path, kb, pool)
    pool["zfc_clauses"].clear()
    historical.append((0, 6, 8))
    with pytest.raises(ValueError, match="historical repeat"):
        check(archive, tmp_path, kb, pool)


def test_later_construction_comparison(monkeypatch, tmp_path):
    directory = REPO_ROOT / "notes/frontier-questions"
    monkeypatch.syspath_prepend(str(directory))
    hits = runpy.run_path(str(directory / "later.py"))["operator_hits"]
    pool = dict(kb_fingerprint="new", prop_ids=["a", "b", "c"])
    queries = [(0, 2, 4), (1, 2, 4)]
    survivors = [[1, 2, 4]]

    def sweep(cmd, check):
        assert check and cmd[:2] == ["binary", "sweep-queries"]
        assert cmd[cmd.index("--pool") + 1] == tmp_path / "pool.bin"
        probes = json.loads(cmd[cmd.index("--queries") + 1].read_bytes())
        assert probes == dict(pool, queries=list(map(list, queries)))
        cmd[cmd.index("--out") + 1].write_text(json.dumps(survivors))

    monkeypatch.setattr(subprocess, "run", sweep)
    assert hits(tmp_path, "binary", pool, queries) == {queries[0]}
    for wrong in ([1, 2, 4], [0, 3, 4]):
        survivors = [[1, 2, 4], wrong]
        with pytest.raises(ValueError, match="unexpected output"):
            hits(tmp_path, "binary", pool, queries)


def test_near_witness_similarity_checks_every_relevant_pair():
    from fractions import Fraction

    maximum = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))["maximum_jaccard"]
    # The closest pair need not be consecutive in order of size.
    assert maximum([7, 24, 15 << 5, 7 | 3 << 9]) == Fraction(3, 5)
    assert maximum([0, 0, 12, 1, 2]) == 0
    assert maximum([7, 1, 2, 4, 7]) == 1


def test_release_minhash_matches_rust_bands_and_unsigned_wraparound():
    bucket = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))["largest_bucket"]
    # Maxima from compute_minhash_buckets on these eight sets in a 100-profile pool.
    masks = [7, 14, 28, 63, 112, 224, 448, 896]
    assert bucket(masks, 100, 0) == 3
    assert bucket(masks, 100, 1773) == 2
    assert bucket(masks, 100, 2**64 - 1) == 4
    assert bucket([1 << i for i in range(100)], 100, 1773) == 1
    assert bucket([1 << 99] * 5, 100, 1773) == 5
    for invalid in (0, -1, 1 << 100):
        with pytest.raises(ValueError, match="nonempty set"):
            bucket([invalid], 100, 1773)


def test_named_witnesses_count_deletions_even_for_shared_faces():
    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    queries = [[0, 3, 4], [0, 3, 6]]
    # The shared face [0, 3] has two named witnesses. The only witness for
    # [0, 6], where we drop the negative sign 3, is the anonymous profile.
    profiles = [{1, 3, 4, 6}, {0, 2, 4}, {0, 3, 5, 7}, {0, 2, 6}, {0, 3, 5, 7, 8}]
    cols = [sum(1 << i for i, profile in enumerate(profiles) if lit in profile) for lit in range(10)]
    near = [check["check_faces"](q, cols, 0) for q in queries]
    assert check["named_face_counts"](queries, near, cols, 0b10111) == (5, 1)
    assert check["named_face_counts"](queries, near, cols, 0b11111) == (6, 2)
    assert check["named_face_counts"](queries, near, cols, 0) == (0, 0)


def test_sharing_bound_counts_pairs_once_and_groups_only_opposing_closures():
    bound = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))["sharing_bound"]
    # Four complete sign patterns conflict pairwise, twice for opposite
    # corners. A fifth question can share a witness with any of the four.
    assert bound([[0, 2], [0, 3], [1, 2], [1, 3], [4]]) == (6, 2)
    assert bound([[0], [1], [2], [3]]) == (2, 2)
    assert bound([[0], [0], [2]]) == (0, 3)
    with pytest.raises(ValueError, match="contradictory"):
        bound([[0, 1]])


def test_simultaneous_maximum_can_be_below_the_pairwise_bound():
    from itertools import product
    from pysat.solvers import Cadical195

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    # No single assignment can make a, b and c true even though every
    # pair can hold. The implication from d to a creates a further conflict.
    pool = {"prop_ids": list("abcd"), "zfc_clauses": [[1, 3, 5], [7, 0]]}
    clauses = [[check["dimacs"](x) for x in row] for row in pool["zfc_clauses"]]
    models = [{2 * i + sign for i, sign in enumerate(v)} for v in product((0, 1), repeat=4)]
    valid = [m for m in models if all(m.intersection(row) for row in pool["zfc_clauses"])]
    with Cadical195(bootstrap_with=clauses) as solver:
        for questions in (
            [[0], [2], [4]],
            [[1], [6], [2], [4]],
            [[0], [0], [2, 4], [1, 7], [6, 3], [5]],
        ):
            closures = [check["closure"](solver, q) for q in questions]
            _, groups = check["sharing_groups"](closures)
            expected = max(sum(set(q) <= m for q in questions) for m in valid)
            assert check["maximum_shared"](questions, pool, groups) == expected
            if len(questions) == 3:
                assert (len(groups), expected) == (3, 2)


def test_comparison_uses_signed_names_and_preserves_unknowns():
    compare = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))["compare_library"]
    glossary = [dict(id="a", lean_expr="A X"), dict(id="b", lean_expr="B X")]
    kb = dict(fingerprint="later", properties=[
        dict(id="b", lean="B X"), dict(id="c", lean="C X"), dict(id="a", lean="A X"),
    ])
    # A profile records b and the negation of a. Another only records a.
    pool = dict(kb_fingerprint="later", prop_ids=["b", "c", "a"], profiles=[
        dict(bits=dict(words=[1 | 1 << 5]), coverage=2, is_shadow=False),
        dict(bits=dict(words=[1 << 4]), coverage=1, is_shadow=False),
    ])
    rows = [dict(literals=q) for q in [["~a", "b"], ["~a", "~b"], ["a", "~b"]]]
    # The extra predicate c makes the all-negative conjunction inconsistent.
    with Glucose4(bootstrap_with=[[1, 2], [-2, 3]]) as solver:
        # In the remaining question the deletion of a has no witness.
        # The profile witnessing the deletion of ~b is silent about b.
        assert compare(kb, pool, solver, glossary, rows) == dict(
            witnesses=1, contradictions=1, neither=1, missing_face=1, undecided=1,
        )
        with pytest.raises(ValueError, match="predicate"):
            compare(kb, pool, solver, [dict(id="a", lean_expr="different")], rows)
        with pytest.raises(ValueError, match="disagree"):
            compare(kb, dict(pool, prop_ids=["a", "b", "c"]), solver, glossary, rows)
        solver.add_clause([3])
        with pytest.raises(ValueError, match="witnessed"):
            compare(kb, pool, solver, glossary, rows)


def test_comparison_counts_questions_once_per_profile_filter():
    compare = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))["compare_library"]
    ids = [f"p{i}" for i in range(342)]
    kb = dict(fingerprint="later", properties=[dict(id=p, lean=p) for p in ids])
    glossary = [dict(id=p, lean_expr=p) for p in ids[:2]]
    rows = [dict(literals=ids[:2])]

    def profile(omitted, width, reverse=False):
        mask = sum(1 << (2 * i) for i in range(width) if i != omitted)
        if reverse:
            mask |= 1 << (2 * omitted + 1)
        words = [(mask >> k) & (2**64 - 1) for k in range(0, mask.bit_length(), 64)]
        return dict(bits=dict(words=words), coverage=mask.bit_count(), is_shadow=False)

    with Glucose4() as solver:
        for width in (340, 341):
            pool = dict(kb_fingerprint="later", prop_ids=ids, profiles=[profile(i, width) for i in (0, 1)])
            expected = dict(neither=1, undecided=1)
            if width == 341:
                expected["high_coverage"] = 1
            assert compare(kb, pool, solver, glossary, rows) == expected
        pool["profiles"] = [profile(i, 341, reverse=True) for i in (0, 1)]
        assert compare(kb, pool, solver, glossary, rows) == dict(neither=1)

    # The profile records p1 through p340. Neither requested sign is
    # explicitly contradicted, but the clause forbids both together with p1.
    # Both deletions lack witnesses and count as one affected question.
    query = ["p0", "p341"]
    glossary = [dict(id=p, lean_expr=p) for p in query]
    pool = dict(kb_fingerprint="later", prop_ids=ids, profiles=[profile(0, 341)])
    with Glucose4(bootstrap_with=[[-1, -2, -342]]) as solver:
        assert solver.solve(assumptions=[1, 342])
        assert not solver.solve(assumptions=[1, 2, 342])
        assert compare(kb, pool, solver, glossary, [dict(literals=query)]) == dict(
            neither=1, missing_face=1, high_coverage=1,
        )


def test_independent_frontier_check_finds_nonunit_consequences():
    from pysat.solvers import Cadical195

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    # Either value of the third variable forces the first when the second is false.
    with Cadical195(bootstrap_with=[[1, 2, 3], [1, 2, -3]]) as solver:
        assert check["closure"](solver, [3]) == (0, 3)
        assert check["closure"](solver, [1, 3]) is None
        assert check["closure"](solver, [2]) == (2,)
    check["check_antichain"]([[3], [2]], [(0, 3), (2,)], 3)
    with pytest.raises(ValueError, match="implication"):
        check["check_antichain"]([[3], [0]], [(0, 3), (0,)], 3)
    check["check_antichain"]([[3]], [(0, 3)], 3, [[2]], [(2,)])
    with pytest.raises(ValueError, match="held-out target implies"):
        check["check_antichain"]([[0]], [(0,)], 3, [[3]], [(0, 3)])
    with pytest.raises(ValueError, match="implies a held-out target"):
        check["check_antichain"]([[3]], [(0, 3)], 3, [[0]], [(0,)])
    # The raw negative sign and inferred positive sign cancel. Counting
    # a third, post-training property in the closure would spoil the tie.
    model = dict(
        count_properties=["a", "b"], numeric_features=["n:cs", "n:cn"],
        numeric_means=[2, 1], numeric_stds=[1, 1],
        strict_solve=dict(intercept=0, weights={"r:-b": -1, "c:+a": 1, "n:cs": 1, "n:cn": 1}),
    )
    assert check["probability"]([3], [0, 3, 5], ["a", "b", "c"], model) == 0.5


def test_joint_image_check_shares_the_input_but_separates_outputs():
    from pysat.solvers import Minisat22

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/images.py"))
    # The same input has two images. The first forces b, the second
    # forces its negation, in each case given a. Neither alone rules out a.
    pool = dict(kb_fingerprint="f", zero_shadow=True, prop_ids=["a", "b", "c"],
                cond_ids=["nonempty", "nontrivial"], zfc_clauses=[[5]],
                cond_triggers=[[0, 0]], op_cond_transfers=[("right", 0, 1)])
    ops = [dict(id=name, arity=1, stub=False) for name in ("left", "right")]

    def lit(role, pid, pos):
        return dict(role=role, property=pid, positive=pos)

    def law(name, pos, role):
        return dict(operator=name, axioms=[], clauses=[dict(
            conditions=[[role, "nonempty"]], literals=[
                lit("arg1", "a", False), lit("arg1", "b", pos), lit("result", "c", True),
            ])])

    left, right = law("left", True, "arg1"), law("right", False, "result")

    def rejected(*laws):
        kb = dict(fingerprint="f", implications=[], operators=ops, transfers=laws)
        with Minisat22() as solver:
            check["setup"](solver, kb, pool, bases=[])
            return list(check["conflicts"](solver, [[0], [1], [2], [3]]))

    assert rejected(left) == rejected(right) == []
    assert rejected(left, right) == [0]
    assert rejected(left, dict(right, axioms=["extra"])) == []
    assert rejected(left, dict(right, hypothetical=True)) == []
    pool["op_cond_transfers"] = []
    assert rejected(left, right) == []
    # Unrestricted result signs are allowed to differ on distinct images.
    for tr, sign in ((left, True), (right, False)):
        tr["clauses"] = [dict(conditions=[], literals=[lit("result", "b", sign)])]
    assert rejected(left, right) == []


def test_grouped_image_failures_are_rechecked_individually():
    from pysat.solvers import Minisat22

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/images.py"))
    # The input theory permits all three properties. The image theory
    # forbids A and B together and forces the third property to be false.
    # Each of A and B is possible on its own.
    rows = [[0], [2], [4], [0, 2], [1, 2], [3], [5], [5, 0], [0, 4]]
    for clauses in ([], [[1, 3], [5]]):
        with Minisat22(bootstrap_with=[[-1, -2], [-3]]) as solver:
            assert list(check["grouped_conflicts"](solver, rows, clauses)) == [2, 3, 8]
            assert list(check["conflicts"](solver, rows)) == [2, 3, 8]
    with Minisat22(bootstrap_with=[[1], [-1]]) as solver:
        with pytest.raises(ValueError, match="inconsistent background"):
            list(check["grouped_conflicts"](solver, rows, []))


def test_grouped_and_individual_image_checks_agree_on_signed_conjunctions():
    from itertools import product
    from pysat.solvers import Minisat22

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/images.py"))
    # Each property can be positive, negative or absent. The last variable
    # belongs to the output space alone.
    rows = [[2 * i + x for i, x in enumerate(signs) if x != 2]
            for signs in product(range(3), repeat=6) if any(x != 2 for x in signs)]
    theory = [[1, -2], [2, 3, 4], [4, -5, 6]]
    full = [*theory, [-1, -5, 7], [-3, -7], [-4, 6, -7]]
    clauses = [[2 * (abs(lit) - 1) + (lit < 0) for lit in row] for row in theory]
    with Minisat22(bootstrap_with=full) as solver:
        expected = list(check["conflicts"](solver, rows))
    assert 0 < len(expected) < len(rows)
    with Minisat22(bootstrap_with=full) as solver:
        assert list(check["grouped_conflicts"](solver, rows, clauses)) == expected


def test_joint_image_check_uses_self_pairs_and_both_fixed_orders():
    from pysat.solvers import Minisat22

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/images.py"))
    pool = dict(kb_fingerprint="f", zero_shadow=True, prop_ids=["a", "b"],
                cond_ids=["nonempty", "nontrivial"], zfc_clauses=[],
                cond_triggers=[], op_cond_transfers=[], named_indices={"x": 0},
                profiles=[dict(bits=dict(words=[1]), cond_bits=0)])
    op = dict(id="sum", arity=2, stub=False)

    def rejected(first, second, bases):
        # Rule out the combination of first on the left and second on the right.
        clause = dict(conditions=[], literals=[
            dict(role="arg1", property=first, positive=False),
            dict(role="arg2", property=second, positive=False),
        ])
        transfer = dict(operator="sum", axioms=[], clauses=[clause])
        kb = dict(fingerprint="f", implications=[], operators=[op], transfers=[transfer])
        with Minisat22() as solver:
            counts = check["setup"](solver, kb, pool, bases)
            assert counts == (len(bases), 1 + 2 * len(bases))
            return list(check["conflicts"](solver, [[0], [2]]))

    assert rejected("a", "a", []) == [0]
    assert rejected("a", "b", []) == []
    assert rejected("b", "a", ["x"]) == rejected("a", "b", ["x"]) == [1]


def test_joint_image_check_applies_a_guarded_implication_only_under_its_guard():
    from pysat.solvers import Minisat22

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/images.py"))
    pool = dict(kb_fingerprint="f", zero_shadow=True, prop_ids=["empty-space-property", "a"],
                cond_ids=["nonempty", "nontrivial"], zfc_clauses=[],
                cond_triggers=[], op_cond_transfers=[])
    implication = dict(conditions=["nonempty"], hypotheses=[("a", True)], conclusion=None, axioms=[])
    kb = dict(fingerprint="f", implications=[implication], operators=[], transfers=[])
    with Minisat22() as solver:
        assert check["setup"](solver, kb, pool, bases=[]) == (0, 0)
        # a by itself still admits the empty space.
        assert list(check["conflicts"](solver, [[2], [0, 2], [1, 2], [1, 3]])) == [2]


def test_joint_image_check_keeps_the_unconditional_direction_of_a_guarded_law():
    from pysat.solvers import Minisat22

    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/images.py"))
    pool = dict(kb_fingerprint="f", zero_shadow=True, prop_ids=["a", "empty-space-property"],
                cond_ids=["nonempty", "nontrivial"], zfc_clauses=[],
                cond_triggers=[], op_cond_transfers=[])
    op = dict(id="extension", arity=1, stub=False)
    guard = [["arg1", "nonempty"]]

    def a(role, positive):
        return dict(role=role, property="a", positive=positive)

    # A separate forward proof lets A pass to the image even for an empty
    # input. The converse still requires a nonempty input.
    law = dict(operator="extension", axioms=[], conditions=guard, rule="iff-all",
               forward_lean_expr="forward", clauses=[
                   dict(conditions=[], literals=[a("arg1", False), a("result", True)]),
                   dict(conditions=guard, literals=[a("result", False), a("arg1", True)]),
               ])

    def rejected(image_has_a):
        fixed = dict(operator="extension", axioms=[], conditions=[],
                     clauses=[dict(conditions=[], literals=[a("result", image_has_a)])])
        kb = dict(fingerprint="f", implications=[], operators=[op], transfers=[law, fixed])
        with Minisat22() as solver:
            check["setup"](solver, kb, pool, bases=[])
            return list(check["conflicts"](solver, [[0, 2], [0, 3], [1, 2], [1, 3]]))

    assert rejected(False) == [0, 1]
    assert rejected(True) == [3]


def test_search_export_preserves_existing_archive(tmp_path):
    archive = tmp_path / "tbe-eval-frontier-questions-v1.0.0.tar.gz"
    archive.write_bytes(b"frozen")
    result = subprocess.run(
        ["bash", "notes/frontier-questions/search.sh", tmp_path, "export"],
        cwd=REPO_ROOT, capture_output=True, text=True,
    )
    assert result.returncode == 1 and f"Refusing to overwrite {archive}" in result.stderr
    assert archive.read_bytes() == b"frozen"
    assert not (tmp_path / "bundle").exists()


def test_deterministic_tarball_identical_hashes(tmp_path: Path) -> None:
    src = tmp_path / "bundle"
    src.mkdir()
    (src / "b.txt").write_text("second\n", encoding="utf-8")
    (src / "a.txt").write_text("first\n", encoding="utf-8")
    out1 = tmp_path / "r1.tar.gz"
    out2 = tmp_path / "r2.tar.gz"
    d1 = pack_deterministic_tarball(src, out1, archive_root="pkg-v1.0.0")
    d2 = pack_deterministic_tarball(src, out2, archive_root="pkg-v1.0.0")
    assert d1 == d2
    assert d1 == hashlib.sha256(out1.read_bytes()).hexdigest()
    assert out1.read_bytes() == out2.read_bytes()
    with tarfile.open(out1, "r:gz") as tf:
        assert tf.getnames() == ["pkg-v1.0.0/a.txt", "pkg-v1.0.0/b.txt"]
        for m in tf.getmembers():
            assert m.mtime == 0 and m.uid == 0 and m.gid == 0


def test_pack_rejects_path_traversal_and_symlinks(tmp_path):
    src = tmp_path / "bundle"
    src.mkdir()
    with pytest.raises(ValueError, match="archive root"):
        pack_deterministic_tarball(src, tmp_path / "test.tar.gz", "../unsafe")
    (src / "link").symlink_to(tmp_path / "outside")
    with pytest.raises(ValueError, match="symlinks"):
        pack_deterministic_tarball(src, tmp_path / "test.tar.gz")


def test_complete_definition_and_signed_predicates():
    p = SimpleNamespace(
        name="P", body="## Definition\nOne.\n\nTwo.\n\n[Three](other.md).\n## Next\nOmit this.",
        lean="(P X) ∧ (Q X)", forms=SimpleNamespace(predicate="is P", negation="is not P"),
        role="main",
    )
    meta = export_property_metadata(SimpleNamespace(properties={"p": p}))["p"]
    assert meta["definition_prose"] == "One.\n\nTwo.\n\nThree."
    assert meta["lean_neg"] == "¬((P X) ∧ (Q X))"
    p.role = "secondary"
    assert export_property_metadata(SimpleNamespace(properties={"p": p}))["p"] == meta
    p.forms = SimpleNamespace(predicate="has open components", negation="does not have open components")
    standalone = export_property_metadata(SimpleNamespace(properties={"p": p}))["p"]
    assert standalone["phrase_pos"] == "has all its connected components open"
    assert standalone["phrase_neg"] == "has a non-open connected component"
    assert standalone["lean_neg"] == meta["lean_neg"]
    p.forms = SimpleNamespace(predicate="has a finite fundamental group",
                              negation="does not have a finite fundamental group")
    group = export_property_metadata(SimpleNamespace(properties={"p": p}))["p"]
    assert group["phrase_pos"] == "has a finite fundamental group at every basepoint"
    assert group["phrase_neg"] == "has a basepoint at which the fundamental group is not finite"
    p.forms = SimpleNamespace(predicate="is locally n-Euclidean", negation="is not locally n-Euclidean")
    charts = export_property_metadata(SimpleNamespace(properties={"p": p}))["p"]
    assert "one fixed dimension" in charts["phrase_pos"]
    assert "no single dimension" in charts["phrase_neg"]
    p.lean = None
    with pytest.raises(ValueError, match="predicate"):
        export_property_metadata(SimpleNamespace(properties={"p": p}))


def test_standalone_glossary_includes_linked_definitions_and_negates_whole_conjunctions():
    def prop(body, phrase):
        return SimpleNamespace(
            name=phrase, lean="P X", body=f"## Definition\n{body}",
            forms=SimpleNamespace(predicate=f"is {phrase}", negation=f"is not {phrase}"),
        )

    meta = export_property_metadata(SimpleNamespace(properties={
        "fully-normal": prop("A [fully T₄](fully-t4.md) space satisfying T₁.", "fully normal"),
        "fully-t4": prop("The point-star condition.", "fully T₄"),
        "normal-hausdorff": prop("Normal and Hausdorff.", "normal Hausdorff"),
        "topological-manifold-with-boundary": prop("A manifold.", "a topological manifold with boundary"),
        "locally-n-euclidean-half-space": prop("Charts on a half-space.", "locally a half-space"),
    }))
    assert meta["fully-normal"]["definition_prose"] == (
        "A fully T₄ space satisfying T₁.\n\nThe point-star condition."
    )
    assert meta["normal-hausdorff"]["phrase_neg"] == "is not both normal and Hausdorff"
    manifold = meta["topological-manifold-with-boundary"]
    assert "boundary is allowed" in manifold["phrase_neg"]
    assert "boundary may be empty" in manifold["definition_prose"]
    assert "Charts on a half-space" in manifold["definition_prose"]


def test_lean_check_compares_the_export_to_independent_predicates(tmp_path, monkeypatch):
    from topology_by_example import catalogue, frontier_dataset

    properties = {p: SimpleNamespace(lean=f"{p} X") for p in ("P", "Q")}
    monkeypatch.setattr(frontier_dataset, "load_content", lambda: SimpleNamespace(properties=properties))
    calls = []

    def check(checks, imports, *, public_imports):
        assert public_imports
        calls.append((checks, imports))

    monkeypatch.setattr(catalogue, "run_checks", check)
    path = tmp_path / "questions.jsonl"
    path.write_text(json.dumps({
        "id": "q", "literals": ["P", "~Q"], "lean_imports": ["TopologyByExample"],
        "lean_statement": "PrintedStatement",
    }) + "\n")
    typecheck_questions_lean(path)
    (checks, imports), = calls
    assert imports == ["TopologyByExample"]
    assert checks == [catalogue.claim("q", [], [
        "=", "PrintedStatement", ["existsSpace", ["and", "P X", ["not", "Q X"]]],
    ], "rfl")]


def test_release_check_rejects_reversed_wording_even_if_csv_matches(tmp_path, monkeypatch):
    from topology_by_example import evaluations, frontier_dataset

    pin = json.loads((REPO_ROOT / "lean/lake-manifest.json").read_bytes())
    rev = next(pkg["rev"] for pkg in pin["packages"] if pkg["name"] == "mathlib")
    props = {
        p: SimpleNamespace(name=p, lean=f"{p} X", body="## Definition\nSynthetic predicate.",
                           forms=SimpleNamespace(predicate=f"is {p}", negation=f"is not {p}"))
        for p in "ABC"
    }
    content = SimpleNamespace(properties=props)
    meta = export_property_metadata(content)
    monkeypatch.setattr(frontier_dataset, "load_content", lambda: content)
    row = {"id": "q", "literals": ["A", "~B", "C"], "lean_imports": ["TopologyByExample"],
           "statement_prose": "Does there exist a topological space that is A, is B, and is C?"}
    assert frontier_dataset._question_prose(row["literals"], meta) == row["statement_prose"].replace(
        "is B", "is not B"
    )
    # Simulate a structurally valid archive with matching CSV and JSONL text.
    files = {"properties.json": json.dumps(list(meta.values())), "questions.jsonl": json.dumps(row)}
    monkeypatch.setattr(evaluations, "read_bundle", lambda _: ({"mathlib_rev": rev}, files))
    with pytest.raises(ValueError, match="question prose"):
        typecheck_questions_lean(tmp_path / "example.tar.gz")


def test_audit_uses_release_and_lean_verdicts(tmp_path, monkeypatch):
    from topology_by_example import catalogue, frontier_dataset

    path = tmp_path / "questions.jsonl"
    key = [dict(blind_id=i, order_rank=5-i, literals=[f"p{i}", "~q"]) for i in range(1, 5)]
    path.write_text("".join(json.dumps(dict(row, lean_statement=f"Goal{row['order_rank']}")) + "\n"
                            for row in reversed(key)))
    ratings = [
        dict(blind_id=4, answer="UNSOLVED"),
        dict(blind_id=2, answer="NO", lean_proof="bad", verified=True),
        dict(blind_id=1, answer="YES", lean_proof="good", verified=False),
        dict(blind_id=3, answer="INDEPENDENT", lean_proof="incomplete"),
    ]

    def check(checks, modules, mode, *, public_imports, import_all):
        assert public_imports
        assert mode == "probe"
        assert (modules, import_all) in [
            (["TopologyByExample"], ()), (["First"], ["Second"]), ([], ["Second"]),
        ]
        assert checks == [
            catalogue.claim("1", [], "Goal4", "good"),
            catalogue.claim("2", [], ["not", "Goal3"], "bad"),
            catalogue.claim("3", [], ["apply", "Nonempty", [
                "apply", "TopologyByExample.Forcing.IndependentOfZFC", "Goal2",
            ]], "incomplete"),
        ]
        return {"1": None}

    monkeypatch.setattr(catalogue, "run_checks", check)
    verdicts = frontier_dataset.verify_answers(path, key, ratings, [])
    for ordinary in (["First"], []):
        assert frontier_dataset.verify_answers(path, key, ratings, ordinary, import_all=["Second"]) == verdicts
    assert [r["verified"] for r in verdicts] == [True, False, False, False]
    assert [r["proof_supplied"] for r in verdicts] == [True, True, True, False]
    with pytest.raises(ValueError, match="one rating"):
        frontier_dataset.verify_answers(path, key, ratings[:-1] + ratings[:1], [])
    with pytest.raises(ValueError, match="invalid release rank"):
        frontier_dataset.verify_answers(path, [*key[:-1], dict(key[-1], order_rank=True)], ratings, [])
    for invalid in (False, ["not", "bad"], " "):
        with pytest.raises(ValueError, match="nonempty Lean proof"):
            frontier_dataset.verify_answers(path, key, [*ratings[:-1], dict(ratings[-1], lean_proof=invalid)], [])
    key[0]["literals"] = ["p1", "q"]
    with pytest.raises(ValueError, match="does not match"):
        frontier_dataset.verify_answers(path, key, ratings, [])


def test_pack_equiv3_queries_layout() -> None:
    fc = _load_frontier_closure()
    props = ["p0", "p1", "p2", "p3"]
    # p0 -> p1 (clause: ~p0 v p1)
    solver = Glucose4(bootstrap_with=[[-1, 2]])
    fake_content = SimpleNamespace(
        conditions={
            "nonempty": SimpleNamespace(implied_by=(("p1", True),)),
            "nontrivial": SimpleNamespace(implied_by=()),
        }
    )
    meta = {"conds": ["nonempty", "nontrivial"], "condition_sets": [[], ["nonempty"], ["nontrivial"], ["nonempty", "nontrivial"]]}
    # Query 1 (size 2): (p0, p2) -> forces p1 & nonempty
    # Query 2 (size 3): (~p1, p2, p3) -> forces ~p0 & no cond
    blob = fc.pack_equiv3_queries([(0, 4)], [(3, 4, 6)], props, solver, fake_content, meta)
    solver.delete()

    nq, n2, n3 = struct.unpack_from("<3I", blob, 0)
    assert (nq, n2, n3) == (2, 1, 1)
    off = 12
    assert struct.unpack_from("<2H", blob, off) == (0, 4)
    off += 4
    assert struct.unpack_from("<3H", blob, off) == (3, 4, 6)
    off += 6
    _w, _nw_lits, nw, _llm, last_mask = fc.state_layout(len(props))
    assert nw == 1
    (s0,) = struct.unpack_from("<Q", blob, off)
    (s1,) = struct.unpack_from("<Q", blob, off + 8)
    # s0 must have lits 0 (p0), 2 (p1), 4 (p2) and condition code 1 (nonempty).
    assert (s0 & last_mask) == ((1 << 0) | (1 << 2) | (1 << 4))
    assert (s0 >> fc.CM_SHIFT) == 1
    # s1 must have lits 1 (~p0), 3 (~p1), 4 (p2), 6 (p3) and condition code 0.
    assert (s1 & last_mask) == ((1 << 1) | (1 << 3) | (1 << 4) | (1 << 6))
    assert (s1 >> fc.CM_SHIFT) == 0


def test_tbe_frontier_end_to_end_synthetic(tmp_path: Path) -> None:
    bin_path = ensure_binary()
    props = [
        {"id": f"p{i}", "name": f"Prop {i}", "aliases": [], "role": "main", "lean": None, "is_class": False, "lean_invariant": None, "lean_modules": [], "forms": {"predicate": f"is p{i}", "negation": f"is not p{i}", "plural": f"are p{i}", "plural_negation": f"are not p{i}", "adjective": None, "noun": None}}
        for i in range(6)
    ]
    def sp(sid, pos, neg):
        return {
            "id": sid, "name": sid, "aliases": [], "subject": sid, "family": None,
            "family_hypothesis": [], "construction": None, "requires": [],
            "lean_type": "Unit", "lean_module": None, "lean_modules": [],
            "needs_shrink": False, "simplicity_rank": 1, "conditions": [],
            "facts": [], "pos_props": pos, "neg_props": neg,
            "independent_cases": [], "cardinals": [],
        }
    kb = {
        "version": 1, "fingerprint": "syn-e2e", "properties": props,
        "conditions": [], "axioms": [], "axiom_implications": [], "consistency_regimes": [],
        "operators": [], "families": [],
        "spaces": [
            sp("s0", [0, 1], [2]), sp("s1", [0, 2], [1]), sp("s2", [1, 2], [0]),
            sp("s3", [3, 4], [5]), sp("s4", [3, 5], [4]), sp("s5", [4, 5], [3]),
        ],
        "implications": [], "transfers": [], "characterisations": [],
        "cardinal_bridges": [], "cardinal_rules": [], "construction_cardinal_laws": [],
        "relational_cardinal_laws": [], "operator_relations": [], "universal_relations": [],
        "relational_transfers": [], "concrete_relations": [], "open_problems": [], "problem_links": [],
    }
    kb_p = tmp_path / "kb.json"
    kb_p.write_text(json.dumps(kb), encoding="utf-8")
    pool_p = tmp_path / "pool.bin"
    mined_p = tmp_path / "mined.bin"
    res_p = tmp_path / "reserve.bin"
    dag_p = tmp_path / "dag.bin"
    sel_p = tmp_path / "sel.json"
    exp_dir = tmp_path / "export"
    pmeta_p = tmp_path / "pmeta.json"
    pmeta_p.write_text(json.dumps({
        f"p{i}": {
            "id": f"p{i}", "name": f"Prop {i}", "definition_prose": f"Def {i}",
            "lean_expr": f"P{i}", "lean_pos": f"P{i} X", "lean_neg": f"¬ P{i} X",
            "lean_modules": ["TopologyByExample"], "phrase_pos": f"is p{i}", "phrase_neg": f"is not p{i}", "role": "main",
        }
        for i in range(6)
    }), encoding="utf-8")

    pool_json = tmp_path / "pool.json"
    subprocess.run([bin_path, "build-pool", "--kb", kb_p, "--out", pool_p,
                    "--json-out", pool_json], check=True)
    pool_data = json.loads(pool_json.read_text())
    assert pool_data["prop_ids"] == [p["id"] for p in props]
    assert pool_data["zero_shadow"] and not pool_data["inconsistent_skipped"]
    assert len(pool_data["profiles"]) == 6
    check = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))
    cols, high = check["profile_columns"](pool_data, 4)
    check["check_faces"]([0, 2, 4], cols, high)
    with pytest.raises(ValueError, match="high-coverage"):
        check["check_faces"]([0, 2, 4], *check["profile_columns"](pool_data, 3))
    cols[5] = 0  # A missing sign is weaker than a known negative sign.
    with pytest.raises(ValueError, match="witnessed face"):
        check["check_faces"]([0, 2, 4], cols, high)
    subprocess.run([str(bin_path), "mine", "--pool", str(pool_p), "--out", str(mined_p)], check=True)
    subprocess.run([str(bin_path), "screen", "--kb", str(kb_p), "--pool", str(pool_p), "--mined", str(mined_p), "--out", str(res_p), "--skip-query"], check=True)
    subprocess.run([str(bin_path), "dag", "--kb", str(kb_p), "--pool", str(pool_p), "--reserve", str(res_p), "--out", str(dag_p)], check=True)
    subprocess.run([
        bin_path, "select", "--pool", pool_p, "--reserve", res_p, "--dag", dag_p,
        "--out", sel_p, "--target", "2", "--distinct-property-sets",
        "--max-near-jaccard-pct", "95", "--triple-cap", "1", "--face-cap", "1",
    ], check=True)
    sel = json.loads(sel_p.read_text(encoding="utf-8"))
    assert sel["metrics"]["comparable_pairs"] == 0
    assert sel["config"]["distinct_property_sets"] is True
    assert sel["config"]["max_near_jaccard_pct"] == 95
    assert sel["metrics"]["property_set_count"] == 2
    assert sel["config"]["triple_cap"] == 1
    assert sel["metrics"]["max_triple_freq"] == 0  # Both selected questions are pairs.
    assert sel["config"]["face_cap"] == sel["metrics"]["max_face_freq"] == 1
    assert sel["zero_shadow"] is True
    assert len(sel["items"]) == 2
    def run(*args, fail=False):
        result = subprocess.run([bin_path, *args], check=not fail, capture_output=True, text=True)
        if fail:
            assert result.returncode == 1, result.stderr
        return result.stderr

    graph = ["--pool", pool_p, "--reserve", res_p, "--dag", dag_p]
    triples = tmp_path / "triples.json"
    run("select", *graph, "--target", "2", "--min-arity", "3", "--triple-cap", "1",
        "--face-cap", "1", "--distinct-property-sets", "--max-near-jaccard-pct", "95",
        "--out", triples)
    metrics = json.loads(triples.read_text())["metrics"]
    assert metrics["selected"] == metrics["property_set_count"] == 2
    assert metrics["max_triple_freq"] == metrics["max_face_freq"] == 1
    run("verify-portfolio", *graph, "--portfolio", triples)
    assert "Jaccard cap" in run("select", *graph, "--max-near-jaccard-pct", "101",
                                "--out", tmp_path / "invalid.json", fail=True)
    run("verify-portfolio", *graph, "--portfolio", sel_p)
    deeper = ["screen", "--kb", kb_p, "--pool", pool_p, "--mined", mined_p,
              "--deep-query", "--query-timeout-ms", "0", "--out", tmp_path / "deeper.bin"]
    assert "conflicts" in run(*deeper, "--skip-query", fail=True)
    assert "invalid --query-depth" in run(*deeper, "--query-depth", "bad", fail=True)
    assert "duplicate --query-timeout-ms" in run(*deeper, "--query-timeout-ms", "2", fail=True)
    assert "err=0" in run(*deeper)
    # Both survive the deeper check. The default seed still swaps these two
    # rows, keeping selection order out of the released prefixes.
    deep = tmp_path / "deep.json"
    assert "replaced=0" in run(
        "deep-verify", *graph, "--kb", kb_p, "--portfolio", sel_p, "--out", deep,
    )
    checked = json.loads(deep.read_text())["items"]
    assert [r["order_rank"] for r in checked] == [1, 2]
    assert [r["lits"] for r in checked] == [r["lits"] for r in reversed(sel["items"])]
    run("verify-portfolio", *graph, "--portfolio", deep)
    assert "require --model-json" in run(
        "select", *graph, "--out", sel_p, "--min-p-unsolved", "0.5", fail=True,
    )
    assert "invalid --min-p-unsolved" in run(
        "select", *graph, "--out", sel_p, "--min-p-unsolved", "invalid", fail=True,
    )
    assert "missing --property-cap" in run("select", *graph, "--out", sel_p, "--property-cap", fail=True)
    assert "finite" in run("select", *graph, "--out", sel_p, "--w-near", "NaN", fail=True)
    assert "invalid --timeout-ms" in run(
        "deep-verify", *graph, "--kb", kb_p, "--portfolio", sel_p, "--out", deep,
        "--timeout-ms", "-1", fail=True,
    )
    # Changing a stored question without changing its metrics must not pass verification.
    tampered = tmp_path / "tampered.json"
    sel["items"][0]["lits"] = sel["items"][1]["lits"]
    tampered.write_text(json.dumps(sel))
    assert "mismatched" in run("verify-portfolio", *graph, "--portfolio", tampered, fail=True)
    remine = tmp_path / "remine.bin"
    run("reserves-to-mined", "--pool", pool_p, "--reserves", f"{res_p},{res_p}", "--out", remine)
    # With no operators the shared sweep must leave both input sets intact.
    unhit = tmp_path / "unhit"
    sweep = ["sweep-mined", "--kb", kb_p, "--pool", pool_p, "--mined",
             f"{mined_p},{remine}", "--out-dir", unhit]
    assert "0 distinct operator outputs" in run(*sweep)
    assert "refusing to overwrite" in run(*sweep, fail=True)
    # Probe the same pool with external questions. These have no mining
    # provenance and the output must remain plain signed lists.
    probes, survivors = tmp_path / "probes.json", tmp_path / "survivors.json"
    check_queries = ["sweep-queries", "--kb", kb_p, "--pool", pool_p,
                     "--queries", probes, "--out", survivors]
    data = dict(kb_fingerprint=pool_data["kb_fingerprint"], prop_ids=pool_data["prop_ids"],
                queries=[[0, 3, 4], [1, 2, 6, 9]])
    probes.write_text(json.dumps(data))
    for flags in ([], ["--stream"]):
        run(*check_queries, *flags)
        assert json.loads(survivors.read_text()) == data["queries"]
    for change in (dict(kb_fingerprint="other"), dict(prop_ids=data["prop_ids"][::-1])):
        probes.write_text(json.dumps(data | change))
        assert "does not match" in run(*check_queries, fail=True)
    for invalid in ([12, 14], [2, 3], [2, 0], [1]):
        probes.write_text(json.dumps(data | dict(queries=[invalid])))
        assert "invalid mined query" in run(*check_queries, fail=True)
    batches = [("combined.bin", "unhit", mined_p), ("wide.bin", "unhit-wide", remine),
               ("plus.bin", "unhit-plus", mined_p), ("balance.bin", "unhit-balance", remine),
               ("prospect.bin", "unhit-prospect", mined_p)]
    for stage in ("sweep-all", "sweep-stream"):
        shared = tmp_path / stage
        shared.mkdir()
        (shared / "kb.json").write_bytes(kb_p.read_bytes())
        (shared / "pool.bin").write_bytes(pool_p.read_bytes())
        for name, _, source in batches:
            (shared / name).write_bytes(source.read_bytes())
        cmd = ["bash", "notes/frontier-questions/search.sh", shared, stage]
        result = subprocess.run(cmd, cwd=REPO_ROOT, check=True, capture_output=True, text=True)
        assert ("including repeats across blocks" in result.stderr) == (stage == "sweep-stream")
        again = subprocess.run(cmd, cwd=REPO_ROOT, capture_output=True, text=True)
        assert again.returncode == 1 and "Refusing to overwrite" in again.stderr
        for name, directory, source in batches:
            assert (shared / directory / name).read_bytes() == (unhit / source.name).read_bytes()
    for original in (mined_p, remine):
        before, after = tmp_path / "before.bin", tmp_path / "after.bin"
        for source, dest in ((original, before), (unhit / original.name, after)):
            run("sample-mined", "--mined", source, "--per-file", "100", "--out", dest)
        assert before.read_bytes() == after.read_bytes()
    sample = tmp_path / "sample.bin"
    run("sample-mined", "--mined", remine, "--per-file", "2", "--seed", "1", "--out", sample)
    first = sample.read_bytes()
    run("sample-mined", "--mined", remine, "--per-file", "2", "--seed", "1", "--out", sample)
    assert first == sample.read_bytes()

    # Reusing a full enumeration must agree with filtering during mining.
    # All cross-block pairs have a one-fact-away profile, whereas each
    # positive triple has only witnesses that negate its missing sign.
    profile_filters = ["--no-any-1miss", "--zero-compat-cov", "4",
                       "--exclude-lits", "~p0,~p1,~p2,~p3,~p4,~p5,p5"]
    early = tmp_path / "early.bin"
    run("mine", "--pool", pool_p, *profile_filters, "--out", early)
    late = tmp_path / "late.bin"
    reuse = ["filter-mined", "--pool", pool_p, "--mined", mined_p, "--out", late]
    run(*reuse, *profile_filters)
    for batch in (early, late):
        queries = tmp_path / "queries.json"
        run("sample-mined", "--mined", batch, "--per-file", "100", "--out", sample,
            "--queries-out", queries)
        assert json.loads(queries.read_text()) == [[0, 2, 4]]
    assert "after_exact=0" in run(*reuse, "--zero-compat-cov", "3")
    assert "invalid --zero-compat-cov" in run(*reuse, "--zero-compat-cov", "-1", fail=True)
    for option in ("--exclude-mined", "--exclude-lits", "--exclude-closure-any"):
        assert f"missing {option}" in run(*reuse, option, fail=True)
        assert f"missing {option}" in run(*reuse, option, "--dedup-closures", fail=True)
        assert f"duplicate {option}" in run(*reuse, option, "p1", option, "p2", fail=True)
    assert "expected 2 <=" in run(
        "mine", "--pool", pool_p, "--out", early, "--min-arity", "5", "--max-arity", "4", fail=True,
    )

    # Exactly one minimal gap contains all of these signs. It should win both
    # the pre-screening limit and the probability threshold on the full DAG.
    preferred = sel["items"][1]["lits"]
    model = tmp_path / "model.json"
    model.write_text(json.dumps({
        "kb_fingerprint": kb["fingerprint"],
        "strict_solve": {
            "intercept": 4 * len(preferred) - 2,
            "weights": {f"r:{'+-'[l % 2]}p{l // 2}": -4 for l in preferred},
        },
    }))
    limited = tmp_path / "limited.bin"
    rank = ["filter-mined", "--pool", pool_p, "--mined", remine, "--model-json", model,
            "--limit", "1", "--dedup-closures"]
    for option in ("--property-cap", "--pair-cap"):
        assert f"invalid {option}" in run(*rank, option, "-1", "--out", limited, fail=True)
    run(*rank, "--property-cap", "1", "--pair-cap", "1", "--out", limited)
    preview = tmp_path / "preview.bin"
    approx = ["rank-units", *rank[1:-1], "--out", preview]
    assert "approximate" in run(*approx)
    assert preview.read_bytes() == limited.read_bytes()
    assert "use filter-mined" in run(*approx, "--dedup-closures", fail=True)
    assert "use filter-mined" in run(*approx, "--require-closure-any", "p1", fail=True)
    assert "requires" in run("rank-units", *reuse[1:], fail=True)
    holdout = tmp_path / "holdout.json"
    run("sample-mined", "--mined", limited, "--per-file", "1", "--out", sample,
        "--queries-out", holdout)
    assert json.loads(holdout.read_text()) == [preferred]

    # The final shortlist reuses all survivors, excluding earlier questions
    # and the extended catalogue in both directions. Here closure is identity.
    shared = tmp_path / "sweep-stream"
    for name in ("shortlist.bin", "wide-short.bin", "plus-short.bin", "balance-short.bin"):
        (shared / name).write_bytes(early.read_bytes())
    (shared / "more.bin").write_bytes(mined_p.read_bytes())
    (shared / "scoring.json").write_bytes(model.read_bytes())
    exclusions = [[6, 8], [1, 7, 10]]
    (shared / "extended-exclusions.json").write_text(json.dumps({"incomparable_to": exclusions}))
    subprocess.run(["bash", "notes/frontier-questions/search.sh", shared, "prospect-shortlist"],
                   cwd=REPO_ROOT, check=True)
    prior = [*exclusions, [0, 2, 4]]
    assert json.loads((shared / "prior-exclusions.json").read_text()) == {"incomparable_to": prior}

    def questions_in(batch: Path) -> set[tuple[int, ...]]:
        queries = tmp_path / "batch.json"
        run("sample-mined", "--mined", batch, "--per-file", "100", "--out", sample,
            "--queries-out", queries)
        return {tuple(q) for q in json.loads(queries.read_text())}

    candidates = questions_in(mined_p)
    assert {(0, 2, 4), (6, 8, 10), (1, 7)} <= candidates
    expected = {q for q in candidates
                if all(not (set(q) <= set(p) or set(p) <= set(q)) for p in prior)}
    assert expected and questions_in(shared / "prospect-short.bin") == expected

    run(*rank, "--exclude-mined", limited, "--out", sample)
    assert sample.read_bytes() != limited.read_bytes()
    ranked_holdout = tmp_path / "ranked-holdout.bin"
    run(*rank, "--holdout", holdout, "--out", ranked_holdout)
    assert ranked_holdout.read_bytes() == sample.read_bytes()
    scored = tmp_path / "scored.json"
    choose = ["select", *graph, "--model-json", model, "--out", scored, "--target", "1"]
    for option in ("--max-1miss", "--max-compat-cov", "--seed", "--pair-cap", "--triple-cap", "--face-cap"):
        assert f"invalid {option}" in run(*choose, option, "typo", fail=True)
        assert f"missing {option}" in run(*choose, option, fail=True)
    assert "non-finite" in run(*choose, "--w-cone", "NaN", fail=True)
    assert "positive" in run(*choose, "--max-witness-groups", "0", fail=True)
    run(*choose, "--mode", "greedy", "--max-witness-groups", "1")
    witness = json.loads(scored.read_text())
    assert witness["items"][0]["witness_group"] == 0
    run("verify-portfolio", *graph, "--portfolio", scored)
    witness["items"][0]["witness_group"] = 1
    tampered.write_text(json.dumps(witness))
    assert "witness group" in run("verify-portfolio", *graph, "--portfolio", tampered, fail=True)
    run(*choose, "--min-p-unsolved", "0.8")
    ranked = json.loads(scored.read_text())
    assert ranked["metrics"]["eligible_triples"] == 1
    assert ranked["items"][0]["lits"] == preferred
    run("verify-portfolio", *graph, "--portfolio", scored)
    for mode, tiers in [("greedy", []), ("ranked", []), ("ranked", ["--tiered-1miss"])]:
        run(*choose, "--mode", mode, "--min-p-unsolved", "0.8", *tiers)
        assert json.loads(scored.read_text())["items"] == ranked["items"]
        run("verify-portfolio", *graph, "--portfolio", scored)
    for mode in ("greedy", "ranked"):
        assert "--model-json" in run("select", *graph, "--mode", mode, "--out", scored, fail=True)
    assert "tiering" in run(*choose, "--mode", "greedy", "--tiered-1miss", fail=True)
    assert "duplicate --pool" in run(*choose, "--pool", pool_p, fail=True)
    assert "missing --out" in run("select", *graph, "--out", "--seed", "1", fail=True)
    assert "duplicate --model-json" in run(*choose, "--model-json", model, fail=True)

    # A configuration sweep must see exactly the same pilot exclusions as select.
    configs, summary = tmp_path / "configs.json", tmp_path / "summary.json"
    configs.write_text(json.dumps([["test", ranked["config"]]]))
    sweep = ["sweep", *graph, "--configs", configs, "--out", summary]
    run(*sweep)
    assert json.loads(summary.read_text())[0]["eligible_triples"] == 1
    run(*sweep, "--holdout", holdout)
    assert json.loads(summary.read_text())[0]["eligible_triples"] == 0

    check_pilots = [*graph, "--portfolio", scored, "--holdout", holdout]
    assert "supplied holdout" in run("verify-portfolio", *check_pilots, fail=True)
    assert "supplied holdout" in run("deep-verify", *check_pilots, "--kb", kb_p,
                                  "--out", deep, fail=True)
    ranked["items"][0]["p_strict_unsolved"] = 0.99
    tampered.write_text(json.dumps(ranked))
    assert "model score mismatch" in run("verify-portfolio", *graph, "--portfolio", tampered, fail=True)
    run(*choose, "--holdout", holdout)
    unthresholded = json.loads(scored.read_text())
    assert unthresholded["items"][0]["lits"] != preferred
    run("verify-portfolio", *check_pilots)
    configs.write_text(json.dumps([["test", unthresholded["config"]]]))
    run(*sweep, "--holdout", holdout)
    eligible = json.loads(summary.read_text())[0]["eligible_triples"]
    assert eligible == unthresholded["metrics"]["eligible_triples"] == sel["metrics"]["eligible_triples"] - 1
    empty = tmp_path / "empty.json"
    empty.write_text("[]")
    assert "supplied holdout" in run(*sweep, "--holdout", empty, fail=True)

    export = ["export", *graph, "--portfolio", sel_p, "--prop-meta", pmeta_p,
              "--out-dir", exp_dir, "--git-commit", "a" * 40, "--mathlib-rev", "b" * 40]
    assert "missing --reserve" in run(*export[:3], *export[7:], fail=True)
    assert "supplied holdout" in run(*export, "--holdout", holdout, fail=True)
    run(*export)
    run("verify", "--dir", exp_dir)
    assert "empty directory" in run(*export, fail=True)
    # Reconstruct the same scores from the archive, with no reserve or graph.
    replay = ["score-release", "--dir", exp_dir, "--pool", pool_p, "--model-json", model]
    scores = json.loads(subprocess.check_output([bin_path, *replay]))
    # Check counts and their use in the scores independently. Some faces
    # have no named witness and one query has no positive literals.
    support, queries, closures = (tmp_path / f"{stem}.json"
                                  for stem in ["support", "queries", "closures"])
    signed = [s["lits"] for s in scores] + [[1, 3, 5], [0, 2, 6, 11]]
    queries.write_text(json.dumps(signed))
    dump = ["dump-closures", "--pool", pool_p, "--queries", queries, "--out", closures]
    assert "--support-out" in run(*dump, "--pair-counts", fail=True)
    assert "--support-out" in run(*dump, "--both-signs", fail=True)
    run(*dump, "--support-out", support, "--pair-counts")
    counts = json.loads(support.read_text())
    columns, _ = check["profile_columns"](pool_data, 4)
    named_mask = sum(1 << i for i, p in enumerate(pool_data["profiles"]) if p["is_named"])
    assert counts["totals"] == [len(pool_data["profiles"]), named_mask.bit_count()]
    assert counts["pairs"] == [
        [[(left & right).bit_count(), (left & right & named_mask).bit_count()]
         for right in columns[:i+1]] for i, left in enumerate(columns)
    ]
    for q, values in zip(signed, counts["rows"], strict=True):
        assert dict(zip(counts["names"], values, strict=True)) == pytest.approx(
            check["support_features"](q, columns, named_mask))
    run(*dump, "--support-out", support, "--both-signs")
    counts = json.loads(support.read_text())
    assert len(counts["names"]) == 26
    for q, values in zip(signed, counts["rows"], strict=True):
        assert dict(zip(counts["names"], values, strict=True)) == pytest.approx(
            check["support_features"](q, columns, named_mask, both_signs=True))
    # Check order and contradictions across multiple solver batches.
    single = json.loads(closures.read_bytes())
    repeat = 1024 // (1 + len(signed)) + 1
    queries.write_text(json.dumps((signed + [[0, 1]]) * repeat))
    run(*dump)
    assert json.loads(closures.read_bytes()) == (single + [None]) * repeat
    profile_model = tmp_path / "with-support.json"
    augmented = json.loads(model.read_text())
    augmented.update(count_properties=pool_data["prop_ids"], numeric_features=[],
                     numeric_means=[], numeric_stds=[])
    augmented["strict_solve"]["weights"].update(
        {name: (i + 1) / 25 for i, name in enumerate(counts["names"])})
    with_profiles = [*replay[:-1], profile_model]
    for digest in [None, "wrong"]:
        profile_model.write_text(json.dumps(dict(augmented, pool_digest=digest)))
        assert "original pool digest" in run(*with_profiles, fail=True)
    augmented["pool_digest"] = counts["pool_digest"]
    profile_model.write_text(json.dumps(augmented))
    rescored = json.loads(subprocess.check_output([bin_path, *with_profiles]))
    assert len(rescored) == len(scores)
    for row, cl in zip(rescored, single[:-2], strict=True):
        assert row["p_strict_unsolved"] == pytest.approx(check["probability"](
            row["lits"], cl, pool_data["prop_ids"], augmented, cols=columns, named=named_mask
        ), abs=1e-12)
    for command in (choose, sweep, replay):
        assert "missing --holdout path" in run(*command, "--holdout", fail=True)
        assert "missing --holdout path" in run(*command, "--holdout", "--seed", "5", fail=True)
        assert "duplicate --holdout" in run(*command, "--holdout", holdout, "--holdout", holdout, fail=True)
    assert "holdout overlap" in run(*replay, "--holdout", holdout, fail=True)
    disjoint = tmp_path / "other-pilots.json"
    disjoint.write_text("[[0,6]]")
    assert json.loads(subprocess.check_output([bin_path, *replay, "--holdout", disjoint])) == scores
    # Removing one required sign gives a weaker, satisfiable question.
    # Excluding equivalences permits this, while excluding implications does not.
    weaker = [preferred[:-1]]
    disjoint.write_text(json.dumps(weaker))
    assert json.loads(subprocess.check_output([bin_path, *replay, "--holdout", disjoint])) == scores
    disjoint.write_text(json.dumps({"incomparable_to": [], "exclude_equivalent": weaker}))
    assert json.loads(subprocess.check_output([bin_path, *replay, "--holdout", disjoint])) == scores
    disjoint.write_text(json.dumps({"incomparable_to": [], "exclude_equivalent": [preferred]}))
    assert "holdout overlap" in run(*replay, "--holdout", disjoint, fail=True)
    disjoint.write_text(json.dumps({"incomparable_to": weaker, "exclude_equivalent": []}))
    assert "holdout overlap" in run(*replay, "--holdout", disjoint, fail=True)
    disjoint.write_text(json.dumps({"incomparable_to": weaker}))
    assert "holdout overlap" in run(*replay, "--holdout", disjoint, fail=True)
    assert "supplied holdout" in run("verify-portfolio", *graph, "--portfolio", sel_p,
                                     "--holdout", disjoint, fail=True)
    # Mixed policies apply a different test to each list, even without the graph.
    mixed = tmp_path / "mixed.json"
    mixed.write_text(json.dumps({"incomparable_to": [[0, 6]], "exclude_equivalent": weaker}))
    assert json.loads(subprocess.check_output([bin_path, *replay, "--holdout", mixed])) == scores
    for strict, repeats in ((weaker, [[0, 6]]), ([[0, 6]], [preferred])):
        mixed.write_text(json.dumps({"incomparable_to": strict, "exclude_equivalent": repeats}))
        assert "holdout overlap" in run(*replay, "--holdout", mixed, fail=True)
    original = json.loads(sel_p.read_text())["items"]
    assert [r["lits"] for r in scores] == [r["lits"] for r in original]
    assert [r["order_rank"] for r in scores] == [1, 2]
    assert [r["p_strict_unsolved"] >= 0.8 for r in scores] == [r["lits"] == preferred for r in original]
    wrong_pool = tmp_path / "wrong.bin"
    altered = tmp_path / "altered.json"
    altered.write_text(json.dumps(dict(kb, fingerprint="other")))
    run("build-pool", "--kb", altered, "--out", wrong_pool)
    unpinned = tmp_path / "unpinned.json"
    unpinned.write_text(json.dumps({"strict_solve": dict(intercept=0, weights={})}))
    assert "release and pool do not match" in run(
        "score-release", "--dir", exp_dir, "--pool", wrong_pool, "--model-json", unpinned, fail=True,
    )
    # The same KB, property indices and profile count can still give a
    # different pool, including when only a catalogue exclusion changes.
    altered.write_text(json.dumps({"excluded_queries": [[["p0", True], ["p1", False]]]}))
    run("build-pool", "--kb", kb_p, "--extra", altered, "--out", wrong_pool)
    assert "mined candidates do not match" in run(
        "filter-mined", "--pool", wrong_pool, "--mined", mined_p, "--out", limited, fail=True,
    )
    assert "pool, reserve and graph do not match" in run(
        "verify-portfolio", "--pool", wrong_pool, *graph[2:], "--portfolio", sel_p, fail=True,
    )
    assert "release and pool do not match" in run(
        "score-release", "--dir", exp_dir, "--pool", wrong_pool, "--model-json", model, fail=True,
    )
    # Must contain ONLY the clean standalone bundle files.
    assert sorted(p.name for p in exp_dir.iterdir()) == [
        "CANARY.txt", "CITATION.bib", "LICENSE", "README.md",
        "manifest.json", "properties.json", "questions.csv", "questions.jsonl",
    ]
    root = "tbe-eval-frontier-questions-v1.0.0"
    archive = tmp_path / f"{root}.tar.gz"
    pack_deterministic_tarball(exp_dir, archive, root)
    manifest, files = read_bundle(archive)
    assert manifest["dataset_id"] == "TBE-EVAL-FQ"
    assert all("role" not in prop for prop in json.loads(files["properties.json"]))
    assert files["CANARY.txt"].startswith(b"tbe-eval-frontier-questions-canary:")
    assert manifest["question_count"] == 2
    citation = files["CITATION.bib"].decode()
    assert citation.startswith(f"@misc{{{root},")
    assert "title = {{" + manifest["title"] + "} (v1.0.0)}" in citation
    assert manifest["git_commit"] in citation
    assert "https://topologybyexample.com/evaluations/frontier-questions/" in citation

    # The manifest is not its own trust anchor. Check the exact files and all representations.
    (exp_dir / "questions.csv").write_text("id,order_rank,query,statement_prose\n")
    manifest["files_sha256"]["questions.csv"] = hashlib.sha256((exp_dir / "questions.csv").read_bytes()).hexdigest()
    (exp_dir / "manifest.json").write_text(json.dumps(manifest))
    assert "CSV" in run("verify", "--dir", exp_dir, fail=True)
    pack_deterministic_tarball(exp_dir, archive, root)
    with pytest.raises(EvaluationError, match="CSV"):
        read_bundle(archive)
    (exp_dir / "ratings.json").write_text("[]")
    assert "eight" in run("verify", "--dir", exp_dir, fail=True)
    pack_deterministic_tarball(exp_dir, archive, root)
    with pytest.raises(EvaluationError, match="unexpected member"):
        read_bundle(archive)


def test_forward_calibration_uses_complete_pilots_without_prior_implications():
    folds = runpy.run_path(str(REPO_ROOT / "tools/frontier_calibration.py"))["forward_folds"]
    queries = [[0, 2 * i] for i in range(1, 7)]
    assert list(folds(queries, queries, 2, 2)) == [(2, 4), (4, 6)]
    for initial, block in [(0, 2), (2, 0), (3, 2), (6, 1)]:
        with pytest.raises(ValueError, match="complete pilots"):
            list(folds(queries, queries, initial, block))
    # This relation is inside the initial sample, never across a boundary.
    closures = [[0, 2, 4], *queries[1:]]
    assert list(folds(queries, closures, 2, 2)) == [(2, 4), (4, 6)]
    for source, target in [(0, 4), (4, 0), (2, 4), (4, 2)]:
        closed = queries.copy()
        closed[source] = sorted(set(queries[source] + queries[target]))
        with pytest.raises(ValueError, match="comparable"):
            list(folds(queries, closed, 2, 2))


def test_calibration_preserves_order_and_transforms_the_solve_logit():
    adjust = runpy.run_path(str(REPO_ROOT / "tools/frontier_calibration.py"))["calibrated_head"]
    head = dict(intercept=-0.25, weights={"r:+a": -0.5, "c:-b": 2, "w:min": 3})
    assert adjust(head, 0.5, 0.25) == dict(
        intercept=0.125, weights={"r:+a": -0.25, "c:-b": 1, "w:min": 1.5})
    assert head["intercept"] == -0.25 and head["weights"]["w:min"] == 3
    for slope, shift in [(0, 1), (-1, 0), (float("nan"), 0), (1, float("inf"))]:
        with pytest.raises(ValueError, match="positive slope"):
            adjust(head, slope, shift)


def test_frontier_prior_expansion_preserves_scores_on_an_enlarged_vocabulary():
    expand = runpy.run_path(str(REPO_ROOT / "tools/frontier_calibration.py"))["expand_prior"]
    score = runpy.run_path(str(REPO_ROOT / "notes/frontier-questions/crosscheck.py"))["probability"]
    ids = ["new", "a", "b"]
    prior = dict(
        count_properties=["b", "a"], numeric_features=["n:ar", "n:cs", "n:cn", "n:cp"],
        numeric_means=[2, 1, 1, 0], numeric_stds=[1, 2, 1, 0.5],
        strict_solve=dict(intercept=0.5, weights={
            "r:-new": 1, "c:+a": 0.5, "c:-new": -1, "n:ar": 0.2, "n:cs": -1, "n:cn": 1, "n:cp": -1,
        }),
    )
    # Both new signs count towards arity. Neither counts towards closure size.
    bias, weights = expand(prior, ids)
    assert bias == pytest.approx(-0.4)
    assert weights["r:-new"] == pytest.approx(1.2)
    assert weights["c:-new"] == -1 and weights["c:+new"] == 0
    assert weights["c:+a"] == -2 and weights["c:-b"] == 0.5
    folded = dict(count_properties=ids, numeric_features=[], numeric_means=[], numeric_stds=[],
                  strict_solve=dict(intercept=bias, weights=dict(weights)))
    for query, closure in [([1, 2], [1, 2, 5]), ([2, 4], [0, 2, 4]), ([5], [1, 3, 5])]:
        assert score(query, closure, ids, prior) == pytest.approx(score(query, closure, ids, folded))

    for bad in (["a", "a"], ["typo"], []):
        with pytest.raises(ValueError, match="vocabulary"):
            expand(dict(prior, count_properties=bad), ids)
    with pytest.raises(ValueError, match="weight"):
        expand(dict(prior, strict_solve=dict(intercept=0, weights={"c:+typo": 1})), ids)
    with pytest.raises(ValueError, match="standardisation"):
        expand(dict(prior, numeric_stds=[1, 2, 0, 3]), ids)


@pytest.mark.parametrize("count", [1_000, 10_000])
def test_frontier_calibration_blinds_and_balances_the_validation_draw(tmp_path, monkeypatch, count):
    calibration = runpy.run_path(str(REPO_ROOT / "tools" / "frontier_calibration.py"))
    args = SimpleNamespace(kb=tmp_path / "kb.json", metadata=tmp_path / "properties.json",
                           seed=17732601, out=tmp_path / "audit", holdout=None)
    props = {f"p{i}": dict(name=f"Property {i}", definition_prose="Definition", lean_expr="P X")
             for i in range(200)}
    args.kb.write_text(json.dumps(dict(fingerprint="test", properties=[dict(id=p) for p in props])))
    args.metadata.write_text(json.dumps(props))
    rows = [dict(lits=[2 * (i // 100), 201 + 2 * (i % 100)], order_rank=i + 1, component=i,
                 p_strict_unsolved=(i + 1) / (count + 1)) for i in range(count)]
    portfolio = dict(items=rows, kb_fingerprint="test", zero_shadow=True, metrics=dict(comparable_pairs=0))
    calibration["draw"](args, portfolio)
    key = {r["blind_id"]: r for r in json.loads((args.out / "key.json").read_text())}
    assert len(key) == len({r["order_rank"] for r in key.values()}) == 120
    assert all(r["stratum"] == (r["order_rank"] - 1) // (count // 5) for r in key.values())
    seen = set()
    for i in range(1, 4):
        folder = args.out / f"reader-{i}"
        batch = [json.loads(line) for line in (folder / "items.jsonl").read_text().splitlines()]
        assert len(batch) == 40
        for row in batch:
            assert set(row) == {"blind_id", "literals"}
            assert row["literals"][1].startswith("~")
            assert key[row["blind_id"]]["reader"] == i
            seen.add(row["blind_id"])
        for s in range(5):
            assert sum(key[r["blind_id"]]["stratum"] == s for r in batch) == 8
    assert seen == key.keys()
    # The archive supplies only the ranks, signed conditions and glossary.
    # Make sure the private key also replays without any selection diagnostics.
    with pytest.raises(ValueError, match="release order"):
        calibration["draw"](args, dict(portfolio, items=rows[::-1]))
    with pytest.raises(ValueError, match="release order"):
        calibration["draw"](args, dict(portfolio, items=rows[:-1]))
    with pytest.raises(ValueError, match="property codes"):
        calibration["draw"](args, dict(portfolio, items=[dict(rows[0], lits=[False, 201]), *rows[1:]]))
    args.items = tmp_path / "release"
    args.items.mkdir()
    (args.items / "manifest.json").write_text(json.dumps({"kb_fingerprint": "test"}))
    (args.items / "properties.json").write_text(json.dumps([dict(id=k, **v) for k, v in props.items()]))
    args.pool, args.model_json, args.binary = "pool.bin", "model.json", "tbe-frontier"
    args.holdout = tmp_path / "holdout.json"
    args.holdout.write_text(json.dumps({"incomparable_to": []}))

    def scores(cmd):
        assert cmd == ["tbe-frontier", "score-release", "--dir", args.items, "--pool", "pool.bin",
                       "--model-json", "model.json", "--holdout", args.holdout]
        return json.dumps([{k: v for k, v in r.items() if k != "component"} for r in rows])

    monkeypatch.setattr(subprocess, "check_output", scores)
    first, args.out = args.out, tmp_path / "replayed"
    calibration["draw_release"](args)
    for path in first.rglob("*"):
        if path.is_file():
            assert path.read_bytes() == (args.out / path.relative_to(first)).read_bytes()
    # Withhold all but 124, including a non-multiple of the number of
    # strata. The archive and portfolio must skip exactly the same rows.
    policy = dict(incomparable_to=[], exclude_equivalent=[],
                  only_as_written=[r["lits"] for r in rows[124:]])
    args.holdout.write_text(json.dumps(policy))
    args.out = tmp_path / "fresh"
    calibration["draw"](args, portfolio)
    fresh = (args.out / "key.json").read_bytes()
    ranks = {r["order_rank"] for r in json.loads(fresh)}
    assert len(ranks) == 120 and ranks <= set(range(1, 125))
    args.out = tmp_path / "fresh-archive"
    calibration["draw_release"](args)
    assert fresh == (args.out / "key.json").read_bytes()
    policy["only_as_written"].extend(r["lits"] for r in rows[119:124])
    args.holdout.write_text(json.dumps(policy))
    with pytest.raises(ValueError, match="too few fresh"):
        calibration["draw"](args, portfolio)
    args.holdout.write_text(json.dumps(dict(policy, only_as_written=[[0, 1]])))
    with pytest.raises(ValueError, match="invalid development"):
        calibration["draw"](args, portfolio)
    outcomes = calibration["outcomes"]
    ratings = [dict(blind_id=i, answer="UNSOLVED", verified=False) for i in reversed(key)]
    ratings[0].update(answer="YES")
    labels = outcomes(list(key.values()), ratings)
    assert labels["strict_solve"][-1] and not any(labels["verified_solve"])
    for bad in (ratings[1:], ratings + ratings[:1], [*ratings[:-1], dict(ratings[-1], verified=True)]):
        with pytest.raises(ValueError):
            outcomes(list(key.values()), bad)


def test_release_audit_preserves_first_attempts_and_counts_distinct_proof_outcomes():
    calibration = runpy.run_path(str(REPO_ROOT / "tools" / "frontier_calibration.py"))
    items = [dict(blind_id=i) for i in range(4)]
    answers = ["NO", "YES", "UNSOLVED", "INDEPENDENT"]
    ratings = [dict(blind_id=i, answer=a, immediate=i == 0, verified=True)
               for i, a in enumerate(answers)]
    checks = [dict(blind_id=i, answer=a, proof_supplied=i in (0, 1), verified=i == 1)
              for i, a in enumerate(answers)]
    outcomes = calibration["outcomes"]
    labels = outcomes(items, ratings[::-1], checks[1:] + checks[:1])
    assert labels["strict_solve"] == [True, True, False, True]
    assert labels["verified_solve"] == [False, True, False, False]
    assert calibration["audit_counts"](labels, range(4)) == dict(
        yes=1, no=1, independent=1, immediate=1, missing_proof=1, rejected_proof=1,
    )
    assert calibration["audit_counts"](labels, [1, 2]) == dict(
        yes=1, no=0, independent=0, immediate=0, missing_proof=0, rejected_proof=0,
    )
    for changes in (dict(answer="YES"), dict(blind_id=False), dict(proof_supplied=1)):
        with pytest.raises(ValueError):
            outcomes(items, ratings, [dict(checks[0], **changes), *checks[1:]])
    for bad in (checks[1:], checks + checks[:1], [*checks[:3], dict(checks[3], verified=True)],
                [*checks[:2], dict(checks[2], proof_supplied=True), checks[3]]):
        with pytest.raises(ValueError):
            outcomes(items, ratings, bad)
    for immediate in (True, None):
        with pytest.raises(ValueError):
            outcomes(items, [*ratings[:2], dict(ratings[2], immediate=immediate), ratings[3]], checks)


def _make_eval_fixture(tmp_path: Path, *, sha_override: str | None = None, version: str = "1.0.0") -> tuple[Path, Path]:
    evals_dir = tmp_path / "evaluations"
    ds_dir = evals_dir / "sample-eval"
    rel_dir = ds_dir / "releases"
    rel_dir.mkdir(parents=True)
    src = tmp_path / "src"
    src.mkdir()
    canary = "tbe-eval-sample-eval-canary:00000000-0000-0000-0000-000000000000"
    question = dict(
        id="TEST-0001", order_rank=1, literals=["a", "~b"], query="exists(x, a(x) & ~b(x))",
        statement_prose="A and not B?", lean_statement="P ∧ ¬ Q", lean_imports=["Test"], topics=[],
    )
    for name in ("README.md", "LICENSE"):
        (src / name).write_text("test\n")
    (src / "CITATION.bib").write_text(f"@misc{{sample-v{version}, title = {{Sample}}}}\n")
    (src / "CANARY.txt").write_text(canary + "\n")
    (src / "properties.json").write_text(json.dumps([
        dict(id=p, name=p.upper(), definition_prose=f"Definition of {p}.", lean_expr=expr,
             lean_pos=f"({expr})", lean_neg=f"¬({expr})", lean_modules=["Test"],
             phrase_pos=f"is {p}", phrase_neg=f"is not {p}")
        for p, expr in [("a", "P"), ("b", "Q")]
    ]))
    (src / "questions.jsonl").write_text(json.dumps(question) + "\n")
    (src / "questions.csv").write_text(
        'id,order_rank,query,statement_prose\nTEST-0001,1,"exists(x, a(x) & ~b(x))",A and not B?\n'
    )
    (src / "manifest.json").write_text(json.dumps(dict(
        dataset_id="TEST", slug="sample-eval", version=version, title="Sample Evaluation",
        question_count=1, property_count=2, git_commit="a" * 40, mathlib_rev="b" * 40,
        kb_fingerprint="test", pool_blake3="c" * 64,
        zero_shadow=True, files_sha256={f.name: hashlib.sha256(f.read_bytes()).hexdigest() for f in src.iterdir()},
    )))
    tar_path = rel_dir / f"tbe-eval-sample-eval-v{version}.tar.gz"
    digest = pack_deterministic_tarball(src, tar_path, archive_root=f"tbe-eval-sample-eval-v{version}")
    (ds_dir / "page.md").write_text("Overview paragraph.\n", encoding="utf-8")
    (ds_dir / "dataset.yaml").write_text(
        f"slug: sample-eval\n"
        f"title: Sample Evaluation\n"
        f"short_title: Sample\n"
        f"version: \"{version}\"\n"
        f"date: \"2026-12-25\"\n"
        f"summary: A test evaluation dataset.\n"
        f"zero_shadow: true\n"
        f"canary_guid: '{canary}'\n"
        f"schema_files: {json.dumps(sorted(BUNDLE_FILES))}\n"
        f"license: CC-BY-4.0 / Apache-2.0\n"
        f"versions:\n"
        f"  - version: \"{version}\"\n"
        f"    date: \"2026-12-25\"\n"
        f"    summary: Initial release.\n"
        f"    tarball: releases/{tar_path.name}\n"
        f"    sha256: \"{sha_override or digest}\"\n"
        f"    size_bytes: {tar_path.stat().st_size}\n"
        f"    question_count: 1\n",
        encoding="utf-8",
    )
    return evals_dir, tar_path


def test_evaluations_manifest_and_sha_verification(tmp_path: Path) -> None:
    assert parse_semver("1.2.3") == (1, 2, 3)
    with pytest.raises(EvaluationError):
        parse_semver("v1.0")

    evals_dir, tar_path = _make_eval_fixture(tmp_path)
    ds = discover_evaluations(evals_dir, require_tarballs=True)
    assert len(ds) == 1
    assert ds[0].slug == "sample-eval"
    assert ds[0].zero_shadow is True
    assert ds[0].latest_release.question_count == 1
    assert ds[0].tarball_href == f"evaluations/sample-eval/{tar_path.name}"

    bad_dir, _ = _make_eval_fixture(tmp_path / "bad", sha_override="0" * 64)
    with pytest.raises(EvaluationError, match="sha256 mismatch"):
        discover_evaluations(bad_dir, require_tarballs=True)


@pytest.mark.parametrize("before,after", [
    ("zero_shadow: true", "zero_shadow: 'false'"),
    ("question_count: 1", "question_count: 2"),
    ("tbe-eval-sample-eval-canary", "tbe-eval-other-canary"),
    ("tarball: releases/", "tarball: releases/../"),
    ("sha256: ", "unrecognised: "),
])
def test_evaluations_reject_inconsistent_yaml(tmp_path, before, after):
    root, _ = _make_eval_fixture(tmp_path)
    manifest = root / "sample-eval/dataset.yaml"
    manifest.write_text(manifest.read_text().replace(before, after))
    with pytest.raises(EvaluationError):
        discover_evaluations(root, require_tarballs=True)


@pytest.mark.parametrize("unlisted", ["new-version", "no-manifest"])
def test_evaluations_require_every_published_archive_to_be_listed(tmp_path, unlisted):
    root, path = _make_eval_fixture(tmp_path)
    if unlisted == "no-manifest":
        (root / "sample-eval/dataset.yaml").unlink()
    else:
        path.with_name(path.name.replace("1.0.0", "2.0.0")).write_bytes(path.read_bytes())
    with pytest.raises(EvaluationError, match="unlisted release"):
        discover_evaluations(root, require_tarballs=True)


@pytest.mark.parametrize("file,changes", [
    ("manifest.json", {"git_commit": "HEAD"}),
    ("manifest.json", {"question_count": True}),
    ("manifest.json", {"ratings": []}),
    ("properties.json", {"difficulty": 1.0}),
    ("questions.jsonl", {"order_rank": True}),
    ("questions.jsonl", {"topics": ["answer"]}),
    ("questions.jsonl", {"lean_statement": ["P"]}),
])
def test_evaluations_reject_invalid_schema_even_with_fresh_checksums(tmp_path, file, changes):
    _, path = _make_eval_fixture(tmp_path)
    src = tmp_path / "src"
    target = src / file
    doc = json.loads(target.read_bytes())
    (doc[0] if file == "properties.json" else doc).update(changes)
    target.write_text(json.dumps(doc))
    if file != "manifest.json":
        meta = src / "manifest.json"
        manifest = json.loads(meta.read_bytes())
        manifest["files_sha256"][file] = hashlib.sha256(target.read_bytes()).hexdigest()
        meta.write_text(json.dumps(manifest))
    pack_deterministic_tarball(src, path, path.name.removesuffix(".tar.gz"))
    with pytest.raises(EvaluationError):
        read_bundle(path)


def test_incremental_site_refreshes_evaluation_page_and_links(tmp_path):
    from test_incremental_site import _make_minimal_content
    from topology_by_example.site.build import SiteConfig, build_site

    root, archive = _make_eval_fixture(tmp_path)
    content = tmp_path / "content"
    _make_minimal_content(content)
    cfg = SiteConfig(lean_dir=None, monographs_source_dir=None, journal_dir=None,
                     open_problems_catalogue=None, evaluations_dir=root)
    out = tmp_path / "site"
    page = out / "evaluations/sample-eval/index.html"
    build_site(out, content, cfg, with_sources=False, incremental=True, cache_dir=tmp_path / "cache")
    assert hashlib.sha256(archive.read_bytes()).hexdigest() in page.read_text()
    assert (page.parent / archive.name).read_bytes() == archive.read_bytes()
    citation = read_bundle(archive)[1]["CITATION.bib"]
    assert (page.parent / "sample-eval.bib").read_bytes() == citation
    assert (page.parent / "tbe-eval-sample-eval-v1.0.0.bib").read_bytes() == citation
    (root / "sample-eval/page.md").write_text("Revised description.")
    build_site(out, content, cfg, with_sources=False, incremental=True, cache_dir=tmp_path / "cache")
    assert "Revised description." in page.read_text()


def test_evaluations_release_immutability_check(tmp_path: Path) -> None:
    repo = tmp_path / "repo"
    rel = repo / "evaluations" / "demo" / "releases"
    rel.mkdir(parents=True)
    tar = rel / "tbe-eval-demo-v1.0.0.tar.gz"
    tar.write_bytes(b"v1-original")
    env = {"GIT_AUTHOR_NAME": "t", "GIT_AUTHOR_EMAIL": "t@e", "GIT_COMMITTER_NAME": "t", "GIT_COMMITTER_EMAIL": "t@e"}
    subprocess.run(["git", "init", "-b", "main"], cwd=repo, check=True, capture_output=True)
    subprocess.run(["git", "add", "."], cwd=repo, check=True)
    subprocess.run(["git", "commit", "-m", "base"], cwd=repo, check=True, env=env, capture_output=True)
    subprocess.run(["git", "checkout", "-b", "add-v2"], cwd=repo, check=True, capture_output=True)

    # Adding a new release tarball is allowed.
    (rel / "tbe-eval-demo-v2.0.0.tar.gz").write_bytes(b"v2-new")
    subprocess.run(["git", "add", "."], cwd=repo, check=True)
    subprocess.run(["git", "commit", "-m", "add v2"], cwd=repo, check=True, env=env, capture_output=True)
    check_releases_immutable(repo, "main")

    # Modifying an existing release tarball must fail.
    tar.write_bytes(b"v1-tampered")
    subprocess.run(["git", "add", "."], cwd=repo, check=True)
    subprocess.run(["git", "commit", "-m", "tamper v1"], cwd=repo, check=True, env=env, capture_output=True)
    with pytest.raises(EvaluationError, match="Immutable evaluation release"):
        check_releases_immutable(repo, "main")
