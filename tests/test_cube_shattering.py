"""Check the strong cube search and replay against small truth tables."""

from importlib.util import module_from_spec, spec_from_file_location
from itertools import product
from pathlib import Path
from random import Random

import pytest

spec = spec_from_file_location(
    "cube_search", Path(__file__).parents[1] / "notes" / "cube-shattering" / "search.py"
)
search = module_from_spec(spec)
spec.loader.exec_module(search)

itemsets_spec = spec_from_file_location("cube_itemsets", Path(search.__file__).with_name("itemsets.py"))
itemsets = module_from_spec(itemsets_spec)
itemsets_spec.loader.exec_module(itemsets)


def test_rule_ranking_prefers_breadth_then_loss(tmp_path):
    path = tmp_path / "cubes.jsonl"
    path.write_text(
        '{"true":["b","d","e"],"free":["a","c"]}\n'
        '{"true":["e"],"free":["a","c"]}\n'
        '{"true":[],"free":["b","d"]}\n',
        encoding="utf-8",
    )
    census = itemsets.Census.read(path, list("abcde"))
    ranked = census.rank(["b => ~e", "a => ~c", "a => a", "e => ~a"])
    assert [(r["rule"], r["cubes_cut"], r["mean_loss"]) for r in ranked] == [
        ("e => ~a", 2, "1/2"),
        ("a => ~c", 2, "1/4"),
        ("b => ~e", 1, "1"),
        ("a => a", 0, None),
    ]
    assert [r["fixed_contradictions"] for r in ranked] == [0, 0, 1, 0]


def test_full_projection_does_not_give_a_strong_cube():
    # Either bit can vary if the other follows it, but neither can vary alone.
    equality = [(-1, 2), (1, -2)]
    with pytest.raises(ValueError, match="falsified"):
        search.check(2, equality, {1})
    assert sorted(map(sorted, search.maxima(2, equality))) == [[-2, -1], [1, 2]]


def test_exclusion_can_kill_the_fixed_assignment():
    cubes = list(search.maxima(3, [(1, 2)]))
    assert search.union_counts(3, list(map(search.pack, cubes)), [(-1,)]) == (6, 2)
    assert search.surviving_dimension(3, {1}, [(-1,)]) is None
    assert search.surviving_dimension(3, {2}, [(-1,)]) == 1


def test_retiring_a_cube_leaves_overlapping_cubes_eligible():
    # a ∨ (b ∧ ¬c) has one 2-cube and one maximal 1-cube.
    base = [(1, 2), (1, -3)]
    assert list(search.maxima(3, base)) == [{1}]
    assert list(search.maxima(3, base, retired=[{1}])) == [{2, -3}]
    assert list(search.maxima(3, base, retired=[{1}, {2, -3}])) == []
    assert list(search.maxima(3, [], retired=[set()])) == []
    assert list(search.maxima(3, base)) == [{1}]


def test_retirement_requires_evidence_and_an_intact_cube():
    names = ["a", "b", "c", "d"]
    record = search.sample_record(names, {1, -2})
    assert search.retirement(record, names, [(1,)]) is None
    samples = record["samples"]
    assert len(samples) == 4
    assert {tuple(sample["true"]) for sample in samples} == {(), ("c",), ("d",), ("c", "d")}
    record["status"] = "provisional"
    for sample in samples:
        sample.update(outcome="realised", evidence="construction")
    assert search.retirement(record, names, [(1,)]) == {1, -2}
    with pytest.raises(ValueError, match="falsified"):
        search.retirement(record, names, [(3,)])
    with pytest.raises(ValueError, match="partition"):
        search.retirement(record, names + ["e"], [])
    with pytest.raises(ValueError, match="distinct"):
        search.retirement(dict(record, samples=samples[:-1] + [samples[0]]), names, [])
    with pytest.raises(ValueError, match="Too few"):
        search.retirement(dict(record, samples=samples[:-1]), names, [])
    samples[0]["outcome"] = "unresolved"
    with pytest.raises(ValueError, match="witness"):
        search.retirement(record, names, [])
    record["status"] = "certified"
    with pytest.raises(ValueError, match="construction"):
        search.retirement(record, names, [])
    record["evidence"] = "uniform construction"
    assert search.retirement(record, names, []) == {1, -2}
    assert len(search.sample_record(names, set())["samples"]) == 5


def test_union_of_overlapping_cubes_with_gaps_and_repeated_terms():
    # The first coordinate separates two groups. The fifth is fixed only
    # in one group, and some new clauses mention previously unused bits.
    cubes = [{1, 5}, {1, -5}, {-1, 2}, {-1, 2}, {-1, 2, 4}]
    packed = list(map(search.pack, cubes))
    assert search.union_counts(6, packed, []) == (48, 48)
    assert search.union_counts(6, packed, [(6,), (-1, 3)]) == (48, 16)
    assert search.union_counts(6, packed, [()]) == (48, 0)
    assert search.union_counts(6, [], []) == (0, 0)
    assert search.union_counts(6, [0], [(2, 4), (-2, 5)]) == (64, 32)


def test_census_and_replay_against_all_completions():
    rng = Random(20261218)
    for n in range(1, 6):
        def clauses():
            return [tuple(rng.choice((-i, i)) for i in rng.sample(range(1, n + 1), rng.randint(1, n)))
                    for _ in range(rng.randrange(8))]

        def assignments(values):
            return [frozenset(i * v for i, v in enumerate(a, 1) if v)
                    for a in product(values, repeat=n)]

        rows = assignments((-1, 1))
        partial = assignments((-1, 0, 1))
        completions = {f: {row for row in rows if f <= row} for f in partial}
        for _ in range(12):
            base, added = clauses(), clauses()
            models = {row for row in rows if all(row.intersection(c) for c in base)}
            valid = [f for f in partial if completions[f] <= models]
            size = min(map(len, valid), default=None)
            expected = [f for f in valid if len(f) == size]
            found = list(search.maxima(n, base))
            assert len(found) == len(expected)
            assert set(map(frozenset, found)) == set(expected)
            if not found:
                continue

            retired = expected[::2]
            remaining = [f for f in valid if not any(r <= f for r in retired)]
            next_size = min(map(len, remaining), default=None)
            unretired = list(search.maxima(n, base, retired=retired))
            assert set(map(frozenset, unretired)) == {f for f in remaining if len(f) == next_size}

            # Blocking a projected pattern has to distinguish fixed false from free.
            projected = list(search.maxima(n, base, [1]))
            states = [f.intersection({1, -1}) for f in expected]
            assert len(projected) == len(set(states))
            assert {frozenset(f & {1, -1}) for f in projected} == set(states)

            left = {row for row in models if all(row.intersection(c) for c in added)}
            union = set().union(*(completions[f] for f in expected))
            packed = list(map(search.pack, found))
            assert list(map(search.unpack, packed)) == found
            assert search.union_counts(n, packed, added) == (len(union), len(union & left))
            for f in expected:
                assert search.survivors(n, f, added) == len(completions[f] & left)
                dimensions = [n - len(g) for g in valid if f <= g and completions[g] <= left]
                assert search.surviving_dimension(n, f, added) == max(dimensions, default=None)
