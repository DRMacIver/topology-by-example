"""Compare the cube certificates with direct construction on small ternary pools."""

from contextlib import nullcontext
from functools import partial
from itertools import combinations, product
import json
import os
from pathlib import Path
from random import Random

import pytest

from forked import run_pool
from topology_by_example.cube_growth import Sums, Witnesses
from topology_by_example.cube_recipes import (
    COMPACT_OPEN, _conditional_result, _face_counts, _upward_count, additional_suppliers,
    correction_laws, group_laws, matrix, replay, replay_cover, replay_euler_matrix, replay_euler_split,
    replay_many,
)
from topology_by_example.finite_sums import EMPTY, EULER, FG, GROUP_SIZES, HFPP, count_cnf, sum_laws
from topology_by_example.full_cubes import Frontier, Pool, contexts
from topology_by_example.profile_dag import OperatorEngine, TheoryCNF, extract_theory_cnf

#: (size, file, how many faces it covers), of the aspherical and of the orbit certificates
ASPHERICAL_FACES = [(3, "triples", 768), (4, "quadruples", 9444)]
ORBIT_FACES = [(3, "orbit-triples", 655), (4, "orbit-quadruples", 7405)]

_SHARED_REAL_ENGINE: tuple[object, OperatorEngine] | None = None


@pytest.fixture(scope="module", autouse=True)
def _close_shared_real_engine():
    global _SHARED_REAL_ENGINE
    try:
        yield
    finally:
        if _SHARED_REAL_ENGINE is not None:
            _SHARED_REAL_ENGINE[1].close()
            _SHARED_REAL_ENGINE = None


def _real_engine(real_content):
    """Module-scoped read-only OperatorEngine for `real_content`, avoiding 39 redundant rebuilds."""
    global _SHARED_REAL_ENGINE
    if _SHARED_REAL_ENGINE is None or _SHARED_REAL_ENGINE[0] is not real_content:
        if _SHARED_REAL_ENGINE is not None:
            _SHARED_REAL_ENGINE[1].close()
        _SHARED_REAL_ENGINE = (real_content, OperatorEngine(real_content, extract_theory_cnf(real_content)))
    return nullcontext(_SHARED_REAL_ENGINE[1])


def _assert_cube_check(results: dict[str, str] | None, name: str, fn) -> None:
    if results is None:
        fn()
        return
    err = results[name]
    if err:
        raise AssertionError(err)


@pytest.fixture(scope="module")
def _parallel_heavy_cubes(request, real_content) -> dict[str, str] | None:
    """Run the heaviest independent read-only cube checks concurrently across 4 forked workers."""
    n_workers = min(4, os.process_cpu_count() or 1)
    if (
        n_workers <= 1
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or len(request.session.items) < 8
    ):
        return None
    # Build the shared OperatorEngine, ZFC space rows, and sum_laws cache once before forking so
    # all 4 workers share them copy-on-write instead of running ~500 SAT solves per worker.
    from topology_by_example.content import prefetch_space_rows

    prefetch_space_rows(real_content, real_content.spaces)
    with _real_engine(real_content) as engine:
        sum_laws(engine, engine.theory.all_props)
    selected = {
        item.originalname
        for item in request.session.items
        if item.fspath.basename == "test_full_cubes.py"
    }
    # the last list of faces of each kind is far longer than the others
    aspherical = [(f"aspherical_{size}", partial(_check_aspherical_faces, real_content, size, name, total))
                  for size, name, total in ASPHERICAL_FACES]
    orbit = [(f"orbit_{size}", partial(_check_orbit_faces, real_content, size, name, total))
             for size, name, total in ORBIT_FACES]
    extra = [(name, partial(_EXTRA_CUBE_ORIGINALS[name], real_content))
             for name in EXTRA_CUBES if name in selected]
    # Each worker takes the next check when it has done one, the longest first.
    tasks: list[tuple[str, object]] = [
        ("marked_euler_split_main", partial(_check_marked_euler_split_main, real_content)),
        ("doubled_star", partial(_check_doubled_star_refinements, real_content)),
        *aspherical[-1:],
        *extra[:1],
        *orbit[-1:],
        ("marked_euler_split_agree", partial(_check_marked_euler_split_agree, real_content)),
        *extra[1:3],
        ("search_and_bound", _check_search_and_bound),
        ("growth_marker", _check_growth_marker),
        *aspherical[:-1],
        *orbit[:-1],
        ("marked_euler_matrix", partial(_check_marked_euler_matrix, real_content)),
        *extra[3:],
    ]
    results = run_pool([check for _, check in tasks], n_workers)
    return {name: error for (name, _), (error, _) in zip(tasks, results, strict=True)}


#: further tests of the real content alone that the workers run, the longest first
EXTRA_CUBES = (
    "test_sequential_retraction_excludes_five_additions",
    "test_catalogue_cube_replays",
    "test_group_markers_cover_every_combination",
    "test_eighteen_direct_group_triples",
    "test_private_leaves_and_weak_local_compactness",
    "test_finite_euler_correction_with_torsion_homeomorphisms",
    "test_private_extension_faces",
    "test_chain_stars_are_not_weakly_lindelof",
    "test_descending_and_fortissimo_intervals",
)
_EXTRA_CUBE_ORIGINALS: dict[str, object] = {}


def subsets(items):
    for i in range(len(items) + 1):
        yield from combinations(items, i)


def test_opposite_face_overlap():
    # Every family on three axes, with another two axes always free.
    supports = [frozenset(s) for s in subsets(range(3))]
    for family in subsets(supports):
        expected = sum(any(s <= row for s in family) for row in supports)
        assert _upward_count(5, family) == 4 * expected


def test_joint_faces_match_direct_enumeration():
    rng = Random(70)
    supports = [frozenset(s) for s in subsets(range(4))]
    for _ in range(100):
        suppliers = {p: rng.sample(supports, rng.randrange(6)) for p in "abc"}
        faces = _face_counts(4, suppliers)
        for flips in subsets(suppliers):
            expected = sum(all(any(c <= row for c in suppliers[p]) for p in flips)
                           for row in supports)
            assert faces.get(flips, 0) == expected


def brute(rows, indices):
    outputs = set()
    for chosen in subsets(rows):
        if chosen:
            outputs.add(tuple(max((row[i] for row in chosen), key="0?1".index) for i in indices))
    return set(product("01", repeat=len(indices))) <= outputs


def test_search_and_bound_agree_with_all_sums(_parallel_heavy_cubes):
    _assert_cube_check(_parallel_heavy_cubes, "search_and_bound", _check_search_and_bound)


def _check_search_and_bound():
    rng = Random(117)
    for _ in range(35):
        props = tuple(range(rng.randint(1, 6)))
        rows = ["".join(rng.choices("01?", k=len(props))) for _ in range(rng.randint(1, 6))]
        pool = Pool(props, rows)
        best = 0
        for indices in subsets(props):
            expected = brute(rows, indices)
            assert all(pool.build(indices).witnesses) == expected
            if expected:
                best = max(best, len(indices))
        cube, _, done = pool.search(restarts=1, swaps=0, nodes=1000)
        assert done and len(cube.properties) == best
        assert not pool.candidates(cube, props)
        cube, _, done = pool.grow(restarts=1, swaps=0)
        assert done and len(cube.properties) == best
        assert brute(rows, cube.properties)
        ties, _ = pool.maxima(restarts=1, swaps=0)
        assert ties == [s for s in subsets(props) if len(s) == best and brute(rows, s)]
        for size in range(len(props) + 2):
            layer, _ = pool.layer(size)
            assert layer == [s for s in combinations(props, size) if brute(rows, s)]


def test_branch_visits_only_constructible_prefixes():
    class CheckedPool(Pool):
        def append(self, cube, p):
            assert all(cube.witnesses)
            return super().append(cube, p)

    # Every triple works. The a-supplier has to change one other bit.
    rows = ["0000", "1100", "1010", "1001", "0100", "0010", "0001"]
    pool = CheckedPool("abcd", rows)
    with pytest.raises(ValueError, match="budget"):
        pool.grow(nodes=-1)
    assert not pool.grow(nodes=0, restarts=1, swaps=0)[2]
    cube, visited, complete = pool.grow(restarts=1, swaps=0)
    assert visited and complete and len(cube.properties) == 3
    assert pool.maxima()[0] == list(combinations("abcd", 3))
    assert pool.layer(2)[0] == list(combinations("abcd", 2))
    assert pool.layer(4)[0] == []
    with pytest.raises(ValueError, match="smaller"):
        pool.layer(1, required="ab")
    with pytest.raises(ValueError, match="witnesses"):
        pool.layer(4, required="abcd")


def test_growth_respects_required_axes_and_a_common_marker(_parallel_heavy_cubes):
    _assert_cube_check(_parallel_heavy_cubes, "growth_marker", _check_growth_marker)


def _check_growth_marker():
    rng = Random(372)
    for _ in range(80):
        props = tuple(range(7))
        rows = ["00000001"] + [
            "".join(rng.choices("01?", weights=(5, 3, 1), k=7)) + rng.choice("01")
            for _ in range(15)
        ]
        pool = Pool(props, rows, marked=True)
        feasible = [s for s in subsets(props) if all(pool.build(s).witnesses)]
        required = rng.choice(feasible)
        best = max(len(s) for s in feasible if set(required) <= set(s))
        cube, _, done = pool.grow(required=required, restarts=1, swaps=0)
        assert done and len(cube.properties) == best
        assert set(required) <= set(cube.properties) and all(cube.witnesses)
        ties, _ = pool.maxima(required=required, restarts=1, swaps=0)
        assert ties == [s for s in feasible if len(s) == best and set(required) <= set(s)]
        for size in range(len(required), best + 1):
            layer, _ = pool.layer(size, required=required)
            assert layer == [s for s in feasible if len(s) == size and set(required) <= set(s)]


def test_swaps_markers_and_required_properties():
    # Only the first row is an eligible marker. It must stay neutral.
    rows = ["0011", "1000", "0100", "0000"]
    pool = Pool(("a", "b", "c"), rows, marked=True)
    cube, _, complete = pool.search(required=["a"])
    assert complete
    assert cube.certificate("MABC", marked=True) == {"marker": "M", "changes": {"a": "A", "b": "B"}}
    with pytest.raises(ValueError, match="missing witnesses"):
        pool.search(required=["c"])
    with pytest.raises(ValueError, match="duplicate"):
        pool.build(["a", "a"])
    with pytest.raises(ValueError, match="eligible"):
        Pool(("a",), ["00"], marked=True)


def test_budget_does_not_claim_a_global_optimum():
    pool = Pool(("a", "b", "c"), ["000", "100", "011"])
    cube, visited, done = pool.search(nodes=0)
    assert visited == 0 and not done
    assert not pool.candidates(cube, pool.properties)


def test_holding_a_future_coordinate_neutral_filters_even_unknowns(monkeypatch):
    row = {"empty-space-property": False, "a": True}
    seeds = [("unknown", row, False), ("wrong", row | {"b": True}, False),
             ("usable", row | {"b": False}, False)]
    monkeypatch.setattr("topology_by_example.cube_recipes.suppliers", lambda *_: seeds)
    assert matrix(None, {"a": True}, marked=False, expanded=False,
                  preserve={"b": False}) == (("0",), ("usable",))


def test_compact_open_search_needs_a_common_admissible_class(monkeypatch):
    row = {"empty-space-property": False, COMPACT_OPEN: True}
    seeds = [("unchecked", row, False), ("connected", row | {"connected": True}, False),
             ("finite", row | {"finite": True, COMPACT_OPEN: False}, False)]
    monkeypatch.setattr("topology_by_example.cube_recipes.suppliers", lambda *_: seeds)
    assert matrix(None, {COMPACT_OPEN: True}, marked=False, expanded=False) == (
        ("0", "1"), ("connected", "finite"))
    with pytest.raises(ValueError, match="compact-open coordinate"):
        matrix(None, {"a": True}, marked=False, expanded=False, repeat="unused")
    for axis in ("finitely-many-orbits", *GROUP_SIZES):
        assert matrix(None, {axis: True}, marked=False, expanded=False) == (("?",), ("connected",))
        with pytest.raises(ValueError, match="among restricted group laws"):
            matrix(None, {COMPACT_OPEN: True}, marked=False, expanded=False,
                   repeat="unused", preserve={axis: True})


def test_group_search_requires_connected_suppliers_preserving_all_axes(monkeypatch):
    row = {"empty-space-property": False, "connected": True, COMPACT_OPEN: True, "a": False}
    seeds = [("disconnected", row | {"connected": False}, False),
             ("changes two", row | {COMPACT_OPEN: False}, False), ("usable", row, False)]
    monkeypatch.setattr("topology_by_example.cube_recipes.suppliers", lambda *_: seeds)
    assert matrix(None, {"a": True}, marked=False, expanded=False, groups=[COMPACT_OPEN]) == (
        ("0", "1"), (None, "usable"))


def theory(*props):
    return TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})


def test_independent_contexts_hidden_variables_and_minimal_cores():
    th = theory("a", "b", "aux", "c")
    # The same projected a is possible with opposing values of the hidden variable.
    regimes = [((), ()), (("ch",), [(-1, 3), (-3, -2)]), (("~ch",), [(-1, -3)])]
    with Frontier(th, regimes) as sat:
        assert sat.obstruction({"a": True}) is None
        bad = sat.obstruction({"c": False, "b": True, "a": True})
        assert bad == {"assumptions": ["ch"], "forbidden": {"a": True, "b": True}}
        assert sat.obstruction({"a": True, "b": True}) == bad
        assert sat.obstruction({"a": False, "b": True}) is None
        result = sat.probe({"a": True}, samples=5, seed=7)
        assert result["excluded"]["b"] == bad and "c" in result["pending"]
        # Leave uncounted properties out of the possible additions, but not out of the theory.
        result = sat.probe({"a": True}, samples=5, seed=7, properties=["a", "b", "c"])
        assert result["excluded"] == {"b": bad} and result["pending"] == ["c"]
    with pytest.raises(ValueError, match="inconsistent"):
        Frontier(th, [((), [(1,), (-1,)])])


def test_deferred_and_missing_corners_are_not_exclusions():
    props = ("a", "b", "c", "d", "e", "f")
    laws = {p: p != "c" for p in props}
    pool = Pool(props, ["000000", "100000", "010000", "001000", "000100"])
    with Frontier(theory(*props), [((), ())]) as sat:
        result = sat.extensions(pool, pool.build(["a", "b"]), laws, [["a", "e"]])
        assert result["validated"] == ["c", "d"]
        assert result["deferred"] == {"e": ["a", "e"]}
        assert result["pending"]["f"]["minimal"] == ("f",)
        assert not sat.cores


def test_conflicts_bound_joint_extensions_and_keep_the_old_coordinates():
    props = ("a", "b", "c", "d", "e")
    # With a true, b, c and d are pairwise incompatible as new coordinates,
    # even though each extension alone is possible. Either value of e is free.
    clauses = ((-1, 2, -3), (-1, -2, 4), (-1, -3, 4))
    th = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, clauses, {})
    with Frontier(th, [((), clauses)]) as sat:
        result = sat.probe({"a": False}, samples=0, seed=0, pairs=True)
        assert result["pending"] == list(props[1:])
        assert result["upper_dimension"] == 3
        assert len(result["conflicts"]) == 3
        assert all(edge["forbidden"]["a"] for edge in result["conflicts"])
        assert sat.pair_bound([], [{}]) == (0, [])


def test_exact_extension_allows_hidden_choices_and_finds_higher_arity_conflicts():
    # h must track a in one regime and its complement in the other.
    # Only a joint request for b, c and d can detect the last clause.
    th = theory("a", "b", "c", "d", "h")
    left = ((-1, 5), (1, -5))
    right = ((1, 5), (-1, -5), (-2, -3, -4))
    with Frontier(th, [(("left",), left), (("right",), right)]) as sat:
        result = sat.probe({"a": True}, samples=0, seed=0, pairs=True, exact=True)
        assert result["conflicts"] == [] and result["pending"] == ["b", "c", "d"]
        projection = result["sat_projection"]
        assert projection["dimension"] == result["upper_dimension"] == 3
        assert len(projection["additions"]) == 2
        assert projection["learned"] == [
            {"assumptions": ["right"], "forbidden": dict.fromkeys("bcd", True)}]
        assert [c["calls"] for c in projection["checks"]] == [3, 3]
        with pytest.raises(ValueError, match="starting cube"):
            sat.exact_bound({"a": True, "h": False}, [])


def test_exact_projections_match_explicit_completions():
    rng = Random(533)
    th = theory("a", "b", "c", "d", "e")
    for _ in range(30):
        regimes = []
        completions = []
        for name in ("left", "right"):
            clauses = []
            for _ in range(7):
                i, j, k = rng.sample(range(1, 6), 3)
                clauses.append((-i, rng.choice([j, -j]), rng.choice([k, -k])))
            regimes.append(((name,), clauses))
            completions.append([bits for bits in product((False, True), repeat=5)
                                if all(any(bits[abs(x)-1] == (x > 0) for x in clause)
                                       for clause in clauses)])
        full = [axes for axes in subsets(th.all_props)
                if all(len({tuple(bits[th.var[p]-1] for p in axes) for bits in rows})
                       == 2 ** len(axes) for rows in completions)]
        with Frontier(th, regimes) as sat:
            result = sat.exact_bound({}, th.all_props)
        assert tuple(result["additions"]) in full
        assert result["dimension"] == max(map(len, full))


def test_only_the_last_corner_of_a_triple_is_missing():
    pool = Pool(("a", "b", "c"), ["000", "100", "010", "101", "011"])
    cube = pool.build(["a", "b"])
    laws = {"a": True, "b": True, "c": False}
    with Frontier(theory("a", "b", "c"), [((), ())]) as sat:
        result = sat.extensions(pool, cube, laws)
        assert result["pending"]["c"] == {
            "missing": [{"a": True, "b": True, "c": True}], "minimal": ("a", "b", "c")}
        assert not result["excluded"]


@pytest.mark.integration
def test_small_cover_obstruction_in_its_own_consistency_regime(real_content):
    th = extract_theory_cnf(real_content)
    common = {"weakly-locally-compact": True, "density-at-most-c": True,
              "meta-lindelof": True, "collectionwise-hausdorff": False}
    guard = "diamond-for-stationary-systems"
    guarded = [(g, clauses) for g, clauses in contexts(real_content, th) if guard in g]
    with Frontier(th, guarded) as sat:
        for p in ("normal", "weakly-infinite-dimensional"):
            row = common | {p: True}
            obstruction = sat.obstruction(row)
            assert obstruction and guard in obstruction["assumptions"]
            assert obstruction["forbidden"].items() <= row.items()


@pytest.mark.integration
def test_sequential_retraction_excludes_five_additions(real_content):
    th = extract_theory_cnf(real_content)
    common = dict.fromkeys((
        "t0", "collectionwise-hausdorff", "countable-dimensional", "countably-metacompact",
        "radial", "countable-tightness", "weakly-locally-compact", "has-isolated-point",
        "cozero-complemented", "semilocally-contractible",
    ), True)
    with Frontier(th, contexts(real_content, th)) as sat:
        assert sat.obstruction(common | {EULER: True}) is None
        for p in ("connected", "path-connected", "sigma-connected", "has-cut-point", "h-space"):
            row = common | ({p: False} if p == "h-space" else {p: True, EULER: True})
            obstruction = sat.obstruction(row)
            assert obstruction and not obstruction["assumptions"]
            assert obstruction["forbidden"].items() <= row.items()


@pytest.mark.integration
def test_private_extension_faces(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    with _real_engine(real_content) as engine:
        name = "private-extension(nat-upper-alexandrov)"
        _, row, _ = next(additional_suppliers(engine, [name]))
        assert row["baire"] and row["semiregular"] and row[COMPACT_OPEN]
        assert not row["d-space"] and not row["well-filtered"] and not row["quasi-sober"]
        for size, coord in ((27, "baire"), (24, COMPACT_OPEN)):
            proof = json.loads((directory / f"leaves{size}.json").read_text())
            changes = proof["changes"].copy()
            leaves = changes.pop("quasi-sober")
            for p in ("well-filtered", "quasi-sober"):
                axes = replay(engine, dict(proof, changes=changes | {p: leaves}))
                assert len(axes) == size and axes[p] and axes["semiregular"] and axes[coord]


@pytest.mark.integration
def test_eighteen_direct_group_triples(real_content):
    path = Path(__file__).parents[1] / "notes/full-cubes/rows/extension-triples.json"
    alpha = ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
    size = "cardinality-at-most-2-to-c"
    with _real_engine(real_content) as engine:
        rows = list(additional_suppliers(engine, json.loads(path.read_text())))
        for p, q, others in (
            ("abelian-homeomorphism-group", size, (*alpha, "countable-dimensional")),
            ("countable-homeomorphism-group", EULER, (*alpha, size)),
            ("finitely-many-orbits", EULER, (*alpha, size)),
        ):
            for r in others:
                observed = {(v[p], v[q], v[r]) for _, v, _ in rows if {p, q, r} <= v.keys()}
                assert observed == set(product((False, True), repeat=3)), (p, q, r)


@pytest.mark.integration
@pytest.mark.parametrize("size, filename, total", ORBIT_FACES)
def test_orbit_triples_and_quadruples_over_all_ten_wings(real_content, size, filename, total, _parallel_heavy_cubes):
    _assert_cube_check(
        _parallel_heavy_cubes,
        f"orbit_{size}",
        lambda: _check_orbit_faces(real_content, size, filename, total),
    )


def _check_orbit_faces(real_content, size, filename, total):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    names = json.loads((directory / f"rows/{filename}.json").read_text())
    sample = json.loads((directory / "wings32.json").read_text())
    orbit = "finitely-many-orbits"
    common = (set(sample["changes"]) - {"alpha-4", "quasi-sober"}) | {EULER, HFPP}
    faces = {tuple(sorted((orbit, *face)))
             for alpha in ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
             for order in ("well-filtered", "quasi-sober")
             for face in combinations(common | {alpha, order}, size - 1)}
    assert len(faces) == total
    with _real_engine(real_content) as engine:
        sources = list(additional_suppliers(engine, names))
        props = set().union(*faces) - {EULER, HFPP}
        laws = sum_laws(engine, sorted(props)) | {COMPACT_OPEN: True, orbit: True}
        assert correction_laws(engine, laws) == laws
        pools = []
        for marked, euler in ((False, False), (True, False), (True, True)):
            rows, labels = matrix(engine, laws, marked=marked, expanded=True, euler=euler,
                                  sources=sources)
            pools.append(Sums(Pool(tuple(laws), rows, marked=marked), labels, laws, euler))
        witnesses = Witnesses(sorted(props | {EULER, HFPP}),
                              [(n, row) for n, row, _ in sources], sums=pools)
        proofs = {}
        for axes in sorted(faces):
            proof = next((c for s in pools if (c := s.cube(axes))), None)
            if proof:
                proofs[axes] = proof
            else:
                # Different assignments on a face may need distinct constructions.
                assert size == 4
                for signs in product((False, True), repeat=size):
                    row = dict(zip(axes, signs, strict=True))
                    assert witnesses.row(row) is not None, row
        for axes, result in zip(proofs, replay_many(engine, proofs.values()), strict=True):
            assert set(axes) <= result.keys()


@pytest.mark.integration
def test_finite_orbits_and_independent_generation(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    joint = json.loads((directory / "orbit-euler23.json").read_text())
    local = json.loads((directory / "orbit-euler26.json").read_text())
    generation = json.loads((directory / "orbit-generation23.json").read_text())
    pi = "finitely-generated-fundamental-group"
    orbit = "finitely-many-orbits"
    torsion = "torsion-free-fundamental-group"
    weak = "weakly-locally-simply-connected"
    with _real_engine(real_content) as engine:
        extended = [dict(c, changes=c["changes"] | {"countable-extent": "paired-fan-wings"})
                    for c in (local, generation)]
        signs, a, b, larger_a, larger_b = replay_many(engine, [joint, local, generation, *extended])
        assert len(signs) == 23 and {orbit, EULER, HFPP, COMPACT_OPEN} <= signs.keys()
        assert joint["changes"][weak] == "pinched-circle"
        assert signs["semilocally-contractible"] and signs["coherent"]
        assert (len(a), len(b)) == (26, 23)
        assert larger_a == a | {"countable-extent": True}
        assert larger_b == b | {"countable-extent": True}
        assert {orbit, pi, torsion, EULER, HFPP, COMPACT_OPEN, weak} <= a.keys() & b.keys()
        assert {"semilocally-contractible", "torsion-free-homology"} <= a.keys()
        assert local["changes"][pi] == "product(aspherical-higman-chain,indiscrete-pair)"
        assert generation["changes"][pi] == "aspherical-higman-chain"
        assert generation["changes"][FG] == "two-pole-extension(plane-chain)"
        names = ["aspherical-higman-chain-plus-figure-eight", "earring-torus-plus-figure-eight"]
        rows = {n: r for n, r, _ in additional_suppliers(engine, names)}
        chain, earring = map(rows.get, names)
        assert chain[EULER] and chain[orbit] and chain[torsion] and not chain[pi]
        assert earring[EULER] and not earring["h-space"] and not earring[weak]


@pytest.mark.integration
def test_dyadic_double_signed_corrections(real_content, monkeypatch):
    # The double changes just finite generation on these six axes. It has
    # Euler characteristic two, so neither zero Euler characteristic nor
    # finite generation can supply the required rational finiteness proof.
    laws = dict.fromkeys(("aspherical", "finitely-generated-fundamental-group", FG,
                          "trivial-first-homology", "torsion-free-fundamental-group",
                          "torsion-free-homology"), True)
    names = ["perfect-prism-three-arc", "dyadic-double", "complex-projective-plane",
             "aspherical-higman-chain", "eventual-induced-labels", "perfect-prism-three-degree-arc",
             "circle-cross-tailed-figure-eight"]
    with _real_engine(real_content) as engine:
        inputs = list(additional_suppliers(engine, names))
        assert inputs[1][1][EULER] is False

        def grow():
            rows, labels = matrix(engine, laws, marked=True, expanded=False, euler=True,
                                  signed=True, sources=inputs)
            sums = Sums(Pool(tuple(laws), rows, marked=True), labels, laws, euler=True, signed=True)
            return sums.cube([*laws, EULER, HFPP])

        cert = grow()
        assert cert["changes"][FG] == "dyadic-double"
        assert replay(engine, cert) == laws | {EULER: True, HFPP: True}
        with monkeypatch.context() as patch:
            patch.delitem(real_content.spaces["dyadic-double"].conditions, "finite-rational-homology")
            assert grow() is None
            with pytest.raises(ValueError, match="finite rational"):
                replay(engine, cert)


@pytest.mark.integration
def test_dyadic_signed_faces(real_content):
    # Each assignment covers several of the six-property faces by projection.
    extra = {
        "step-dyadic-labels": (
            "cardinality-at-most-2-to-c", "coherent", "collectionwise-hausdorff",
            "countable-dimensional", "countable-pi-character", "countably-metacompact",
            "finitely-many-orbits", "semiregular", "cozero-complemented", "density-at-most-c",
            "has-isolated-point", "k2-space", "meta-lindelof", "radial", "weakly-lindelof",
            "countable-extent", "quasi-sober", "well-filtered", "alpha-1", "alpha-1-5",
            "alpha-2", "alpha-3", "alpha-4"),
        "step-dyadic-tip": ("countably-metacompact", "finite-dimensional", "finitely-many-orbits",
                             "locally-connected"),
        "step-dyadic-blocks": ("countably-metacompact", "finite-dimensional", "locally-connected",
                                "k2-space", "radial", "countable-dimensional"),
        "eventual-dyadic-labels": ("pseudocompact", "semilocally-contractible",
                                   "weakly-locally-simply-connected", "limit-point-compact"),
        "numbered-dyadic-labels": ("baire", COMPACT_OPEN, "finite-dimensional",
                                   "weakly-locally-compact", "h-space"),
        "private-extension(step-dyadic-labels)": ("baire", "finitely-many-orbits"),
    }
    shared = {"aspherical", "trivial-first-homology", "finitely-generated-fundamental-group",
              "torsion-free-homology", FG}
    marker = "perfect-prism-three-arc"
    with _real_engine(real_content) as engine:
        for name, axes in extra.items():
            props = shared.union(axes)
            laws = sum_laws(engine, props)
            laws.update(dict.fromkeys({COMPACT_OPEN, "finitely-many-orbits"} & props, True))
            assert correction_laws(engine, laws, signed=True).keys() == props
            rows, labels = matrix(engine, laws, marked=True, expanded=False, euler=True, signed=True,
                                  sources=additional_suppliers(engine, [marker, name]))
            sums = Sums(Pool(tuple(laws), rows, marked=True), labels, laws, euler=True, signed=True)
            proof = sums.row(laws | {FG: False, EULER: True})
            assert proof and proof["summands"] == [marker, name] and proof["corrections"] == "signed"


@pytest.mark.integration
@pytest.mark.parametrize("size", [28, 30])
def test_dyadic_cubes(real_content, size):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    base = json.loads((directory / f"dyadic{size}.json").read_text())
    variants = []
    for diagonal, order in product(("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4"),
                                   ("quasi-sober", "well-filtered")):
        changes = base["changes"].copy()
        changes[diagonal] = changes.pop("alpha-1")
        changes[order] = changes.pop("quasi-sober")
        variants.append(dict(base, changes=changes))
    with _real_engine(real_content) as engine:
        cubes = list(replay_many(engine, variants))
    assert len({frozenset(cube) for cube in cubes}) == 10
    for cube in cubes:
        assert len(cube) == size and not cube["h-space"]
        assert all(cube[p] for p in (
            "aspherical", FG, "finitely-generated-fundamental-group", "trivial-first-homology",
            "torsion-free-homology", "torsion-free-fundamental-group", "semilocally-contractible",
            "pseudoradial" if size == 28 else "radial", EULER, HFPP))


@pytest.mark.integration
def test_aspherical_euler_corrections(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    sample = json.loads((directory / "aspherical32.json").read_text())
    parent = json.loads((directory / "orbit-h34.json").read_text())
    common = set(parent["changes"]) - {"h-space", FG, "torsion-free-fundamental-group", "quasi-sober"}
    assert set(sample["changes"]) == common | {"aspherical", "well-filtered"}
    assert sample["euler"] == "signed"
    zigzag = json.loads((directory / "zigzag31.json").read_text())
    assert set(zigzag["changes"]) == (set(sample["changes"]) - {
        "trivial-first-homology", "finitely-generated-fundamental-group",
    }) | {FG}
    joint = json.loads((directory / "aspherical-h33.json").read_text())
    assert set(joint["changes"]) == set(sample["changes"]) | {"h-space"}
    variants = {31: [], 32: [], 33: []}
    for (size, base), alpha, order, extent in product(
            ((31, zigzag), (32, sample), (33, joint)),
            ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4"),
            ("well-filtered", "quasi-sober"), ("countable-extent", "limit-point-compact")):
        changes = base["changes"].copy()
        changes[alpha] = changes.pop("alpha-1")
        changes[order] = changes.pop("well-filtered")
        changes[extent] = changes.pop("countable-extent")
        if extent == "limit-point-compact" and size < 33:
            changes["pseudocompact"] = "double-pointed-reals"
        variants[size].append(dict(base, changes=changes))
    with _real_engine(real_content) as engine:
        for size, axis in ((31, FG), (32, "trivial-first-homology"), (33, "h-space")):
            cubes = list(replay_many(engine, variants[size]))
            assert len({frozenset(c) for c in cubes}) == 20
            for cube in cubes:
                assert len(cube) == size and cube[axis] == (axis != "h-space")
                assert all(cube[p] for p in ("aspherical", "finitely-many-orbits", EULER, HFPP))
        with pytest.raises(ValueError, match="neutral"):
            replay(engine, dict(sample, euler=True))
        with pytest.raises(ValueError, match="Euler-zero marker"):
            replay(engine, dict(sample, marker="perfect-prism-two-arc"))
        # The wrong marker satisfies every requested neutral sign but has
        # nonzero Euler characteristic. Disallow it during growth as well.
        names = ["perfect-prism-two-arc", sample["marker"], "complex-projective-plane"]
        laws = {"aspherical": True}
        rows, labels = matrix(engine, laws, marked=True, expanded=False, euler=True, signed=True,
                              sources=additional_suppliers(engine, names))
        sums = Sums(Pool(tuple(laws), rows, marked=True), labels, laws, euler=True, signed=True)
        cert = sums.cube([*laws, EULER, HFPP])
        assert cert["marker"] == sample["marker"] and cert["euler"] == "signed"
        assert replay(engine, cert) == laws | {EULER: True, HFPP: True}
        assert sums.row(laws)["corrections"] == "signed"
        family = {"marker": sample["marker"], "axes": ["aspherical"], "suppliers": []}
        small = dict(sample, changes={p: sample["changes"][p] for p in ("aspherical", "baire")})
        axis, (left, right), _ = replay_euler_split(engine, family, small)
        assert axis == "baire" and left == right == {"0", "1"}


@pytest.mark.integration
@pytest.mark.parametrize("name,dimension,diagonal", [
    ("labelled27", 27, "alpha-3"), ("labelled28", 28, "alpha-1"), ("alternating28", 28, "alpha-3"),
])
def test_aspherical_cubes_with_torsion(real_content, name, dimension, diagonal):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    sample = json.loads((directory / f"{name}.json").read_text())
    choices = ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
    variants = []
    for alpha, extent in product(choices[choices.index(diagonal):],
                                 ("countable-extent", "limit-point-compact")):
        changes = sample["changes"].copy()
        changes[alpha] = changes.pop(diagonal)
        changes[extent] = changes.pop("limit-point-compact")
        if extent == "countable-extent":
            changes["pseudocompact"] = "closed-half-plane"
        variants.append(dict(sample, changes=changes))
    with _real_engine(real_content) as engine:
        cubes = list(replay_many(engine, variants))
        assert len({frozenset(c) for c in cubes}) == (4 if diagonal == "alpha-3" else 10)
        for cube in cubes:
            assert len(cube) == dimension
            assert all(cube[p] for p in ("aspherical", "torsion-free-fundamental-group",
                                         "trivial-first-homology", "weakly-locally-compact",
                                         "weakly-locally-simply-connected",
                                         "semilocally-contractible", EULER, HFPP))
            if diagonal == "alpha-3":
                assert cube["pseudoradial"] and cube["countable-tightness"]
                if name == "alternating28":
                    assert cube["coherent"] and cube["finitely-generated-fundamental-group"]
            else:
                assert cube["countably-metacompact"] and cube["countable-dimensional"]


@pytest.mark.integration
def test_aspherical_six_property_obstructions(real_content):
    theory = extract_theory_cnf(real_content)
    for local in ("semilocally-contractible", "weakly-locally-simply-connected"):
        axes = ("aspherical", "finite-dimensional", "countably-metacompact", "meta-lindelof",
                local, "torsion-free-fundamental-group")
        rows, truncated = theory.enumerate_models(axes)
        # The five hypotheses rule out torsion. Every proper projection
        # is full, so neither obstruction can be replaced by a smaller one.
        assert not truncated
        assert set(range(64)) - set(rows) == {0b011111}


@pytest.mark.integration
@pytest.mark.parametrize("size, filename, total", ASPHERICAL_FACES)
def test_aspherical_faces_over_the_twenty_h_space_cubes(real_content, size, filename, total, _parallel_heavy_cubes):
    _assert_cube_check(
        _parallel_heavy_cubes,
        f"aspherical_{size}",
        lambda: _check_aspherical_faces(real_content, size, filename, total),
    )


def _check_aspherical_faces(real_content, size, filename, total):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    names = json.loads((directory / f"rows/aspherical-{filename}.json").read_text())
    sample = json.loads((directory / "orbit-h34.json").read_text())
    common = (set(sample["changes"]) - {"alpha-1", "quasi-sober", "countable-extent"}) | {EULER, HFPP}
    faces = {("aspherical", *face)
             for alpha in ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
             for order in ("well-filtered", "quasi-sober")
             for extent in ("countable-extent", "limit-point-compact")
             for face in combinations(sorted(common | {alpha, order, extent}), size - 1)}
    assert len(faces) == total
    with _real_engine(real_content) as engine:
        sources = list(additional_suppliers(engine, names))
        props = set().union(*faces)
        laws = sum_laws(engine, sorted(props - {EULER, HFPP})) | {
            COMPACT_OPEN: True, "finitely-many-orbits": True}
        # Suspension corrections require negative asphericity. The signed pair
        # also works on the positive face.
        one_sided = frozenset(laws.keys() - correction_laws(engine, laws).keys())
        assert one_sided == {"aspherical"}
        pools = []
        variants = [(False, False, False), (True, False, False), (True, True, False)]
        if size == 4:
            variants.append((True, True, True))
        for marked, euler, signed in variants:
            rows, labels = matrix(engine, laws, marked=marked, expanded=True, euler=euler,
                                  signed=signed, sources=sources)
            required = (laws.keys() - correction_laws(engine, laws, signed=signed).keys()
                        if euler else set())
            pools.append(Sums(Pool(tuple(laws), rows, marked=marked), labels, laws, euler,
                              frozenset(required), signed))
        witnesses = Witnesses(sorted(props), [(n, r) for n, r, _ in sources], sums=pools)
        for axes in sorted(faces):
            for signs in product((False, True), repeat=size):
                assignment = dict(zip(axes, signs, strict=True))
                assert witnesses.row(assignment) is not None, assignment


@pytest.mark.integration
@pytest.mark.parametrize(("family", "size"), [
    ("stage", 29), ("stage", 30), ("induced", 30), ("induced", 31),
])
def test_aspherical_stage_cubes(real_content, family, size):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    sample = json.loads((directory / f"{family}{size}.json").read_text())
    diagonals = ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
    if size == 29:
        diagonals = diagonals[-2:]
    elif "contains-beta-nat" in sample["changes"]:
        diagonals = ("contains-beta-nat",)
    orders = ("quasi-sober", "well-filtered")
    extents = ("countable-extent", "limit-point-compact")
    variants = []
    for alpha, order, extent in product(diagonals, orders, extents):
        changes = sample["changes"].copy()
        for options, axis in ((diagonals, alpha), (orders, order), (extents, extent)):
            original, = changes.keys() & set(options)
            changes[axis] = changes.pop(original)
        changes["pseudocompact"] = ("double-pointed-reals" if extent == "limit-point-compact"
                                    else "closed-half-plane")
        variants.append(dict(sample, changes=changes))
    with _real_engine(real_content) as engine:
        cubes = list(replay_many(engine, variants))
        assert len({frozenset(c) for c in cubes}) == 4 * len(diagonals)
        for cube in cubes:
            assert len(cube) == size and all(cube[p] for p in (
                "aspherical", "torsion-free-fundamental-group", "torsion-free-homology",
                "countably-metacompact", "semilocally-contractible", EULER, HFPP))
            if family == "induced":
                assert cube["trivial-first-homology"] and cube["finitely-generated-fundamental-group"]
                if size == 30:
                    assert cube["pseudoradial"] and not cube["contains-beta-nat"]
                else:
                    assert cube["radial"]
            elif size == 29:
                assert cube["pseudoradial"] and cube["finitely-generated-fundamental-group"]
            else:
                assert cube[FG] and cube["radial"]


@pytest.mark.integration
def test_aspherical_five_property_witnesses(real_content):
    names = ("block-alternating-labels", "product(circle-tower,higman-four-block-complex)",
             "product(open-extension(countable-bouquet-of-circles),marked-higman-order)")
    with _real_engine(real_content) as engine:
        blocks, tower, marked = (r for _, r, _ in additional_suppliers(engine, names))
    assert blocks.items() >= {"aspherical": True, "torsion-free-fundamental-group": False,
                              "finite-dimensional": True, "weakly-locally-compact": True,
                              "trivial-first-homology": True}.items()
    assert tower.items() >= {"aspherical": True, "h-space": False, EULER: True,
                             FG: False, "torsion-free-homology": True}.items()
    assert marked.items() >= {"aspherical": True, "h-space": False, "alpha-1": False,
                              COMPACT_OPEN: True, "trivial-first-homology": True}.items()


@pytest.mark.integration
def test_aspherical_torsion_with_local_conditions(real_content):
    names = ("small-induced-labels", "small-alternating-labels",
             "block-alternating-labels", "block-shift-labels")
    with _real_engine(real_content) as engine:
        induced, alternating, *blocks = (r for _, r, _ in additional_suppliers(engine, names))
    for row in (induced, alternating, *blocks):
        assert row["aspherical"] and not row["torsion-free-fundamental-group"]
        assert row["countable-dimensional"] and row["weakly-locally-compact"]
    for row in (induced, alternating):
        assert row["finitely-many-orbits"] and row[COMPACT_OPEN] and row["trivial-first-homology"]
    assert induced[FG] and induced["torsion-free-homology"]
    assert alternating["coherent"]
    for row in blocks:
        assert row["finite-dimensional"] and row["semilocally-contractible"]
        assert row["quasi-sober"] and row["coherent"]


@pytest.mark.integration
def test_step_function_torsion_faces(real_content):
    names = ("step-induced-labels", "step-induced-tip", "marked-step-induced-tip")
    with _real_engine(real_content) as engine:
        step, tip, marked = (r for _, r, _ in additional_suppliers(engine, names))
    for row in (step, tip, marked):
        assert row["aspherical"] and not row["torsion-free-fundamental-group"]
        assert row["countably-metacompact"]
    for row in (step, tip):
        assert row["countable-dimensional"] and row["finitely-many-orbits"]
        assert row[FG] and row["torsion-free-homology"] and row["trivial-first-homology"]
    assert step["coherent"] and step["quasi-sober"] and step["well-filtered"]
    assert step["metrizable"] and step["homogeneous"] and step["locally-contractible"]
    assert tip["connected"] and tip["finite-dimensional"] and tip["locally-connected"]
    assert marked[COMPACT_OPEN] and marked["finite-dimensional"]


@pytest.mark.integration
def test_unordered_pairs_locally_compact_faces(real_content):
    names = ("hilbert-cube-pairs", "hilbert-cube-pairs-three-points")
    with _real_engine(real_content) as engine:
        row, tips = (r for _, r, _ in additional_suppliers(engine, names))
    for example in (row, tips):
        assert example["aspherical"] and not example["torsion-free-fundamental-group"]
        assert example["weakly-locally-compact"] and example["finitely-many-orbits"]
    assert row["quasi-sober"] and row["well-filtered"] and row["countably-metacompact"]
    assert tips["finite-dimensional"] and tips["compact"] and tips["t1"]
    assert tips["baire"] and tips["countable-pi-weight"] and tips["alpha-1"]


@pytest.mark.integration
def test_countable_subsets_local_homotopy_faces(real_content):
    names = ("hilbert-cube-pairs-countable-subsets", "hilbert-cube-pairs-cone")
    with _real_engine(real_content) as engine:
        anchored, cone = (r for _, r, _ in additional_suppliers(engine, names))
    for row in (anchored, cone):
        assert row["aspherical"] and not row["torsion-free-fundamental-group"]
        assert row["countably-metacompact"] and row["finite-dimensional"]
        assert row["weakly-locally-simply-connected"] and row["strongly-connected"]
        assert row["alpha-1"] and row["alpha-4"] and row["cardinality-at-most-c"]
        assert row["countable-pi-weight"] and row["baire"] and not row["finitely-many-orbits"]
    assert cone["semilocally-contractible"]


@pytest.mark.integration
def test_private_extensions_with_torsion_homeomorphism_group(real_content):
    names = ("private-extension(rigid-square)", "rigid-countable-bouquet", "rigid-punctured-plane",
             "private-extension(rigid-countable-bouquet)", "private-extension(rigid-antipodal)")
    with _real_engine(real_content) as engine:
        square, bouquet, plane, leaves, pairs = (
            row for _, row, _ in additional_suppliers(engine, names))
    for row in (square, bouquet, plane, leaves, pairs):
        assert row["torsion-homeomorphism-group"] and row["baire"]
    for row in (square, bouquet, plane, leaves):
        assert not row["cozero-complemented"]
        assert row["countable-dimensional"] and row["semilocally-contractible"]
        assert row["weakly-locally-simply-connected"]
    for row in (bouquet, plane, leaves):
        assert not row["finitely-generated-fundamental-group"]
    assert plane["weakly-locally-compact"] and plane["coherent"]
    assert leaves["semiregular"] and leaves["finite-dimensional"]
    assert pairs["semiregular"] and not pairs["torsion-free-fundamental-group"]


@pytest.mark.integration
def test_finite_euler_correction_with_torsion_homeomorphisms(real_content):
    correction = "two-pole-three-point-discrete"
    names = (correction, f"sum(projective-plane-face-order,{correction})",
             f"sum(private-extension(rigid-square),{correction})")
    with _real_engine(real_content) as engine:
        finite, plane, leaves = (r for _, r, _ in additional_suppliers(engine, names))
        assert finite["finite"] and finite["connected"] and not finite[EULER]
        for row in (plane, leaves):
            assert row[EULER] and row["torsion-homeomorphism-group"]
        assert not plane["torsion-free-homology"] and not leaves["cozero-complemented"]

        # The nonvanishing bit alone does not certify the value minus one.
        def apply(right, left):
            return _conditional_result(engine, "sum", ("one-point-space", right),
                                       [left, {EULER: False}], {})

        assert apply(correction, {"rationally-acyclic": True})[EULER]
        assert EULER not in apply("one-point-space", {"rationally-acyclic": True})
        assert EULER not in apply(correction, {})


@pytest.mark.integration
def test_chain_extensions_fill_torsion_triples(real_content):
    fg, homology = "finitely-generated-fundamental-group", FG
    free, h1 = "torsion-free-fundamental-group", "trivial-first-homology"
    semi, weak = "semilocally-contractible", "weakly-locally-simply-connected"

    def chain(name):
        return f"chain-extension({name})"

    def balanced(name):
        return f"sum({chain(name)},two-pole-three-point-discrete)"

    # Each recipe with the pairs of signs which it realises together with a
    # torsion homeomorphism group.
    expected = {
        chain("real-projective-plane"): [{free: False, EULER: False}],
        balanced("real-projective-plane"): [{free: False, EULER: True}],
        chain("icosahedral-ray"): [
            {free: False, "torsion-free-homology": True}, {free: False, h1: True},
            {fg: False, homology: True}, {fg: False, h1: True}],
        balanced("icosahedral-ray"): [{fg: False, EULER: True}],
        balanced("mixed-complex-ray"): [{homology: False, EULER: True}],
        chain("twin-cones"): [{semi: False, homology: True}, {semi: False, weak: True}],
        balanced("twin-cones"): [{semi: False, EULER: True}],
        chain("earring-torus"): [{weak: False, homology: True}, {weak: False, semi: True}],
        balanced("earring-torus"): [{weak: False, EULER: True}],
        chain("countable-power-circle"): [
            {fg: False, "countably-metacompact": True}, {fg: False, "pseudocompact": True}],
        chain("aspherical-higman-chain"): [{fg: False, "cozero-complemented": True}],
        f"private-extension({chain('coded-cylinder-space')})": [
            {"coherent": False, "semiregular": True}],
    }
    with _real_engine(real_content) as engine:
        rows = {name: row for name, row, _ in additional_suppliers(engine, expected)}
        # Neither rigidity clause applies without separability.
        (_, large, _), = additional_suppliers(engine, [chain("discrete-power-set-reals")])
    for name, pairs in expected.items():
        assert rows[name]["torsion-homeomorphism-group"], name
        for pair in pairs:
            assert {p: rows[name].get(p) for p in pair} == pair, name
    assert "rigid" not in large


@pytest.mark.integration
def test_torsion_homeomorphisms_without_an_h_space_structure(real_content):
    torsion = "torsion-homeomorphism-group"
    factors = {
        "nonseparable-rigid-cw-complex": ("cardinality-at-most-2-to-c", "density-at-most-c",
                                          "weakly-lindelof", "countable-extent"),
        "t2-torsion-non-compact-open-space": (COMPACT_OPEN,),
        "rigid-dowker": ("countably-metacompact",),
        "rigid-rational-sequence-space": ("meta-lindelof",),
        "incidence-boolean": ("quasi-sober", "well-filtered"),
    }
    assert sum(map(len, factors.values())) == 9
    names = [f"product(acyclic-higman-order,{x})" for x in factors]
    with _real_engine(real_content) as engine:
        rows = {n: r for n, r, _ in additional_suppliers(engine, [*names, "acyclic-higman-order"])}
    higman = rows["acyclic-higman-order"]
    assert higman["rigid"] and higman["connected"] and higman["h-space"] is False
    for name, missing in zip(names, factors.values(), strict=True):
        assert rows[name][torsion] and rows[name]["h-space"] is False
        assert all(rows[name][p] is False for p in missing)


@pytest.mark.integration
def test_three_sphere_model_makes_the_euler_characteristic_vanish(real_content):
    torsion, models = "torsion-homeomorphism-group", ("odd-three-sphere-model", "pointed-three-sphere-model")
    factors = ("open-extension(incidence-fan)", "closed-extension(hg-sum-0753e9e332)",
               "open-extension(nonseparable-rigid-cw-complex)", "two-open-rigid-dendrites")
    names = [f"product({x},{m})" for x in factors for m in models]
    with OperatorEngine(real_content, extract_theory_cnf(real_content)) as engine:
        rows = {n: r for n, r, _ in additional_suppliers(engine, [*names, *factors, *models])}
    for model in models:
        row = rows[model]
        assert row["finite"] and row["semiregular"] and row["simply-connected"]
        assert row["euler-characteristic-zero"] and row["torsion-free-homology"]
        assert row["aspherical"] is False and row["has-isolated-point"] is False
    assert [rows[m]["has-closed-point"] for m in models] == [False, True]
    for x in factors:
        assert rows[x]["euler-characteristic-zero"] is False
        for m in models:
            row = rows[f"product({x},{m})"]
            assert row[torsion] and row["euler-characteristic-zero"]
            assert row["connected"] == rows[x]["connected"]


@pytest.mark.integration
def test_private_aspherical_homeomorphism_faces(real_content):
    names = ("eventual-signs-private", "antipodal-incidence-private")
    with _real_engine(real_content) as engine:
        signs, incidence = (r for _, r, _ in additional_suppliers(engine, names))
    for row in (signs, incidence):
        assert row["aspherical"] and not row["torsion-free-fundamental-group"]
        assert row[COMPACT_OPEN] and row["finitely-many-orbits"]
    assert signs["finite-dimensional"]
    assert incidence["countably-metacompact"]
    assert incidence["quasi-sober"] and incidence["well-filtered"]


@pytest.mark.integration
def test_path_block_extensions(real_content):
    names = ("step-induced-blocks", "step-dyadic-blocks")
    with _real_engine(real_content) as engine:
        induced, dyadic = (r for _, r, _ in additional_suppliers(engine, names))
    for row in (induced, dyadic):
        assert row["aspherical"] and row["locally-connected"] and row["connected"]
        assert row["frechet-urysohn"] and row["radial"] and row["k2-space"]
        assert row["finite-dimensional"] and row["countably-metacompact"]
        assert row["finitely-generated-fundamental-group"]
        assert row["torsion-free-homology"] and row["trivial-first-homology"]
    assert not induced["torsion-free-fundamental-group"] and induced[FG]
    assert dyadic["torsion-free-fundamental-group"] and not dyadic[FG]


@pytest.mark.integration
def test_finite_dimensional_aspherical_torsion_faces(real_content):
    names = ("ranked-alternating-labels", "numbered-induced-labels")
    with _real_engine(real_content) as engine:
        ranked, numbered = (r for _, r, _ in additional_suppliers(engine, names))
    for row in (ranked, numbered):
        assert row["aspherical"] and not row["torsion-free-fundamental-group"]
        assert row["finite-dimensional"] and row["trivial-first-homology"]
        assert row["coherent"] and row["weakly-locally-compact"]
        assert row["quasi-sober"] and row["well-filtered"]
    assert ranked["locally-connected"] and ranked["weakly-locally-simply-connected"]
    assert numbered[COMPACT_OPEN] and numbered[FG] and numbered["torsion-free-homology"]
    assert not numbered["has-isolated-point"] and not numbered["h-space"]


@pytest.mark.integration
def test_rigid_bouquet_fundamental_group(real_content):
    with _real_engine(real_content) as engine:
        _, row, _ = next(additional_suppliers(engine, ["rigid-countable-bouquet"]))
    assert row["torsion-homeomorphism-group"] and row["aspherical"] and row["connected"]
    assert not row["finitely-generated-fundamental-group"]
    assert not row["h-space"] and not row[EULER]
    assert row["torsion-free-homology"] and row["torsion-free-fundamental-group"]


@pytest.mark.integration
def test_aspherical_torsion_faces(real_content):
    names = ("eventual-signs", "eventual-permutation-labels", "upper-signs", "repeated-signs",
             "small-antipodal-extension", "antipodal-sequences-with-cocountable-point",
             "partial-alternating-labels")
    with _real_engine(real_content) as engine:
        rows = [row for _, row, _ in additional_suppliers(engine, names)]
    torsion = {"aspherical": True, "torsion-free-fundamental-group": False}
    finite = "finite-dimensional"
    orbits = "finitely-many-orbits"
    generated = "finitely-generated-fundamental-group"
    for p, q in (
        (finite, COMPACT_OPEN), (finite, "weakly-locally-compact"),
        (finite, "countably-metacompact"), (finite, "alpha-1"),
        (finite, "torsion-free-homology"), (finite, FG), (finite, generated),
        (orbits, COMPACT_OPEN), (orbits, "weakly-locally-compact"),
        (generated, "trivial-first-homology"),
    ):
        need = torsion | {p: True, q: True}
        assert any(row.items() >= need.items() for row in rows), need


@pytest.mark.integration
def test_faces_beyond_the_h_space_cube(real_content):
    # Every sign pattern uses a single checked input, without Euler corrections.
    names = (
        "antipodal-sequences", "antipodal-sequences-with-cocountable-point",
        "antipodal-sign-triples", "cone-dihedral-space-plus-real-projective-plane",
        "reals-continuum-power-times-sphere", "circle-cross-octonion-automorphism-group",
        "alexandroff-duplicate-cofinite-naturals", "alexandroff-duplicate-cantor",
        "opc-rationals", "asymmetric-suspension-of-cofinite-refinement-gap-grid",
        "countable-star", "cayley-binary-sequences", "private-extension(incidence-fan)",
        "closed-extension(incidence-fan)", "open-extension(incidence-fan)",
        "product(countable-bouquet-of-circles,unit-interval)",
        "aspherical-higman-chain-plus-figure-eight", "acyclic-higman-order",
        "product(incidence-fan,marked-sign-triples)",
        "closed-extension-of-two-copies-of-van-mill-boolean-group",
        "rigid-countable-bouquet", "converging-sequence-non-hausdorff",
        "asymmetric-suspension-of-boolean-incidence-sum", "omega-one-times-continuum-cube",
        "cantor-cube-continuum", "closed-extension-stone-cech-naturals",
        "finite-modifications-of-ultrafilter-labels",
        "product(closed-extension(stone-cech-naturals),marked-sign-triples)",
    )
    group = "torsion-homeomorphism-group"
    with _real_engine(real_content) as engine:
        rows = {n: r for n, r, _ in additional_suppliers(engine, names)}
        beta = rows[names[-1]]
        assert beta["contains-beta-nat"] and not beta["pseudoradial"] and not beta["h-space"]
        assert beta["locally-connected"] and beta["weakly-locally-compact"]
        assert beta["weakly-locally-simply-connected"]
        triples = [("aspherical", "finite-dimensional", "torsion-free-fundamental-group")]
        for alpha in ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4"):
            triples.extend(((group, "semiregular", alpha), (group, "h-space", alpha),
                            ("contains-beta-nat", "finitely-many-orbits", alpha)))
        for axes in triples:
            observed = {tuple(r[p] for p in axes) for r in rows.values() if set(axes) <= r.keys()}
            assert observed == set(product((False, True), repeat=3)), axes


@pytest.mark.integration
def test_private_leaves_and_weak_local_compactness(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    parent = json.loads((directory / "orbit-euler26.json").read_text())
    proof = json.loads((directory / "orbit-euler30.json").read_text())
    edge = json.loads((directory / "orbit-euler31.json").read_text())
    twin = json.loads((directory / "orbit-euler32.json").read_text())
    dyadic = json.loads((directory / "orbit-euler33.json").read_text())
    sign = json.loads((directory / "orbit-h34.json").read_text())
    wings = json.loads((directory / "wings32.json").read_text())
    generation = json.loads((directory / "orbit-generation23.json").read_text())
    both = json.loads((directory / "orbit-generation27.json").read_text())
    weak = "weakly-locally-compact"
    larger = dict(generation, changes=generation["changes"] | {
        "countably-metacompact": "scott-leaves",
        "countable-extent": "paired-fan-wings",
        weak: "branched-integer-spine",
    })
    # The ten choices keep both local homotopy conditions. The summands can change
    # between dimensions, but the axes and their neutral signs must extend the parent.
    def variants(recipe):
        changes = recipe["changes"].copy()
        diagonal = changes.pop("alpha-1")
        order = changes.pop("quasi-sober")
        return [dict(recipe, changes=changes | {p: diagonal, q: order})
                for p in ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
                for q in ("quasi-sober", "well-filtered")]

    assert edge["changes"]["weakly-locally-simply-connected"] == "earring-torus"
    alternate = edge["changes"].copy()
    alternate["cozero-complemented"] = alternate.pop("semilocally-contractible")
    assert twin["changes"] == edge["changes"] | {
        "semilocally-contractible": "twin-cones", "cozero-complemented": "wedge-cylinder"}
    limit = twin["changes"].copy()
    limit["limit-point-compact"] = limit.pop("countable-extent")
    limit["pseudocompact"] = "double-pointed-reals"
    change = {FG: "product(private-extension(dyadic-circle-chain),indiscrete-pair)"}
    assert dyadic["changes"] == twin["changes"] | change
    pointed = sign["changes"].copy()
    pointed["limit-point-compact"] = pointed.pop("countable-extent")
    recipes = [proof, edge, dict(edge, changes=alternate), twin, dict(twin, changes=limit),
               dyadic, dict(dyadic, changes=limit | change), sign, dict(sign, changes=pointed)]
    all_variants = [v for r in recipes for v in variants(r)]
    with _real_engine(real_content) as engine:
        samples = [parent, generation, larger, both, wings, *all_variants]
        a, b, c, d, original, *ties = replay_many(engine, samples)
        assert len(c) == 25 and c == b | {"countable-extent": True, weak: True}
        assert len(d) == 27 and d == c | {"trivial-first-homology": True,
                                         "semilocally-contractible": True}
        assert ties[0] == a | {"countable-extent": True, "finite-dimensional": True,
                              "semiregular": True, weak: True}
        assert len({frozenset(row) for row in ties}) == 90
        for base, extended, swapped, joint, compact, full, other, h, alternate_h in zip(
                *(ties[i:i + 10] for i in range(0, len(ties), 10)), strict=True):
            assert len(base) == 30
            assert extended == base | {"trivial-first-homology": True}
            assert len(swapped) == 31 and len(joint) == 32
            assert joint == swapped | {"semilocally-contractible": True}
            assert joint == extended | {"cozero-complemented": True}
            assert len(compact) == 32
            assert compact | {"countable-extent": True} == joint | {"limit-point-compact": True}
            assert full == joint | {FG: True}
            assert other == compact | {FG: True}
            assert h == full | {"h-space": False}
            assert alternate_h == other | {"h-space": False}
        assert original | {"finitely-many-orbits": True} in ties[50:60]
        with pytest.raises(ValueError, match="h-space"):
            replay(engine, dict(sign, marker="closed-square"))


@pytest.mark.integration
def test_homology_product_guards(real_content):
    # The left operand can be a nested recipe. The right operand needs a
    # verified homotopy equivalence, even if its property bits agree.
    with _real_engine(real_content) as engine:
        def product_row(right, **changes):
            left = {EMPTY: False, "path-connected": True, "cardinality-at-most-2-to-c": True,
                    EULER: True} | changes
            return _conditional_result(engine, "product", (("private-extension", ("x",)), right),
                                       [left, {"finite": True}], {})

        sign = "marked-sign-triples"
        assert product_row(sign)[EULER]
        assert EULER not in product_row(sign, **{EMPTY: True})
        assert EULER not in product_row(sign, **{"cardinality-at-most-2-to-c": False})
        assert EULER not in product_row("indiscrete-pair")


@pytest.mark.integration
def test_nested_extension_witnesses(real_content):
    with _real_engine(real_content) as engine:
        star = "point-star(acyclic-higman-order)"
        plane = "point-star(antipodal-sign-triples)"
        leaves = "private-extension(right-order-integers)"
        product_name = "product(complex-projective-plane,cofinite-naturals)"
        names = [star, f"private-extension({star})", plane, leaves, product_name]
        rows = {n: r for n, r, _ in additional_suppliers(engine, names)}
        for name in names[:-1]:
            assert rows[name]["finitely-many-orbits"]
        assert rows[star][COMPACT_OPEN] and rows[star]["coherent"] and rows[star]["baire"]
        for name in names[:2]:
            assert rows[name]["acyclic"] and not rows[name]["finitely-generated-fundamental-group"]
        assert rows[names[1]]["semiregular"]
        assert rows[plane]["pseudocompact"] and not rows[plane][FG]
        assert rows[plane]["semilocally-contractible"] and rows[plane]["weakly-locally-simply-connected"]
        assert rows[leaves][COMPACT_OPEN] and not rows[leaves]["countably-metacompact"]
        assert rows[leaves]["semiregular"] and rows[leaves]["finite-dimensional"]
        assert rows[product_name]["trivial-first-homology"]
        assert not rows[product_name]["h-space"] and not rows[product_name]["coherent"]


@pytest.mark.integration
def test_marked_euler_count(real_content, _parallel_heavy_cubes):
    _assert_cube_check(_parallel_heavy_cubes, "marked_euler_matrix", lambda: _check_marked_euler_matrix(real_content))
    _assert_cube_check(_parallel_heavy_cubes, "marked_euler_split_main", lambda: _check_marked_euler_split_main(real_content))
    _assert_cube_check(_parallel_heavy_cubes, "marked_euler_split_agree", lambda: _check_marked_euler_split_agree(real_content))


def _check_marked_euler_matrix(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    proof = json.loads((directory / "orbit-euler23.json").read_text())
    sample = {"marker": proof["marker"], "axes": list(proof["changes"]),
              "suppliers": list(proof["changes"].values())}
    with _real_engine(real_content) as engine:
        terms, inputs = replay_euler_matrix(engine, sample)
        assert inputs == 22 and 4 * count_cnf(terms, 0) == 2**23
        with pytest.raises(ValueError, match="marker"):
            replay_euler_matrix(engine, dict(sample, marker="circle"))
        with pytest.raises(ValueError, match="distinct"):
            replay_euler_matrix(engine, dict(sample, axes=[HFPP]))
        with pytest.raises(ValueError, match="correction"):
            replay_euler_matrix(engine, dict(sample, axes=["aspherical"]))
        full = json.loads((directory / "covers/orbit101.json").read_text())
        terms, inputs = replay_euler_matrix(engine, full)
        # The number of terms depends on the known signs of the suppliers,
        # and can move either way when more signs become known.
        # The descending comb power is strongly Choquet, so its term
        # now subsumes that of the power of its closed extension.
        assert inputs == 546 and len(terms) == 511 and "0" * 99 in terms
        joint = json.loads((directory / "covers/orbit33.json").read_text())
        parent = json.loads((directory / "orbit-euler32.json").read_text())
        assert set(joint["axes"]) == set(parent["changes"]) | {FG}
        terms, inputs = replay_euler_matrix(engine, joint)
        assert inputs == 37 and 4 * count_cnf(terms, 0) == 2**33
        joint["suppliers"].remove("product(private-extension(dyadic-circle-chain),indiscrete-pair)")
        terms, inputs = replay_euler_matrix(engine, joint)
        assert inputs == 36 and 4 * count_cnf(terms, 0) == 6_714_425_344


def _check_marked_euler_split_main(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    proof = json.loads((directory / "orbit-euler23.json").read_text())
    sample = {"marker": proof["marker"], "axes": list(proof["changes"]),
              "suppliers": list(proof["changes"].values())}
    full = json.loads((directory / "covers/orbit101.json").read_text())
    sign = json.loads((directory / "orbit-h34.json").read_text())
    with _real_engine(real_content) as engine:
        with pytest.raises(ValueError, match="one new"):
            replay_euler_split(engine, sample, sign)
        axis, (neutral, changed), inputs = replay_euler_split(
            engine, full, sign, ("marked-sign-triples", "pointed-sign-triples"))
        # The k-network product rules coalesce five supplier profiles.
        # The new product and extension rules leave one term fewer on the changed side.
        # The α₃ product rules distinguish one more term on each side.
        # The strong Choquet sign of the comb power removes one on each side.
        assert axis == "h-space" and inputs == 1178
        assert len(neutral) == 299 and len(changed) == 587
        assert "0" * 99 in neutral & changed


def _check_marked_euler_split_agree(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    proof = json.loads((directory / "orbit-euler23.json").read_text())
    sample = {"marker": proof["marker"], "axes": list(proof["changes"]),
              "suppliers": list(proof["changes"].values())}
    sign = json.loads((directory / "orbit-h34.json").read_text())
    axis = "h-space"
    with _real_engine(real_content) as engine:
        # On a common set of coordinates the two faces agree with a direct
        # count that never projects away the H-space axis.
        family = dict(sample, axes=["baire", "coherent", "k2-space"])
        cube = dict(sign, changes={p: sign["changes"][p] for p in [*family["axes"], axis]})
        _, sides, _ = replay_euler_split(engine, family, cube)
        combined = {"marker": cube["marker"], "axes": [*family["axes"], axis],
                    "suppliers": [*cube["changes"].values(), sample["marker"], *sample["suppliers"]]}
        whole, _ = replay_euler_matrix(engine, combined)
        assert sum(count_cnf(s, 0) for s in sides) == count_cnf(whole, 0) == 16


@pytest.mark.integration
def test_doubled_star_refinements_and_maxima(real_content, _parallel_heavy_cubes):
    _assert_cube_check(_parallel_heavy_cubes, "doubled_star", lambda: _check_doubled_star_refinements(real_content))


def _check_doubled_star_refinements(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    joint = json.loads((directory / "covers/doubled45.json").read_text())
    with _real_engine(real_content) as engine:
        axes = joint["axes"]
        laws = correction_laws(engine, sum_laws(engine, axes) | {COMPACT_OPEN: True})
        assert len(laws) == len(axes) == 43 and set(axes) == laws.keys()
        assert all(real_content.properties[p].lean_invariant for p in axes)
        names = [joint["marker"], *joint["suppliers"]]
        rows, labels = matrix(engine, laws, marked=True, expanded=True, euler=True,
                              sources=additional_suppliers(engine, names))
        assert list(labels) == names
        assert rows[0] == "0" * len(axes) + "1"
        pool = Pool(tuple(laws), rows, marked=True)
        maxima, _ = pool.maxima(restarts=2, swaps=4)
        proofs = [dict(pool.build(ps).certificate(labels, marked=True), euler=True) for ps in maxima]
        verified = {frozenset(ps) for ps in replay_many(engine, proofs)}
        assert len(verified) == len(maxima) == 260
        assert all(len(ps) == 30 for ps in verified)
        assert sum("semiregular" in ps for ps in verified) == 120
        new = [ps for ps in verified if ps.intersection({"metacompact", "submetacompact"})]
        assert len(new) == 20 and all("weakly-lindelof" in ps for ps in new)
        sample = json.loads((directory / "doubled30.json").read_text())
        assert sample["changes"]["weakly-lindelof"] == "doubled-star"
        assert frozenset(replay(engine, sample)) in new
        assert set.union(set(), *verified) == set(axes) | {HFPP, EULER}

        parents = verified
        additions = ["double-ray", "tail-limits"]
        more, tags = matrix(engine, laws, marked=True, expanded=True, euler=True,
                            sources=additional_suppliers(engine, [joint["marker"], *additions]))
        assert list(tags) == [joint["marker"], *additions] and more[0] == rows[0]
        rows = [*rows, *more[1:]]
        pool = Pool(tuple(laws), rows, marked=True)
        maxima, _ = pool.maxima(restarts=2, swaps=4)
        proofs = [dict(pool.build(ps).certificate([*names, *additions], marked=True), euler=True)
                  for ps in maxima]
        verified = {frozenset(ps) for ps in replay_many(engine, proofs)}
        assert len(verified) == len(maxima) == 10
        ray = json.loads((directory / "ray31.json").read_text())
        assert ray["changes"]["meta-lindelof"] == "double-ray"
        assert ray["changes"]["weakly-lindelof"] == "doubled-star"
        base = frozenset(replay(engine, ray)) - {"alpha-4", "quasi-sober"}
        assert len(base) == 29
        assert verified == {base | {diagonal, order}
                            for diagonal in ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
                            for order in ("quasi-sober", "well-filtered")}
        for face in verified:
            assert len(face) == 31
            assert face - {"meta-lindelof"} in parents
            assert face - {"weakly-lindelof"} in parents

        # Count every fine output and one witness for each coarse
        # assignment not already represented by a fine output.
        extra = {"cardinality-at-most-c", "cardinality-less-than-2-to-c"}
        keep = [i for i, p in enumerate(laws) if p not in extra]
        fine = {row[:-1] for row in rows}
        coarse = {"".join(row[i] for i in keep) for row in fine}
        coarse_count = 4 * count_cnf(coarse, 0)
        fine_count = 4 * count_cnf(fine, 0)
        overlap = 4 * count_cnf(fine, 0, project=keep)
        assert (coarse_count, fine_count, overlap) == (12_735_387_648, 14_387_548_160, 12_677_748_736)
        assert coarse_count + fine_count - overlap == 14_445_187_072

        parents = verified
        wings = ["window-wings", "sheet-wings", "telescope-wings", "higman-wings"]
        inputs = [*names, *additions, "closed-half-plane", *wings]
        laws = correction_laws(engine, sum_laws(engine, [*axes, "pseudocompact"])
                               | {COMPACT_OPEN: True})
        rows, labels = matrix(engine, laws, marked=True, expanded=True, euler=True,
                              sources=additional_suppliers(engine, inputs))
        assert len(laws) == 44 and list(labels) == inputs
        assert rows[0] == "0" * len(laws) + "1"
        assert all(real_content.properties[p].lean_invariant for p in laws)
        pool = Pool(tuple(laws), rows, marked=True)
        maxima, _ = pool.maxima(restarts=2, swaps=4)
        proofs = [dict(pool.build(ps).certificate(labels, marked=True), euler=True) for ps in maxima]
        verified = {frozenset(ps) for ps in replay_many(engine, proofs)}
        assert len(maxima) == 10
        assert verified == {ps | {"pseudocompact"} for ps in parents}
        sample = json.loads((directory / "wings32.json").read_text())
        assert frozenset(replay(engine, sample)) in verified
        assert set(wings) <= set(sample["changes"].values())

        # Omitting the strict cardinal bound lets us use witnesses with
        # unknown signs there. Project certified outputs only after counting
        # these, to avoid double-counting the additional coarse witnesses.
        mid = [i for i, p in enumerate(laws) if p != "cardinality-less-than-2-to-c"]
        keep = [j for j, i in enumerate(mid) if tuple(laws)[i] != "cardinality-at-most-c"]
        fine = {"".join(row[i] for i in mid) for row in rows}
        coarse = {"".join(row[i] for i in keep) for row in fine}
        fine_count = 4 * count_cnf(fine, 0)
        coarse_count = 4 * count_cnf(coarse, 0)
        overlap = 4 * count_cnf(fine, 0, project=keep)
        assert (coarse_count, fine_count, overlap) == (19_928_610_816, 23_017_154_048, 19_894_088_448)
        assert coarse_count + fine_count - overlap == 23_051_676_416


@pytest.mark.integration
def test_five_coordinate_covering_gaps(real_content):
    # Two bottlenecks in the 29-dimensional pass. Each individual
    # construction below covers all 32 rows by selecting summands.
    covers = [
        {"base": "binary-prefix", "changes": {
            "closed-discrete-continuum": "incidence-star-times-interval",
            "finitely-generated-homology": "almost-disjoint-noetherian-nat",
            "has-isolated-point": "antipodal-sign-triples",
            "meta-lindelof": "gap-grid-plus-open-long-ray",
            "weakly-locally-compact": "chain-hedgehog",
        }},
        {"base": "alexandroff-duplicate-odd-even", "changes": {
            "meta-lindelof": "tail-limits",
            "submetacompact": "closed-extension-descending-comb",
            "trivial-first-homology": "antipodal-sign-triples",
            "weakly-locally-compact": "chain-hedgehog",
            "weakly-locally-simply-connected": "alexandroff-duplicate-cantor",
        }},
    ]
    with _real_engine(real_content) as engine:
        assert [len(ps) for ps in replay_many(engine, covers)] == [5, 5]


@pytest.mark.integration
def test_descending_and_fortissimo_intervals(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    proof = json.loads((directory / "intervals30.json").read_text())
    with _real_engine(real_content) as engine:
        axes = replay(engine, proof)
        assert len(axes) == 30
        assert {COMPACT_OPEN, EULER, HFPP, "has-isolated-point", "radial", "baire", "semiregular",
                "finite-dimensional", "t0", "countably-metacompact", "k2-space",
                "quasi-sober"} <= axes.keys()
        assert proof["changes"]["countably-metacompact"] == "descending-intervals"
        assert proof["changes"]["k2-space"] == "open-extension(shared-fortissimo-interval)"
        assert proof["changes"]["quasi-sober"] == (
            "product(private-extension(nat-upper-alexandrov),unit-interval)"
        )
        # On adjoining the cardinal bound, several summands can still
        # cover the new negative sign in combination with other changes.
        extra = "cardinality-at-most-2-to-c"
        near = [*proof["changes"], extra]
        joint = json.loads((directory / "covers/intervals43.json").read_text())
        names = [joint["marker"], *joint["suppliers"]]
        laws = correction_laws(engine, sum_laws(engine, near) | {COMPACT_OPEN: True})
        assert set(laws) == set(near)
        rows, _ = matrix(engine, laws, marked=True, expanded=True, euler=True,
                         sources=additional_suppliers(engine, names))
        assert rows[0] == "0" * 29 + "1"
        assert 4 * count_cnf({row[:-1] for row in rows}, 0) == 2_034_499_584


@pytest.mark.integration
def test_connected_sheets_and_telescope_covers(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    sheets = {"alpha-4", "baire", COMPACT_OPEN, "countable-dimensional", "countable-pi-character",
              "collectionwise-hausdorff", "finite-dimensional", "semilocally-contractible",
              "semiregular", "weakly-locally-compact"}
    telescope = {"finitely-generated-homology", "pseudocompact", "torsion-free-homology",
                 "weakly-locally-simply-connected"}
    faces = [
        ("sheets-radial28", 28, sheets | {"density-at-most-c", "radial"}),
        ("sheets-local28", 28, sheets | {"locally-connected"}),
        ("telescope-meta15", 15, telescope | {"meta-lindelof"}),
        ("telescope-weak16", 16, telescope | {"weakly-lindelof"}),
    ]
    proofs = [json.loads((directory / f"{name}.json").read_text()) for name, _, _ in faces]
    with _real_engine(real_content) as engine:
        for axes, (name, size, face) in zip(replay_many(engine, proofs), faces, strict=True):
            assert len(axes) == size and face | {HFPP, EULER} <= axes.keys(), name


@pytest.mark.integration
def test_shared_intervals_and_telescope(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    faces = [
        ("fork26", 26, {"cardinality-at-most-2-to-c", "coherent", COMPACT_OPEN, "semiregular"}),
        ("private27", 27, {"alpha-1", "baire", "has-isolated-point", "k2-space", "quasi-sober",
                           "semiregular"}),
        ("shared20", 20, {"density-at-most-c", "k2-space", "locally-connected", "radial",
                          "semilocally-contractible", "semiregular"}),
        ("shared23", 23, {"cardinality-at-most-2-to-c", "countable-pi-character",
                          "density-at-most-c", "semiregular", "t0"}),
        ("shared-beta23", 23, {"contains-beta-nat", "countable-pi-character", "locally-connected",
                               "semiregular"}),
    ]
    proofs = [json.loads((directory / f"{name}.json").read_text()) for name, _, _ in faces]
    telescope = json.loads((directory / "telescope14.json").read_text())
    for q in ("quasi-sober", "well-filtered"):
        changes = telescope["changes"].copy()
        changes[q] = changes.pop("quasi-sober")
        proofs.append(dict(telescope, changes=changes))
        faces.append(("telescope14", 14, {q, "finitely-generated-homology", "pseudocompact",
                                          "trivial-first-homology", "weakly-locally-simply-connected"}))
    with _real_engine(real_content) as engine:
        for axes, (name, size, face) in zip(replay_many(engine, proofs), faces, strict=True):
            assert len(axes) == size and face | {HFPP, EULER} <= axes.keys(), name


@pytest.mark.integration
def test_rigid_retractions_and_local_contractions(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    with _real_engine(real_content) as engine:
        recipes = json.loads((directory / "rows/retractions.json").read_text())
        rows = list(additional_suppliers(engine, recipes))
        lc = "locally-connected"
        stabilizers = "nontrivial-point-stabilizers"
        for axes in (
            ("aspherical", lc, stabilizers),
            ("alpha-1", "finitely-generated-homology", lc, stabilizers),
            ("alpha-1", EULER, "injectively-path-connected"),
            ("alpha-1-5", EULER, "injectively-path-connected"),
        ):
            observed = {tuple(v[p] for p in axes) for _, v, _ in rows if set(axes) <= v.keys()}
            assert observed == set(product((False, True), repeat=len(axes))), axes
        for name, size, properties in (
            ("telescope13", 13, ("pseudocompact", "finitely-generated-homology",
                                 "trivial-first-homology")),
            ("wedge28", 28, ("cozero-complemented", "finite-dimensional", "semiregular")),
        ):
            axes = replay(engine, json.loads((directory / f"{name}.json").read_text()))
            assert len(axes) == size and not axes["has-isolated-point"]
            assert all(axes[p] for p in (*properties, "semilocally-contractible", HFPP, EULER))


@pytest.mark.integration
def test_tagged_fan_and_telescope(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    alphas = ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
    examples = (
        "opc-rationals", "tagged-rational-fan", "affine-order",
        "asymmetric-suspension-of-boolean-incidence-sum-plus-gap-grid", "cantor-cube-continuum",
        "closed-extension(rigid-fan-earring-extension)", "alexandroff-duplicate-cantor",
        "asymmetric-suspension-of-van-mill-boolean-group",
    )
    with _real_engine(real_content) as engine:
        # These rows need no group law for sums.
        direct = list(additional_suppliers(engine, examples))
        triples = []
        for p in alphas:
            assert {(r[p], r["baire"], r["abelian-homeomorphism-group"])
                    for _, r, _ in direct} == set(product((False, True), repeat=3))
            change = {p: "open-extension(tagged-rational-fan)"}
            for other in (
                {"coherent": "open-extension(rigid-branch-line)",
                 "countable-homeomorphism-group": "branching-rational-ray"},
                {"cardinality-at-most-2-to-c": "rigid-cardinal-tree-dense-point-extension",
                 "torsion-homeomorphism-group": "affine-order"},
            ):
                triples.append({"base": "antipodal-sign-triples", "changes": change | other})
        assert [len(r) for r in replay_many(engine, triples)] == [3] * 10
        for size, group in ((15, "torsion-homeomorphism-group"), (17, "countable-homeomorphism-group")):
            proof = json.loads((directory / f"rigid{size}.json").read_text())
            axes = replay(engine, proof)
            assert len(axes) == size and axes[group] and axes["alpha-4"]
        for filename, coord in (("telescope12.json", "countable-extent"), ("telescope-t0-12.json", "t0")):
            axes = replay(engine, json.loads((directory / filename).read_text()))
            assert len(axes) == 12 and all(axes[p] for p in (
                EULER, "pseudocompact", "finitely-generated-homology", "torsion-free-homology",
                "weakly-locally-simply-connected", "trivial-first-homology", coord,
            ))


@pytest.mark.integration
def test_incidence_faces(real_content):
    path = Path(__file__).parents[1] / "notes/full-cubes/incidence9.json"
    proof = json.loads(path.read_text())
    core = proof["changes"].copy()
    supplier = core.pop("perfectly-normal-t1")
    assert supplier == "product(incidence-chain,real-line)"
    certificates = []
    props = ("shrinking", "normal", "realcompact", "metacompact", "normal-hausdorff",
             "pseudonormal", "perfectly-normal", "perfectly-normal-t1")
    for p in props:
        certificates.append({"marker": proof["marker"], "changes": {
            "aleph-space": core["aleph-space"], p: "incidence-chain"}})
        certificates.append({"marker": proof["marker"], "changes": core | {p: supplier}})
    with OperatorEngine(real_content, extract_theory_cnf(real_content), only={"sum", "product"}) as e:
        axes = iter(replay_many(e, certificates))
        for p in props:
            assert next(axes) == {"aleph-space": True, p: True, HFPP: True}
            large = next(axes)
            assert len(large) == 9 and {k for k, v in large.items() if not v} == {"has-isolated-point"}


@pytest.mark.integration
def test_catalogue_cube_replays(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    operators = {"sum", "product", "open-extension", "closed-extension", "countable-power"}
    with OperatorEngine(real_content, extract_theory_cnf(real_content), only=operators) as engine:
        plank = json.loads((directory / "plank20.json").read_text())
        axes = replay(engine, plank)
        assert len(axes) == 20 and plank["changes"]["countable-extent"] == "fort-ultrafilter-plank"
        assert all(axes[p] for p in ("countable-extent", "collectionwise-hausdorff", "pseudocompact",
                                    "countable-dimensional", "weakly-lindelof",
                                    "countably-metacompact"))
        for name, dimension in (("marked15", "weakly-infinite-dimensional"),
                                ("bing15", "finite-dimensional")):
            proof = json.loads((directory / f"{name}.json").read_text())
            axes = replay(engine, proof)
            assert len(axes) == 15
            assert all(axes[p] for p in (dimension, "van-douwen-d-space", "meta-lindelof"))
            assert proof["changes"]["meta-lindelof"] == "bing-example-g"
            if name == "marked15":
                assert axes["countably-metacompact"]
                assert proof["changes"]["countably-metacompact"] == "marked-balogh"
        for separation in ("well-filtered", "quasi-sober"):
            proof = json.loads((directory / f"graph-{separation}9.json").read_text())
            axes = replay(engine, proof)
            assert len(axes) == 9 and proof["changes"]["k2-space"] == "fortissimo-graph"
            assert all(axes[p] for p in ("k2-space", "locally-connected", "pseudoradial",
                                         "semiregular", separation))
        triple = {"base": "antipodal-sign-triples", "changes": {
            "pseudoradial": "reals-continuum-power-times-sphere",
            "semilocally-contractible": "countable-power-figure-eight",
            "h-space": "alexandroff-duplicate-odd-even",
        }}
        assert replay(engine, triple) == {
            "pseudoradial": True, "semilocally-contractible": True, "h-space": False,
        }
        ray = json.loads((directory / "closed-ray25.json").read_text())
        axes = replay(engine, ray)
        assert len(axes) == 25 and ray["changes"]["semilocally-contractible"] == "closed-long-ray"
        assert all(axes[p] for p in ("cozero-complemented", FG, "locally-connected",
                                     "semilocally-contractible", "t-d"))
        interval = json.loads((directory / "interval-tip26.json").read_text())
        extension = replay(engine, interval)
        assert len(extension) == 26 and extension["countable-pi-character"]
        assert interval["changes"]["semilocally-contractible"] == "long-ray-interval-tip"
        assert all(extension[p] for p in ("cozero-complemented", FG, "locally-connected",
                                          "semilocally-contractible", "t-d"))
        graph = json.loads((directory / "prefix-graph10.json").read_text())
        signs = replay(engine, graph)
        assert len(signs) == 10 and not signs["has-isolated-point"]
        assert all(signs[p] for p in ("k2-space", "locally-connected", "pseudoradial",
                                      "semiregular", "t0", "density-at-most-c"))
        assert graph["changes"]["k2-space"] == "product(fortissimo-graph,binary-prefix)"
        presentation = json.loads((directory / "presentation8.json").read_text())
        signs = replay(engine, presentation)
        torsion = "torsion-free-fundamental-group"
        assert len(signs) == 8 and presentation["changes"][torsion] == "pseudocompact-presentation"
        assert all(signs[p] for p in (torsion, "trivial-first-homology", "strongly-zero-dimensional"))
        for name in ("cube24", "ray24"):
            certificate = json.loads((directory / f"{name}.json").read_text())
            neutral = replay(engine, certificate)
            assert len(neutral) == 24 and neutral[HFPP]
            assert {p for p, v in neutral.items() if not v} == {"has-isolated-point", "contains-beta-nat"}
        assert certificate["preserve"] == ["finitely-generated-fundamental-group"]
        assert "finitely-generated-fundamental-group" not in neutral
        local = json.loads((directory / "local23.json").read_text())
        assert len(replay(engine, local)) == 23
        assert set(local["changes"]) | set(local["preserve"]) == (
            set(certificate["changes"]) | {"locally-connected", "finitely-generated-fundamental-group"}
        )
        full = json.loads((directory / "cube26.json").read_text())
        assert set(full["changes"]) == set(local["changes"]) | set(local["preserve"])
        neutral = replay(engine, full)
        assert len(neutral) == 26 and neutral[HFPP]
        assert {p for p, v in neutral.items() if not v} == {"has-isolated-point", "contains-beta-nat"}
        extended = json.loads((directory / "cube27.json").read_text())
        assert replay(engine, extended) == neutral | {COMPACT_OPEN: True}
        grown = json.loads((directory / "grown28.json").read_text())
        old = replay(engine, grown)
        assert len(old) == 28
        assert {"weakly-infinite-dimensional", "torsion-free-fundamental-group"} <= grown["changes"].keys()
        corrected = json.loads((directory / "euler28.json").read_text())
        assert corrected["preserve"] == [FG]
        assert replay(engine, corrected) == {p: v for p, v in old.items() if p != FG} | {EULER: True}
        other = json.loads((directory / "euler-forest28.json").read_text())
        axes = replay(engine, other)
        assert len(axes) == 28 and all(axes[p] for p in (EULER, HFPP, "pseudoradial"))
        for label, parent in (("euler-grown29", corrected), ("euler-forest29", other)):
            proof = json.loads((directory / f"{label}.json").read_text())
            assert proof == {"marker": parent["marker"], "euler": True,
                             "changes": parent["changes"] | {FG: "dyadic-telescope"}}
            assert replay(engine, proof) == replay(engine, parent) | {FG: True}
        proof = json.loads((directory / "euler29.json").read_text())
        axes = replay(engine, proof)
        assert len(axes) == 29 and proof["changes"][FG] == "dyadic-telescope"
        assert all(axes[p] for p in (FG, EULER, HFPP, "torsion-free-homology",
                                     "semilocally-contractible", "pseudoradial", "alpha-3"))
        with pytest.raises(ValueError, match="finite rational"):
            replay(engine, grown | {"euler": True})
        with pytest.raises(ValueError, match="corrections must be neutral"):
            replay(engine, extended | {"euler": True})
        with pytest.raises(ValueError, match="requires a marker"):
            replay(engine, corrected | {"euler": 1})
        with pytest.raises(ValueError, match="marker evidence"):
            replay(engine, corrected | {"marker": "sphere"})
        layers = json.loads((directory / "layers19.json").read_text())
        axes = replay(engine, layers)
        assert len(axes) == 19
        assert {"contains-beta-nat", "pseudoradial", "countable-dimensional",
                "t0", "quasi-sober", "locally-connected"} <= axes.keys()
        assert layers["changes"]["contains-beta-nat"] == "closed-extension(radial-layers)"
        nested = json.loads((directory / "layers23.json").read_text())
        assert len(replay(engine, nested)) == 23
        assert nested["changes"]["contains-beta-nat"] == "open-extension(closed-extension(radial-layers))"
        ordinal = json.loads((directory / "ordinal24.json").read_text())
        chain = json.loads((directory / "ordinal25.json").read_text())
        core = {"contains-beta-nat", "pseudoradial", "countable-dimensional",
                "k2-space", "quasi-sober"}
        small = replay(engine, ordinal)
        large = replay(engine, chain)
        assert len(small) == 24 and core <= small.keys()
        assert len(large) == 25 and core | {"has-isolated-point"} <= large.keys()
        assert not large["has-isolated-point"]
        assert chain["changes"]["contains-beta-nat"] == "open-extension(ordinal-layer-chain)"
        limited = json.loads((directory / "ordinal26.json").read_text())
        assert replay(engine, limited) == large | {"cardinality-at-most-2-to-c": True}
        tagged = json.loads((directory / "ordinal27.json").read_text())
        axes = replay(engine, tagged)
        assert len(axes) == 27 and core <= axes.keys()
        assert axes[COMPACT_OPEN] and axes["cardinality-at-most-2-to-c"] and axes[HFPP]
        assert not axes["has-isolated-point"] and not axes["contains-beta-nat"]
        assert tagged["changes"]["contains-beta-nat"] == "open-extension(tagged-ordinal-chain)"
        forest = json.loads((directory / "forest27.json").read_text())
        axes = replay(engine, forest)
        assert len(axes) == 27 and core <= axes.keys()
        assert axes["coherent"] and axes["cardinality-at-most-2-to-c"] and axes[HFPP]
        assert not axes["has-isolated-point"] and not axes["contains-beta-nat"]
        assert forest["changes"]["contains-beta-nat"] == "open-extension(ordinal-forest-chain)"
        rigid = json.loads((directory / "forest28.json").read_text())
        axes = replay(engine, rigid)
        assert len(axes) == 28 and core <= axes.keys()
        assert all(axes[p] for p in ("coherent", COMPACT_OPEN, "semilocally-contractible",
                                     "cardinality-at-most-2-to-c", HFPP))
        assert not axes["has-isolated-point"] and not axes["contains-beta-nat"]
        assert rigid["changes"]["contains-beta-nat"] == "open-extension(tagged-ordinal-forest)"
        semilocal = json.loads((directory / "cube28.json").read_text())
        assert replay(engine, semilocal) == neutral | {
            COMPACT_OPEN: True, "semilocally-contractible": True,
        }
        radial = json.loads((directory / "radial28.json").read_text())
        cylinder = semilocal["changes"]["contains-beta-nat"]
        power = "open-extension(scott-power-chain)"
        free, cover = replay_cover(engine, radial, [cylinder, power])
        expected = neutral | {
            COMPACT_OPEN: True, "pseudoradial": True, "semilocally-contractible": True,
        }
        del expected["contains-beta-nat"]
        assert free == expected
        assert cover == {
            "axis": "contains-beta-nat",
            "required_changes": {
                cylinder: ["pseudoradial"], power: ["alpha-3", "countable-dimensional"],
            },
            "covered": 13 * 2**25, "uncovered": 3 * 2**25,
        }
        # The forest has no alpha-3 sign. The bouquet forces its failure
        # independently, and all the remaining neutral signs are checked.
        tree = rigid["changes"]["contains-beta-nat"]
        _, more = replay_cover(engine, radial, [cylinder, tree])
        assert more == {
            "axis": "contains-beta-nat",
            "required_changes": {cylinder: ["pseudoradial"], tree: ["alpha-3"]},
            "covered": 14 * 2**25, "uncovered": 2 * 2**25,
        }
        extent = json.loads((directory / "extent29.json").read_text())
        star = "incidence-star-times-interval"
        free, joint = replay_cover(engine, extent, [
            cylinder, tree, star, "radial-interval", "radial-metric",
        ])
        assert len(free) == 29 and joint["axes"] == ["contains-beta-nat", "countable-extent"]
        assert joint["required_changes"][star] == ["collectionwise-hausdorff"]
        assert [f["covered"] for f in joint["faces"]] == [
            536870912, 402653184, 318767104, 243269632,
        ]
        assert joint["covered"] == 1501560832
        assert joint["uncovered"] == 2**31 - joint["covered"]
        fifth = json.loads((directory / "star29.json").read_text())
        assert replay(engine, fifth) == {
            p: v for p, v in free.items() if p != "collectionwise-hausdorff"
        } | {"countable-extent": True}
        window = json.loads((directory / "window30.json").read_text())
        larger, almost = replay_cover(engine, window, [cylinder, tree])
        assert larger == free | {"countable-extent": True}
        assert window["changes"] == extent["changes"] | {"countable-extent": "aronszajn-window-cone"}
        assert almost == {
            "axis": "contains-beta-nat",
            "required_changes": {cylinder: ["pseudoradial"], tree: ["alpha-3"]},
            "covered": 7 * 2**28, "uncovered": 2**28,
        }
        with pytest.raises(ValueError, match="must switch one"):
            replay_cover(engine, radial, ["closed-square"])
        with pytest.raises(ValueError, match="distinct preserved"):
            replay_cover(engine, semilocal, [power])
        with pytest.raises(ValueError, match="distinct preserved"):
            replay_cover(engine, dict(radial, preserve=radial["preserve"] * 2), [power])
        # The proof requires an infinite discrete *first* factor. The swapped
        # product has the same signs but lacks this particular evidence.
        extended["changes"]["finitely-generated-homology"] = "product(real-line,discrete-naturals)"
        with pytest.raises(ValueError, match="compact-open sum evidence"):
            replay(engine, extended)
        full["changes"]["weakly-locally-simply-connected"] = "closed-square"
        with pytest.raises(ValueError, match="sign for weakly-locally-simply-connected"):
            replay(engine, full)
        with pytest.raises(ValueError, match="sign"):
            replay(engine, {"base": "circle", "changes": {"finite-fundamental-group": "circle"}})


@pytest.mark.integration
def test_finite_clopen_orbit_cubes(real_content):
    path = Path(__file__).parents[1] / "notes/full-cubes/orbits12.json"
    template = json.loads(path.read_text())
    standard = template["changes"].copy()
    star = standard.pop("alpha-1")
    with OperatorEngine(real_content, extract_theory_cnf(real_content),
                        only={"sum", "product"}) as engine:
        for alpha in ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4"):
            axes = replay(engine, dict(template, changes=standard | {alpha: star}))
            assert len(axes) == 12
            assert all(axes[p] for p in (alpha, "aleph-space", "finitely-many-orbits", HFPP))
        for axis in GROUP_SIZES:
            proof = {"base": "antipodal-sign-triples", "changes": {axis: "circle"}}
            assert replay(engine, proof) == {axis: True}
            with pytest.raises(ValueError, match="finite clopen"):
                replay(engine, dict(proof, base="product(discrete-naturals,real-line)"))
        with pytest.raises(ValueError, match="missing disjoint sum law"):
            replay(engine, {"base": "point", "changes": {"abelian-homeomorphism-group": "circle"}})


@pytest.mark.integration
def test_window_exchanges(real_content):
    path = Path(__file__).parents[1] / "notes/full-cubes/window30.json"
    window = json.loads(path.read_text())
    core = window["changes"].copy()
    alpha = core.pop("alpha-3")
    split = core.pop("pseudoradial")
    line = core.pop("weakly-lindelof")
    tops = core.pop("well-filtered")
    cylinder = "open-extension(stone-cech-extension-cylinder)"
    forest = "open-extension(tagged-ordinal-forest)"
    choices = [{"pseudoradial": split, "contains-beta-nat": forest}]
    diagonals = ("alpha-1", "alpha-1-5", "alpha-2", "alpha-3", "alpha-4")
    for p in diagonals:
        choices.append({p: alpha, "contains-beta-nat": cylinder})
        choices.append({p: alpha, "pseudoradial": split if p in ("alpha-3", "alpha-4") else cylinder})
    proofs, extensions = [], []
    with _real_engine(real_content) as engine:
        for pair, cover, sober in product(choices, ("weakly-lindelof", "meta-lindelof"),
                                         ("well-filtered", "quasi-sober")):
            changes = core | pair | {cover: line, sober: tops}
            proofs.append({"changes": changes, "marker": window["marker"], "euler": True})
            # With normality or weak infinite dimension, either covering
            # coordinate can be added separately. See the small cover test
            # for the obstruction to adjoining both together with CWH.
            smaller = changes.copy()
            del smaller["collectionwise-hausdorff"]
            cone = smaller.pop("countable-extent")
            for p in ("normal", "weakly-infinite-dimensional"):
                extensions.append({"changes": smaller | {p: cone},
                                   "marker": window["marker"], "euler": True})
        verified = list(replay_many(engine, proofs + extensions))
        seen = {frozenset(axes) for axes in verified[:len(proofs)]}
        assert len(seen) == 44 and all(len(axes) == 30 for axes in seen)
        tight = json.loads((path.parent / "tight29.json").read_text())
        changes = tight["changes"].copy()
        changes["pseudoradial"] = changes.pop("k2-space")
        changes["countable-tightness"] = "open-extension(fortissimo-chain)"
        triple = json.loads((path.parent / "triple29.json").read_text())
        left, right, both = replay_many(engine, [tight, dict(tight, changes=changes), triple])
        assert len(left) == len(right) == len(both) == 29
        assert left.keys() ^ right.keys() == {"k2-space", "pseudoradial"}
        assert both.keys() == (left.keys() | right.keys()) - {"countable-dimensional"}
        assert triple["changes"]["pseudoradial"] == "open-extension(tagged-negative-split)"
        assert triple["changes"]["k2-space"] == "open-extension(tagged-cocountable-point)"
        assert tight["changes"]["countable-pi-character"] == "open-extension(tagged-tight-sigma)"
        union = set.union(set(), *seen)
        assert (left.keys() | right.keys()) - union == {"countable-tightness"}
        twin = json.loads((path.parent / "twin30.json").read_text())
        extra = {"semilocally-contractible": "twin-cones"}
        assert twin["changes"] == triple["changes"] | extra
        assert len(replay(engine, twin)) == 30
        wide = union | left.keys()
        near = set(twin["changes"]) | {"countable-dimensional"}
        assert len(near) == 29
        for filename, projection, expected in (
            ("window37.json", union, 3_082_616_832),
            ("tight38.json", wide, 4_482_859_008),
            ("twin40.json", wide | {"strongly-choquet", "radial"}, 7_210_762_240),
        ):
            joint = json.loads((path.parent / "covers" / filename).read_text())
            axes = joint["axes"]
            assert len(axes) == len(projection) - 2
            assert set(axes) | {HFPP, EULER} == projection
            laws = correction_laws(engine, sum_laws(engine, axes) | {COMPACT_OPEN: True})
            assert set(axes) == laws.keys()
            assert all(real_content.properties[p].lean_invariant for p in axes)
            names = [joint["marker"], *joint["suppliers"]]
            sources = additional_suppliers(engine, names)
            rows, labels = matrix(engine, laws, marked=True, expanded=True, sources=sources,
                                  euler=True)
            # Use the same neutral marker for every output. Count each set of
            # changes once, then use both independent switches on each set.
            assert list(labels) == names
            assert rows[0] == "0" * len(axes) + "1"
            assert 4 * count_cnf({row[:-1] for row in rows}, 0) == expected
            if projection == wide:
                indices = [i for i, p in enumerate(laws) if p in near]
                restricted = {"".join(row[i] for i in indices) for row in rows}
                assert 4 * count_cnf(restricted, 0) == 15 * 2**27
            if filename == "twin40.json":
                pool = Pool(tuple(laws), rows, marked=True)
                maxima, _ = pool.maxima(restarts=2, swaps=4)
                # Independently check each coordinate set with both switches
                # and a concrete recipe for its marker and every change.
                tied = [dict(pool.build(ps).certificate(labels, marked=True), euler=True)
                        for ps in maxima]
                largest = {frozenset(axes) for axes in replay_many(engine, tied)}
                assert len(largest) == len(tied) == 136
                assert seen <= largest
                assert all(len(ps) == 30 for ps in largest)
                assert sum("countable-tightness" in ps for ps in largest) == 68
                assert set.union(set(), *largest) == projection
        sides = {frozenset(axes) for axes in verified[len(proofs):]}
        assert len(sides) == 88 and all(len(axes) == 29 for axes in sides)
        assert len({s - {"weakly-lindelof", "meta-lindelof"} for s in sides}) == 44
        # Reusing a recipe under another label must recheck its signs.
        bad = dict(window, changes=window["changes"] | {"alpha-3": line})
        with pytest.raises(ValueError, match="sign"):
            list(replay_many(engine, [window, bad]))


@pytest.mark.integration
def test_group_markers_cover_every_combination(real_content):
    directory = Path(__file__).parents[1] / "notes/full-cubes"
    original = json.loads((directory / "cube26.json").read_text())
    operators = {"sum", "open-extension", "closed-extension"}
    with OperatorEngine(real_content, extract_theory_cnf(real_content), only=operators) as engine:
        for dimension in (14, 16):
            proof = json.loads((directory / f"group{dimension}.json").read_text())
            assert len(replay(engine, proof)) == dimension
            assert len(proof["group_axes"]) == 4
            assert "cardinality-at-most-2-to-c" in proof["changes"]
            if dimension == 16:
                assert proof["changes"].keys() <= original["changes"].keys()
                assert proof["changes"].keys() <= group_laws(engine, proof, original["changes"]).keys()
        proof["markers"][1] = proof["markers"][0]
        with pytest.raises(ValueError, match="duplicate group assignment"):
            replay(engine, proof)


def test_chain_stars_are_not_weakly_lindelof(real_content):
    homotopy = {FG: True, "contractible": True, "pseudocompact": True}
    base = {"torsion-homeomorphism-group": True, "weakly-lindelof": False}
    expected = {name: {**base, **homotopy, "cardinality-at-most-2-to-c": small}
                for name, small in (("omega-one-chain-star", True), ("large-chain-star", False))}
    expected |= {f"sum({name},two-pole-three-point-discrete)":
                 {**base, FG: True, "pseudocompact": True, EULER: True}
                 for name in tuple(expected)}
    with _real_engine(real_content) as engine:
        rows = {name: row for name, row, _ in additional_suppliers(engine, expected)}
    for name, values in expected.items():
        assert {p: rows[name].get(p) for p in values} == values, name


def test_finite_set_orders_and_trees(real_content):
    base = {"torsion-homeomorphism-group": True, "weakly-lindelof": False}
    sizes = (("finite-subset-upper-sets", True), ("large-finite-subset-upper-sets", False),
             ("omega-one-finite-set-tree", True), ("large-finite-set-tree", False))
    expected = {name: {**base, "cardinality-at-most-2-to-c": small} for name, small in sizes}
    for name, _ in sizes[:2]:
        expected[name] |= {"finitely-many-orbits": True, "meta-lindelof": False,
                           "coherent": False,
                           "finitely-generated-fundamental-group": False}
    for name, _ in sizes[2:]:
        expected[name] |= {"contractible": True, "finite-dimensional": True, "metacompact": True,
                           "semiregular": True, "well-filtered": True, "coherent": True}
    expected |= {
        "sum(omega-one-finite-set-tree,two-pole-three-point-discrete)":
            {**base, EULER: True, "finite-dimensional": True},
        "product(large-finite-subset-upper-sets,pointed-higman-order)":
            {**base, "finitely-many-orbits": True, "h-space": False},
    }
    with OperatorEngine(real_content, extract_theory_cnf(real_content)) as engine:
        rows = {name: row for name, row, _ in additional_suppliers(engine, expected)}
    for name, values in expected.items():
        assert {p: rows[name].get(p) for p in values} == values, name


def test_core_patterns_for_stabilizers_and_abelian_groups(real_content):
    """Three-property patterns on the 21 properties forced into every cube of size 42."""
    abelian, countable = "abelian-homeomorphism-group", "countable-homeomorphism-group"
    torsion, stabilizers = "torsion-homeomorphism-group", "nontrivial-point-stabilizers"
    compact_open, cut = "compact-open-homeo-group", "has-cut-point"
    order = "rigid-nine-point-order"
    expected = {
        f"sum(real-layered-space,{order})":
            {EULER: True, abelian: True, compact_open: False, countable: False, torsion: False,
             stabilizers: False},
        f"sum(sharp-layered-space,{order})":
            {EULER: True, abelian: False, countable: True, torsion: False, stabilizers: False},
        f"sum(open-extension-rigid-tree-layer,{order})":
            {EULER: True, abelian: True, "countable-pi-character": False, stabilizers: False},
        f"sum(closed-extension-rigid-tree-layer,{order})":
            {EULER: True, abelian: True, "k1-space": False, countable: True, torsion: True,
             stabilizers: False},
        "paired-plane":
            {"nowhere-locally-compact": True, "cozero-complemented": False, stabilizers: False,
             abelian: True, compact_open: True, countable: True, torsion: True},
        "closed-extension(sum(affine-order,one-point-space))":
            {abelian: False, cut: True, stabilizers: False},
        "closed-extension(sum(right-order-integers,one-point-space))":
            {compact_open: False, cut: True, stabilizers: False},
        "finite-subset-order": {compact_open: False, torsion: True, stabilizers: False},
        "closed-extension(finite-subset-order)": {stabilizers: False},
        "finite-subset-upper-sets":
            {"countable-dimensional": True, countable: False, stabilizers: False},
    }
    with OperatorEngine(real_content, extract_theory_cnf(real_content)) as engine:
        rows = {name: row for name, row, _ in additional_suppliers(engine, expected)}
    for name, values in expected.items():
        assert {p: rows[name].get(p) for p in values} == values, name


@pytest.mark.integration
def test_forced_triples(real_content, monkeypatch):
    monkeypatch.syspath_prepend(Path(__file__).resolve().parents[1] / "tools")
    from check_triples import CERTIFICATE, check
    with OperatorEngine(real_content, extract_theory_cnf(real_content)) as engine:
        assert not check(engine, json.loads(CERTIFICATE.read_text()))


def _install_extra_parallel_cubes() -> None:
    import functools as _ft

    g = globals()
    for name in EXTRA_CUBES:
        fn = g[name]
        _EXTRA_CUBE_ORIGINALS[name] = fn

        def _make_wrapper(_name, _fn):
            @_ft.wraps(_fn)
            def _wrapped(real_content, _parallel_heavy_cubes):
                if _parallel_heavy_cubes is not None and _name in _parallel_heavy_cubes:
                    _assert_cube_check(_parallel_heavy_cubes, _name, lambda: _fn(real_content))
                    return
                _fn(real_content)
            return _wrapped

        w = _make_wrapper(name, fn)
        # Ensure pytest sees the extra fixture parameter `_parallel_heavy_cubes` rather than
        # `_fn`'s original `(real_content)` signature from `@functools.wraps`.
        delattr(w, "__wrapped__")
        g[name] = w


_install_extra_parallel_cubes()
