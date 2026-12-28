"""The finite sum counters count outputs, even when summands are only partly known."""

from itertools import combinations, product
from random import Random
from shutil import which
from types import SimpleNamespace

import pytest

from topology_by_example import finite_sums as sums
from topology_by_example.profile_dag import TheoryCNF, exact_sum_semilattice_count


def brute_outputs(rows, marker):
    outputs = set()
    for size in range(1, len(rows) + 1):
        for choice in combinations(rows, size):
            result = "".join("1" if "1" in col else "?" if "?" in col else "0"
                             for col in zip(*choice, strict=True))
            if "?" not in result and (not marker or result.endswith("1")):
                outputs.add(result)
    return outputs


def brute(rows, marker):
    return len(brute_outputs(rows, marker))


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


def test_cnf_projection_after_certification():
    for rows, marker in small_examples():
        if not rows:
            continue
        keep = range(0, len(next(iter(rows))), 2)
        projected = {out[::2] for out in brute_outputs(rows, marker)}
        assert sums.count_cnf(rows, marker, project=keep) == len(projected)
    assert sums.count_cnf({"00", "1?"}, 0, project=[0]) == 1
    assert sums.count_cnf({"0", "1"}, 0) == 2
    for bad in ([], [-1], [2]):
        with pytest.raises(ValueError, match="projection"):
            sums.count_cnf({"00"}, 0, project=bad)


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


def test_backbone_cache_preserves_partial_rows_and_first_occurrence():
    props = ("a", "b", "c", "hidden")
    th = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    rows = [{p: v for p, v in zip(props, signs, strict=True) if v is not None}
            for signs in product((None, False, True), repeat=len(props))]
    reordered = [dict(reversed(row.items())) for row in reversed(rows)]
    result = list(sums.forced_rows(th, rows + reordered))
    assert result == rows
    result[-1].clear()
    assert list(sums.forced_rows(th, reordered)) == list(reversed(rows))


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


def test_nested_refinements_preserve_partly_known_orbits(monkeypatch):
    orbit = sums.GROUPS[0]
    size, countable, torsion = sums.GROUP_SIZES
    props = ("a", orbit, size, countable, torsion, sums.HFPP, "connected", "subsingleton", sums.EMPTY)
    theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    content = SimpleNamespace(properties={p: SimpleNamespace(lean_invariant="inv") for p in props})
    engine = SimpleNamespace(content=content, theory=theory)
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {"a": True})
    base = {sums.EMPTY: False, "a": True, "connected": True, "subsingleton": False,
            sums.HFPP: True, orbit: True}
    finite = base | {size: True, countable: True, torsion: True}
    large = finite | {size: False, countable: False}
    # Within each marker branch, two orbit signs are certified. Only the
    # positive sign splits by size. The fourth row lacks the earlier sign.
    partial = base | {orbit: False}
    unknown = {p: v for p, v in (large | {torsion: False}).items() if p != orbit}
    total, info = sums.count_projections(engine, props, [finite, large, partial, unknown])
    assert total == 6
    assert info["group_refinements"] == [2, 2]
    # Size alone is eligible if orbit is outside the target.
    small = ("a", size, countable, torsion)
    total, info = sums.count_projections(engine, small, [finite, large, partial, unknown])
    assert total == 3
    assert info["group_refinements"] == [2]
    # A hypothetical global size law must not be counted a second time.
    assert sums.count_projections(engine, small, [finite, large, partial, unknown],
                                  trial_rules=[(size, "AND")])[0] == 3


@pytest.mark.parametrize("certificate", [
    {sums.FG: True}, {sums.EULER: True}, {"noetherian": True},
    {"pseudocompact": True, "open-components": True},
])
def test_finite_clopen_eligibility(certificate):
    assert sums._finite_clopens(certificate)
    for p in certificate:
        assert not sums._finite_clopens(certificate | {p: False})


def test_euler_correction_needs_a_marker_distinct_from_the_figure_eight(monkeypatch):
    orbit = sums.GROUPS[0]
    size = sums.GROUP_SIZES[0]
    props = (sums.FG, "a", orbit, size, sums.HFPP, sums.EULER, sums.EMPTY,
             "connected", "subsingleton")
    theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    content = SimpleNamespace(properties={p: SimpleNamespace(lean_invariant="inv") for p in props})
    engine = SimpleNamespace(content=content, theory=theory)
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {sums.FG: True, "a": True})
    point = {sums.FG: True, sums.EMPTY: False, "a": True, orbit: True, size: True,
             "connected": True, "subsingleton": True, sums.HFPP: True}
    eight = point | {"a": False, size: False, "subsingleton": False}
    named = [("figure-eight", True, eight), ("one-point-space", True, point)]
    # Varying the multiplicities forces a and size false, keeps FG true
    # and allows either orbit sign. An unknown a is harmless here.
    partial = {k: v for k, v in (point | {orbit: False}).items() if k != "a"}
    rows = [point, eight, partial, point | {sums.FG: False}]
    baseline = sums.count_projections(engine, props, rows)[0]
    total, info = sums.count_projections(engine, props, rows, named=named)
    assert info["euler_refinement"] == 2
    assert total == baseline + 2
    # Asking about a known law leaves the comparison baseline unchanged.
    assert sums.count_projections(engine, props, rows, named=named,
                                  trial_rules=[(sums.FG, "AND")])[0] == total
    # A hypothetical global Euler law would absorb the distinction.
    _, trial = sums.count_projections(engine, props, rows, named=named,
                                      trial_rules=[(sums.EULER, "AND")])
    assert "euler_refinement" not in trial
    assert sums.count_projections(engine, props, rows, named=named[:1])[0] == baseline
    conditional = [named[0], ("one-point-space", False, point)]
    assert sums.count_projections(engine, props, rows, named=conditional)[0] == baseline
    # Without the observed Euler sign, correction cannot distinguish any outputs.
    target = tuple(p for p in props if p != sums.EULER)
    assert sums.count_projections(engine, target, rows, named=named)[0] == baseline


def test_three_disjoint_euler_corrections(monkeypatch):
    isolated = "has-isolated-point"
    hspace = "h-space"
    laws = {sums.FG: True, isolated: False, hspace: False, "a": False, "b": False, "c": False}
    props = (*laws, sums.HFPP, sums.EULER, sums.EMPTY, "connected", "subsingleton")
    theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    content = SimpleNamespace(properties={p: SimpleNamespace(lean_invariant="inv") for p in props})
    engine = SimpleNamespace(content=content, theory=theory)
    monkeypatch.setattr(sums, "sum_laws", lambda *args: laws)
    neutral = laws | {sums.EMPTY: False, "connected": True, "subsingleton": False, sums.HFPP: False}
    point = neutral | {isolated: True, hspace: True, "subsingleton": True, sums.HFPP: True}
    eight = neutral | {"a": True}
    interval = neutral | {hspace: True}
    sphere = neutral | {"b": True}
    marker = neutral | {"c": True, sums.HFPP: True}
    named = [("one-point-space", True, point), ("figure-eight", True, eight),
             ("unit-interval", True, interval), ("sphere", True, sphere)]

    def counts(extra, names=named):
        rows = [point, eight, interval, sphere, extra, *(row for _, _, row in names)]
        layout, cases = sums._sum_cases(engine, props, rows, named=names)
        values = sums._count_cases(layout, cases)
        total, info = sums.combine_sums(sums.SumLayout.from_json(layout.to_json()), values)
        parts = [values[f"fixed:{i}"] for _, i in layout.euler]
        assert sum(parts) == info["euler_refinement"]
        assert total == sums.count_projections(engine, props, rows)[0] + sum(parts)
        return parts

    # The point and interval allow both b signs. The sphere forces b.
    # The extra summand supplies c, which is mandatory for a marked sum.
    assert counts(marker) == [4, 4, 2, 2, 2, 1]
    # A correction cannot also be the unique distinguished component.
    assert counts(interval | {sums.HFPP: True}) == [2, 2, 1, 2, 0, 0]
    assert counts(sphere | {sums.HFPP: True}) == [2, 2, 1, 1, 1, 0]
    # Unknown absence must not pass a negative test. A point can force
    # the isolated-point sign, but neither of the other corrections can.
    partial = {k: v for k, v in marker.items() if k != isolated}
    assert counts(partial) == [4, 2, 1, 2, 0, 0]
    assert counts(marker, named[:2]) == [4, 2]
    assert counts(marker, named[:2] + [("unit-interval", False, interval)]) == [4, 2]

    # Nor can it be the figure-eight shared by all three corrections.
    assert counts(eight | {sums.HFPP: True}) == [2, 2, 1, 0, 0, 0]

    def replaced(name, row):
        return [(sid, zfc, row if sid == name else v) for sid, zfc, v in named]

    # Drop a correction that makes its own separating change, or whose
    # separator an earlier one leaves open. Drop one with an unknown sign.
    assert counts(marker, replaced("unit-interval", interval | {isolated: True})) == [4, 2, 2, 1]
    assert counts(marker, replaced("unit-interval", interval | {hspace: False})) == [4, 8, 2, 4]
    assert counts(marker, replaced("sphere", {k: v for k, v in sphere.items() if k != "b"})) == [4, 4, 2, 2]

    # With no observed isolated-point column the first two projections
    # need not be disjoint. With neither separator only the point remains.
    del laws[isolated]
    assert counts(marker) == [4, 2, 2, 1]
    del laws[hspace]
    assert counts(marker) == [4, 2]


@pytest.mark.parametrize("extras", [(), sums.GROUPS, sums.GROUPS + sums.GROUP_SIZES])
def test_marked_euler_correction_requires_a_known_difference(monkeypatch, extras):
    props = (sums.FG, "a", "b", *extras, sums.HFPP, sums.EULER, sums.EMPTY,
             "connected", "subsingleton")
    theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    content = SimpleNamespace(properties={p: SimpleNamespace(lean_invariant="inv") for p in props})
    engine = SimpleNamespace(content=content, theory=theory)
    laws = {sums.FG: True, "a": True, "b": True}
    monkeypatch.setattr(sums, "sum_laws", lambda *args: laws)
    point = {sums.FG: True, sums.EMPTY: False, "a": True, "b": True, "connected": True,
             "subsingleton": True, sums.HFPP: True, **dict.fromkeys(extras, True)}
    eight = point | {"a": False, "subsingleton": False}
    named = [("figure-eight", True, eight), ("one-point-space", True, point)]
    # The only difference from the figure-eight is a coordinate deleted by
    # the correction. The marker may also supply a required change itself.
    distinct = eight | {"a": True}
    other = eight | {"b": False}
    partial = {k: v for k, v in distinct.items() if k != "a"}
    for markers, expected in [
        ([], 1), ([partial], 1), ([distinct], 2), ([other], 3),
        ([distinct, other], 4), ([distinct | {sums.FG: False}], 1),
    ]:
        rows = [point, eight, *markers]
        baseline = sums.count_projections(engine, props, rows)[0]
        layout, cases = sums._sum_cases(engine, props, rows, named=named)
        restored = sums.SumLayout.from_json(layout.to_json())
        assert restored == layout
        total, info = sums.combine_sums(restored, sums._count_cases(restored, cases))
        assert info["euler_refinement"] == expected
        assert total == baseline + expected


@pytest.mark.parametrize("avoids", [False, True])
def test_marked_euler_correction_keeps_products_that_avoid_the_marker(monkeypatch, avoids):
    props = (sums.FG, "a", "b", sums.HFPP, sums.EULER, sums.EMPTY, "connected", "subsingleton")
    theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    content = SimpleNamespace(properties={p: SimpleNamespace(lean_invariant="inv") for p in props})
    engine = SimpleNamespace(content=content, theory=theory, operators={"product": None})
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {sums.FG: True, "a": True, "b": True})
    point = {sums.FG: True, sums.EMPTY: False, "a": True, "b": True, "connected": True,
             "subsingleton": True, sums.HFPP: True}
    eight = point | {"a": False, "subsingleton": False}
    marker = eight | {"a": True}
    named = [("figure-eight", True, eight), ("one-point-space", True, point)]
    # A disconnected product supplies b. Only a certificate that it avoids
    # the marker makes it usable with HFPP.
    product = {sums.FG: True, sums.EMPTY: False, "a": True, "b": False, "connected": False}
    batch = [product], frozenset({0} if avoids else ())
    monkeypatch.setattr("topology_by_example.sum_witnesses.extension_product_batches",
                        lambda *args, **kwargs: ())
    monkeypatch.setattr("topology_by_example.sum_witnesses.construction_batches",
                        lambda *args, share, **kwargs: [batch] if share == "unary" else [])
    _, info = sums.count_projections(engine, props, [point, eight, marker], named=named)
    # Both signs of b without HFPP. With HFPP, b needs the certificate.
    assert info["euler_refinement"] == (4 if avoids else 3)


def test_euler_uses_partly_known_group_signs_and_survives_sharding(monkeypatch):
    from dataclasses import replace

    from topology_by_example.connected_images import Image

    orbit = sums.GROUPS[0]
    props = (sums.FG, "a", orbit, sums.HFPP, sums.EULER, sums.EMPTY, "connected", "subsingleton")
    theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    content = SimpleNamespace(properties={p: SimpleNamespace(lean_invariant="inv") for p in props})
    engine = SimpleNamespace(content=content, theory=theory)
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {sums.FG: True, "a": True})
    monkeypatch.setattr("topology_by_example.connected_images.connected_images", lambda *args: [
        Image("open", ("a",), {sums.HFPP: True}),
    ])
    point = {sums.FG: True, sums.EMPTY: False, "a": True, orbit: True,
             "connected": True, "subsingleton": True, sums.HFPP: True}
    eight = point | {"a": False, "subsingleton": False, sums.HFPP: False}
    named = [("one-point-space", True, point), ("figure-eight", True, eight)]
    marker = point | {"subsingleton": False}
    del marker[orbit]
    rows = [point, eight, marker]
    # The only marker differs from the eight on a deleted coordinate.
    # No supplier certifies the missing orbit change yet.
    assert sums.count_projections(engine, props, rows, named=named)[1]["euler_refinement"] == 1
    rows.append(eight | {orbit: False})
    before, old = sums.count_projections(engine, props, rows)
    counts = {}
    for part in sums.SUM_PARTS:
        layout, shard = sums.count_projections_part(engine, props, rows, part, named=named)
        counts.update(shard)
    total, info = sums.combine_sums(layout, counts)
    # Two unmarked signatures and one marked. The marked signature was
    # absent at the orbit layer, which excluded the only marker.
    assert info["group_refinements"][1] == 0
    assert info["euler_refinement"] == 3
    assert total == before + 3
    assert info["marker_cap"] == old["marker_cap"] == 1
    assert info["connected_gain"] == old["connected_gain"] == 1
    # In a split context the unconditional refinements are added only once.
    guarded = counts | {"ch:0": 10, "ch:1": 5, "not-ch:0": 2}
    _, combined = sums.combine_sums(replace(layout, conditional=True), guarded)
    assert combined["conditional_count"] == 17 + sum(info["group_refinements"]) + 3
    # Even with partial inputs there are at most two orbit signs per old leaf.
    invalid = counts | {f"fixed:{dict(layout.euler)[1]}": 2 * counts["zfc:1"] + 1}
    with pytest.raises(ValueError, match="inconsistent Euler"):
        sums.combine_sums(layout, invalid)


def test_named_constructions_inherit_carriers_transitively():
    from topology_by_example.profile_seeds import formal_carriers

    def space(*args, lean=None):
        return SimpleNamespace(lean=lean, operator="op" if args else None, args=args)

    content = SimpleNamespace(operators={"op": SimpleNamespace(lean="F X", stub=False)},
                              spaces={"a": space(lean="A"), "b": space(), "c": space("a"),
                                      "d": space("c"), "e": space("b")})
    assert formal_carriers(content) == {"a", "c", "d"}


def test_compaction_preserves_outputs():
    # The zero term witnesses the empty set. A supplied bit replaced by '?'
    # must stay in the support even after its cheaper supplier is found.
    assert sums._compact({"000", "1?0", "?10", "111"}) == {"000", "110", "??1"}
    for rows, marker in small_examples():
        assert brute_outputs(sums._compact(rows), marker) == brute_outputs(rows, marker)


def test_product_inputs_on_both_branches(monkeypatch):
    from topology_by_example.profile_dag import OperatorEngine

    p, q = sums.GROUPS
    props = ("a", p, q, sums.EMPTY, sums.HFPP, "connected", "subsingleton")
    theory = TheoryCNF(props, {s: i for i, s in enumerate(props, 1)}, (), {})
    op = SimpleNamespace(arity=2, lean="X × Y", stub=False)
    # The synthetic product has a marker and reverses a. Its two group
    # properties are copied from the first factor under the same guards.
    result = {sums.EMPTY: False, sums.HFPP: True, "connected": True,
              "subsingleton": False, "a": False}
    clauses = [(("result", s, v),) for s, v in result.items()]
    clauses.extend((("arg1", s, not v), ("result", s, v)) for s in (p, q) for v in (True, False))
    transfer = SimpleNamespace(kind="transfer", operator="product", status="lean", axioms=(),
                               conditions=(("arg1", "nonempty"), ("arg2", "nontrivial")),
                               rule=None, clauses=clauses)
    content = SimpleNamespace(slices={}, operators={"product": op}, theorems={"t": transfer},
                              properties={s: SimpleNamespace(lean_invariant="inv") for s in props})
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {"a": True})
    base = {sums.EMPTY: False, "a": True, p: True, q: True}
    other = ("other", True, base | {p: False})
    partner = base | {"subsingleton": False}
    name = sums.PRODUCT_PARTNERS[0]

    def count(right=partner, *, zfc=True, left=other):
        with OperatorEngine(content, theory) as engine:
            return exact_sum_semilattice_count(engine, props, [(name, zfc, right), left])

    total, info = count()
    # One original row and two products distinguished by p. Both products
    # witness each HFPP sign. The original does not qualify as a marker.
    assert total == 5
    assert info["group_refinements"] == [1, 1]
    assert count(left=("other", False, other[2]))[0] == 3
    assert count(zfc=False)[0] == 1
    assert count(base)[0] == 1  # missing transfer guard
    assert count(partner | {sums.EMPTY: True})[0] == 1
    transfer.axioms = ("ch",)
    assert count()[0] == 1
    transfer.axioms = ()
    transfer.clauses.append((("result", "a", True),))
    with pytest.raises(ValueError, match="inconsistent product"):
        count()
    transfer.clauses.pop()
    op.stub = True
    assert count()[0] == 1
    op.stub, op.lean = False, None
    assert count()[0] == 1


def test_product_propagation_agrees_between_estimates_and_snapshots():
    from dataclasses import replace

    from topology_by_example.profile_dag import OperatorEngine

    # (p or q) and (p or not q) entail p. The redundant third clause
    # makes p available by unit propagation when a is false.
    props = ("p", "q", "a", sums.EMPTY)
    clauses = ((1, 2), (1, -2), (1, 3))
    full = TheoryCNF(props, {s: i for i, s in enumerate(props, 1)}, clauses, {})
    reduced = replace(full, zfc_clauses=sums.irredundant_prefix(clauses))
    op = SimpleNamespace(arity=2, lean="X × Y", stub=False)
    transfer = SimpleNamespace(kind="transfer", operator="product", status="lean", axioms=(),
                               conditions=(("arg1", "nonempty"),), rule=None,
                               clauses=[(("result", "a", False),), (("result", sums.EMPTY, False),)])
    content = SimpleNamespace(operators={"product": op}, theorems={"t": transfer})
    rows = [{sums.EMPTY: False}]

    def products(theory):
        with OperatorEngine(content, theory) as engine:
            return list(sums._product_batches(engine, rows, rows))

    assert products(full) == products(reduced) == [([{"a": False, sums.EMPTY: False}], set())]


def test_native_product_rows_agree_with_the_python_propagation(monkeypatch):
    from itertools import product

    from topology_by_example import profile_dag
    from topology_by_example.profile_dag import OperatorEngine

    if profile_dag._NATIVE_UNIT is None:
        pytest.skip("needs the Rust extension")
    # "u" is a unit of the theory, and "missing" has no variable in it.
    props = ("a", "b", "u", sums.EMPTY, "connected", sums.HFPP)
    theory = TheoryCNF(props, {s: i for i, s in enumerate(props, 1)}, ((3,), (-1, 2)), {})
    op = SimpleNamespace(arity=2, lean="X × Y", stub=False)
    clauses = [
        (("result", sums.EMPTY, False),),
        (("arg1", "a", False), ("arg2", "b", False), ("result", "a", True)),
        (("arg1", "a", True), ("result", "b", False)),
        (("arg1", "connected", False), ("arg2", "connected", False), ("result", "connected", True)),
        (("arg1", sums.HFPP, True), ("result", sums.HFPP, False)),
        (("arg2", sums.HFPP, True), ("result", sums.HFPP, False)),
    ]
    transfer = SimpleNamespace(kind="transfer", operator="product", status="lean", axioms=(),
                               conditions=(), rule=None, clauses=clauses)
    content = SimpleNamespace(operators={"product": op}, theorems={"t": transfer})
    rows = []
    for values in product((None, False, True), repeat=4):
        row = {p: v for p, v in zip(("a", "b", "connected", sums.HFPP), values) if v is not None}
        if not (row.get("a") and row.get("b") is False):
            rows.append(row | {sums.EMPTY: False})
    code = sums.RowCode({"a": True, "u": True, "missing": False}, ("b",))

    def coded():
        with OperatorEngine(content, theory) as engine:
            (found,) = sums._product_batches(engine, rows, rows, code=code)
            return found

    native = coded()
    monkeypatch.setattr(OperatorEngine, "coded_results", lambda *args: None)
    assert coded() == native
    assert len(native) > 5 and {avoids for _, avoids in native} == {False, True}


@pytest.mark.parametrize("side", ["left", "right"])
def test_product_supplier_avoiding_every_marker(monkeypatch, side):
    from topology_by_example.profile_dag import OperatorEngine

    props = ("a", sums.EMPTY, sums.HFPP, "connected", "subsingleton")
    theory = TheoryCNF(props, {s: i for i, s in enumerate(props, 1)}, (), {})
    # The product supplies a change without either connectedness certificate.
    op = SimpleNamespace(arity=2, lean="{arg1} × {arg2}", stub=False)
    clauses = [(("result", "a", False),), (("result", sums.EMPTY, False),)]
    transfer = SimpleNamespace(kind="transfer", operator="product", status="lean", axioms=(),
                               conditions=(("arg1", "nonempty"),), rule=None, clauses=clauses)
    content = SimpleNamespace(slices={}, operators={"product": op}, theorems={"t": transfer},
                              properties={s: SimpleNamespace(lean_invariant="inv") for s in props})
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {"a": True})
    base = {sums.EMPTY: False, "a": True}
    marker = base | {"connected": True, "subsingleton": False, sums.HFPP: True}
    moving = {"connected": True, sums.HFPP: False}

    def count(extra, *, zfc=True, include_marker=True):
        left, right = ("other", zfc, base | extra), (sums.PRODUCT_PARTNERS[0], True, base)
        if side == "right":
            left, right = ("other", True, base), (sums.PRODUCT_PARTNERS[0], zfc, base | extra)
        originals = [left, right]
        if include_marker:
            originals.append(("marker", True, marker))
        with OperatorEngine(content, theory) as engine:
            return exact_sum_semilattice_count(engine, props, originals)[1]

    assert count(moving)["hfpp"] == 2
    assert count(moving, include_marker=False)["hfpp"] == 0
    assert count(moving, zfc=False)["hfpp"] == 1
    assert count({"connected": True})["hfpp"] == 1
    assert count({sums.HFPP: False})["hfpp"] == 1
    assert count(moving | {sums.EMPTY: True})["hfpp"] == 1
    clauses.pop()  # Product nonemptiness no longer certified.
    assert count(moving)["hfpp"] == 1
    clauses.append((("result", sums.HFPP, True),))
    with pytest.raises(ValueError, match="fixed-point-free"):
        count(moving)


def test_marker_avoidance_only_applies_to_its_product_and_ordinary_branch():
    p = sums.GROUPS[0]
    base = {sums.EMPTY: False, "finite": True, p: True}
    rows = [base | {"a": True}, base | {"a": False}]
    cases = list(sums._projection_cases(rows, {"a": True}, ("a",), True, (p,),
                                        avoids_marker={1}))
    # Finite inputs qualify for the unmarked refinement, but the positive
    # refinement still requires connectedness or total disconnectedness.
    assert cases == [({"0", "1"}, False), ({"10"}, True),
                     ({"0", "1"}, False), ({"00", "10"}, False),
                     (set(), True), (set(), True)]
