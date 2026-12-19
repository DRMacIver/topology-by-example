"""The finite sum counters count outputs, even when summands are only partly known."""

from itertools import combinations
from random import Random
from shutil import which
from types import SimpleNamespace

import pytest

from topology_by_example import finite_sums as sums
from topology_by_example.profile_dag import TheoryCNF, exact_sum_semilattice_count


def brute(rows, marker):
    outputs = set()
    for size in range(1, len(rows) + 1):
        for choice in combinations(rows, size):
            result = "".join("1" if "1" in col else "?" if "?" in col else "0"
                             for col in zip(*choice, strict=True))
            if "?" not in result and (not marker or result.endswith("1")):
                outputs.add(result)
    return len(outputs)


def small_examples():
    yield set(), False
    yield {"0"}, False
    yield {"0"}, True
    yield {"1?", "?1"}, True
    yield {"0?", "?0"}, False
    yield {"11", "10", "01"}, False
    rng = Random(5431)
    for _ in range(120):
        width = rng.randint(1, 9)
        yield {"".join(rng.choices("01?", k=width)) for _ in range(rng.randint(1, 7))}, rng.choice([False, True])


def test_cnf_agrees_with_all_nonempty_subsets():
    examples = list(small_examples())
    assert sums.count_matrices(examples, native=False) == [brute(*case) for case in examples]


@pytest.mark.skipif(not which("g++"), reason="optional native counter needs g++")
def test_native_agrees_with_all_nonempty_subsets_and_large_cases():
    examples = list(small_examples())
    expected = [brute(*case) for case in examples]
    for n in (64, 130, 256):
        examples.append(({format(1 << i, f"0{n}b") for i in range(64)}, True))
        expected.append(1 << 63)
    # The answer outgrows the native counter. Only this case needs the CNF fallback.
    examples.append(({"0" * 65} | {format(1 << i, "065b") for i in range(65)}, False))
    expected.append(1 << 65)
    examples.append(({format(i, "09b") for i in range(512)}, False))
    expected.append(512)
    assert sums.count_matrices(examples, native=True) == expected


def test_backbone_requires_all_completions():
    # a forces b and forbids c. d stays free even if the first model sets it.
    th = TheoryCNF(("b", "a", "c", "d"), dict(a=1, b=2, c=3, d=4),
                   ((-1, 2), (-1, -3)), {("ch",): ((4,),)})
    row = {"a": True}
    assert list(sums.forced_rows(th, [row, row, {}])) == [dict(a=True, b=True, c=False), {}]
    assert row == {"a": True}
    with pytest.raises(ValueError, match="inconsistent sum input"):
        list(sums.forced_rows(th, [dict(a=True, b=False)]))


def test_marker_guard_and_prior_projection(monkeypatch):
    props = ("a", "b", sums.HFPP, "connected", "subsingleton", "totally-disconnected", sums.EMPTY)
    theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    invariant = SimpleNamespace(lean_invariant="invariant")
    content = SimpleNamespace(properties={"a": invariant, "b": invariant}, slices={})
    engine = SimpleNamespace(content=content, theory=theory)
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {"a": True, "b": False})
    marker = {sums.EMPTY: False, sums.HFPP: True, "connected": True, "subsingleton": False, "a": True}
    supplier = {sums.EMPTY: False, "totally-disconnected": True, "a": False, "b": True}
    other = {sums.EMPTY: False, "a": True, "b": False}
    empty = {sums.EMPTY: True, "a": False, "b": False}
    rows = [marker, supplier, other, empty]
    # The marker has unknown b. It fits the supplier's output only.
    assert sums.count_projections(engine, props, rows)[0] == 3
    assert sums.count_projections(engine, ("a", "b"), rows)[0] == 2
    assert sums.count_projections(engine, props, rows, extra_keep_sets=[["a"]])[0] == 4
    assert sums.count_projections(engine, props, [marker | {"subsingleton": True}, supplier])[0] == 1
    assert sums.count_projections(engine, props, [marker, supplier | {"totally-disconnected": False}])[0] == 1
    invariant.lean_invariant = None
    assert sums.count_projections(engine, props, rows)[0] == 2
    conditional = [("M", False, marker), ("S", True, supplier)]
    assert exact_sum_semilattice_count(engine, props, conditional)[0] == 1
    with pytest.raises(ValueError, match="conditional sums"):
        exact_sum_semilattice_count(engine, props, conditional, zfc_only=False)


def test_refinement_counts_only_extra_distinctions(monkeypatch):
    p, q = sums.GROUPS
    props = ("a", p, q, sums.HFPP, "connected", "subsingleton", "finite", sums.EMPTY)
    theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    content = SimpleNamespace(properties={pid: SimpleNamespace(lean_invariant="inv") for pid in props})
    engine = SimpleNamespace(content=content, theory=theory)
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {"a": True})
    base = {sums.EMPTY: False, "a": True, p: True, q: True}
    marker = base | {"connected": True, "subsingleton": False, sums.HFPP: True}
    finite = base | {"finite": True, p: False}
    unknown = {sums.EMPTY: False, "connected": True, "a": False, q: False}
    # The finite example lacks a connectedness or total disconnectedness
    # certificate, so it splits only the unmarked output. Unknown p does not
    # certify an extra distinction. The last input has no clopen bound.
    rows = [marker, finite, unknown, base | {q: False}]
    total, info = sums.count_projections(engine, props, rows)
    assert (total, info["group_refinements"]) == (5, [1, 0])
    rows[1]["connected"] = True
    total, info = sums.count_projections(engine, props, rows)
    assert (total, info["group_refinements"]) == (6, [1, 1])


def test_named_constructions_inherit_carriers_transitively():
    from topology_by_example.profile_seeds import formal_carriers

    def space(*args, lean=None):
        return SimpleNamespace(lean=lean, operator="op" if args else None, args=args)

    content = SimpleNamespace(operators={"op": SimpleNamespace(lean="F X", stub=False)},
                              spaces={"a": space(lean="A"), "b": space(), "c": space("a"),
                                      "d": space("c"), "e": space("b")})
    assert formal_carriers(content) == {"a", "c", "d"}
