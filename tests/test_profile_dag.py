"""Unit and integration tests for profile reachability DAG, SCC condensation, and meta-#SAT."""
from __future__ import annotations

import json
import math
import os
import traceback

import pytest
from forked import exit_child

from topology_by_example import profile_dag
from topology_by_example.profile_dag import (
    OperatorEngine,
    ProfileDAGReport,
    TheoryCNF,
    analyze_obstructions,
    build_profile_dag,
    compile_bitwise_sum,
    compute_cones,
    condense_dag,
    count_dag_worlds,
    count_study_distinct_profiles,
    decode_profile,
    discover_symbolic_reductions,
    encode_profile,
    extract_theory_cnf,
    tarjan_scc,
)


def test_encode_decode_roundtrip():
    props = ["a", "b", "c", "d"]
    vals = {"a": True, "b": False, "c": True, "d": False}
    bits = encode_profile(vals, props)
    assert bits == 0b0101
    assert decode_profile(bits, props) == vals


def test_tarjan_scc_and_condensation():
    # Graph: cycle {0, 1, 2} -> node 3 -> cycle {4, 5}, plus isolated node 6
    nodes = [0, 1, 2, 3, 4, 5, 6]
    adj = {
        0: [1],
        1: [2],
        2: [0, 3],
        3: [4],
        4: [5],
        5: [4],
        6: [],
    }
    sccs = tarjan_scc(nodes, adj)
    assert [set(c) for c in sccs] == [{0, 1, 2}, {4, 5}, {3}, {6}]

    sccs2, node_to_scc, dag_out, dag_in = condense_dag(nodes, adj)
    assert sccs2 == sccs
    c012 = node_to_scc[0]
    c3 = node_to_scc[3]
    c45 = node_to_scc[4]
    c6 = node_to_scc[6]
    assert dag_out[c012] == {c3}
    assert dag_out[c3] == {c45}
    assert dag_out[c45] == set()
    assert dag_out[c6] == set()
    assert dag_in[c45] == {c3}

    up, down = compute_cones(len(sccs2), dag_out, dag_in)
    assert up[c012] == {c012, c3, c45}
    assert down[c45] == {c012, c3, c45}
    assert up[c6] == {c6}
    assert down[c6] == {c6}


def test_count_dag_worlds_exact_information_identities():
    # 0 SCCs -> 1 world (0 bits)
    w, b, _ = count_dag_worlds(0, {}, prefer_pyganak=False)
    assert w == 1 and b == 0.0

    # 3 isolated SCCs -> 2^3 = 8 worlds (3.0 bits)
    w, b, _ = count_dag_worlds(3, {0: [], 1: [], 2: []}, prefer_pyganak=False)
    assert w == 8 and math.isclose(b, 3.0)

    # Single directed edge 0 -> 1 -> 3 worlds (log2 3 ~= 1.585 bits; saves 0.415 bits)
    w, b, _ = count_dag_worlds(2, {0: [1], 1: []}, prefer_pyganak=False)
    assert w == 3 and math.isclose(b, math.log2(3), rel_tol=1e-9)

    # 4 disjoint one-way pairs -> 3^4 = 81 worlds
    adj_pairs = {2 * i: [2 * i + 1] for i in range(4)}
    w, b, _ = count_dag_worlds(8, adj_pairs, prefer_pyganak=False)
    assert w == 81 and math.isclose(b, 4 * math.log2(3), rel_tol=1e-9)

    # Anti-fan-out property: 1 hub 0 -> {1..10} has 2^10 + 1 = 1025 worlds (saves < 1 bit!)
    adj_hub = {0: list(range(1, 11))}
    w, b, _ = count_dag_worlds(11, adj_hub, prefer_pyganak=False)
    assert w == (1 << 10) + 1
    assert 11.0 - b < 1.0  # strictly less than 1 bit saved regardless of fan-out!

    # Chain of length 5 -> 6 upper sets
    adj_chain = {i: [i + 1] for i in range(4)}
    w, b, _ = count_dag_worlds(5, adj_chain, prefer_pyganak=False)
    assert w == 6

    # Binary hyperedge (0 & 1 => 2) eliminates only (1, 1, 0): 7 of 8 worlds
    w, b, _ = count_dag_worlds(3, {}, hyperedges=[(0, 1, 2)], prefer_pyganak=False)
    assert w == 7

    # Component factorization across disjoint sub-DAGs:
    # isolated (2) * edge (3) * chain3 (4) * hyperedge (7) = 168 worlds
    adj_multi = {
        1: [2],
        3: [4],
        4: [5],
    }
    w, b, _ = count_dag_worlds(9, adj_multi, hyperedges=[(6, 7, 8)], prefer_pyganak=False)
    assert w == 2 * 3 * 4 * 7
    assert math.isclose(b, math.log2(168), rel_tol=1e-9)


def test_analyze_obstructions_cone_invariants_and_excluding_tuples():
    # 3 properties (a, b, c):
    # witnessed rows: (0,0,0), (1,0,0), (0,1,0), (1,1,0) -> all have c=False!
    # unresolved rows: r0=(0,0,1), r1=(1,0,1), r2=(1,1,1) with DAG r0 -> r1 -> r2
    props = ("a", "b", "c")
    w_rows = [0b000, 0b001, 0b010, 0b011]
    u_rows = (0b100, 0b101, 0b111)
    dag_out = {0: {1}, 1: {2}, 2: set()}
    dag_in = {0: set(), 1: {0}, 2: {1}}
    up, down = compute_cones(3, dag_out, dag_in)
    rep = ProfileDAGReport(
        label="synthetic",
        target_props=props,
        ambient=(),
        truncated=False,
        u_zfc=7,
        u_cons=7,
        witnessed_zfc_named=4,
        witnessed_zfc_closure=4,
        witnessed_cons_extra=0,
        excluded_cons_only=0,
        independent_two_sided=0,
        unresolved_zfc_rows=u_rows,
        edge_count=2,
        edge_by_operator={"op": 2},
        sccs=[[0], [1], [2]],
        dag_out=dag_out,
        dag_in=dag_in,
        up_cones=up,
        down_cones=down,
        meta_worlds=4,
        effective_independent_rows=2.0,
        meta_backend="modelcount",
    )
    sinks, sources = analyze_obstructions(rep, witnessed_rows=w_rows, top_k=2)
    assert len(sinks) == 1
    assert sinks[0].cone_rows == 3
    # Across {r0, r1, r2}, only c=True is invariant
    assert sinks[0].cone_invariant_literals == (("c", True),)
    assert sinks[0].minimal_excluding_tuples == ((("c", True),),)
    assert len(sources) == 1
    assert sources[0].cone_rows == 3


def test_conditional_union_agrees_with_brute_force_when_contexts_imply_others(monkeypatch):
    from itertools import product
    from random import Random

    # Count through the copies of the auxiliary variables, not by listing the rows.
    monkeypatch.setattr(TheoryCNF, "enumerate_models", lambda *args, **kw: ([], True))
    rng = Random(3)
    dropped = 0
    for _ in range(150):
        n, kept = 7, 4
        props = tuple(f"p{i}" for i in range(1, n + 1))

        def clause():
            return tuple(v * rng.choice((1, -1)) for v in rng.sample(range(1, n + 1), rng.choice((2, 2, 3))))

        base = tuple(clause() for _ in range(6))
        first = [clause() for _ in range(3)]
        contexts = {("a",): first, ("b",): first[:1], ("c",): [clause()], ("d",): [clause(), clause()]}
        theory = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, base, contexts)
        dropped += len(contexts) - len(profile_dag._strongest_contexts(base, list(contexts.values())))

        def rows(clauses):
            return {m[:kept] for m in product((False, True), repeat=n)
                    if all(any(m[abs(v) - 1] == (v > 0) for v in cl) for cl in clauses)}

        expected = set.intersection(*(rows([*base, *extra]) for extra in contexts.values()))
        assert theory.count_all_conditional_union(props[:kept])[0] == len(expected)
    assert dropped >= 150


def test_count_all_conditional_union_avoids_aux_contradiction():
    """Projected conditional counting gives each axiom context its own auxiliary variable copy."""
    # target=1, aux=2. Under CH: target -> aux (-1, 2). Under ~CH: target -> ~aux (-1, -2).
    # Projected onto target alone, target=True survives CH (with aux=True) AND survives ~CH
    # (with aux=False), so BOTH assignments to target survive (count == 2), whereas naively
    # conjoining CH and ~CH on the shared aux variable would falsely exclude target=True!
    th = TheoryCNF(
        all_props=("target", "aux"),
        var={"target": 1, "aux": 2},
        zfc_clauses=(),
        conditional_clauses={
            ("ch",): ((-1, 2),),
            ("~ch",): ((-1, -2),),
        },
    )
    u_proj, _ = th.count_all_conditional_union(target_props=("target",))
    assert u_proj == 2
    # Unprojected (full 2-prop space): (target=True, aux=True) is refuted by ~CH and
    # (target=True, aux=False) is refuted by CH, so only the 2 target=False rows survive.
    u_full, _ = th.count_all_conditional_union(target_props=None)
    assert u_full == 2


def test_count_study_distinct_profiles_includes_incompatible_partials():
    """Partial-profile spaces incompatible with complete witnesses count toward study lower bounds."""
    props = ("a", "b", "c")
    rows = [
        ("complete-1", True, {"amb": True, "a": True, "b": True, "c": True}),
        ("partial-2", True, {"amb": True, "a": True, "b": False}),
        ("partial-3", True, {"amb": True, "a": False}),
        ("partial-dup", True, {"amb": True, "a": True}),  # compatible with complete-1 and partial-2
        ("cond-4", False, {"amb": True, "a": False, "c": False}),
        ("outside", True, {"amb": False, "a": False, "b": False, "c": False}),
    ]
    comp_bits = [encode_profile({"a": True, "b": True, "c": True}, props)]
    lzn, lzt, lcn, lct = count_study_distinct_profiles(
        props, ("amb",), rows, complete_zfc_bits=comp_bits, complete_cons_bits=comp_bits
    )
    assert lzn == 3
    assert lzt == 3
    assert lcn >= 3
    assert lct >= 3


@pytest.fixture(scope="module")
def real(real_content):
    """The real content, its theory and an operator engine (a cache of compiled operators and
    solvers, which no test changes), made once for the tests below."""
    c = real_content
    theory = extract_theory_cnf(c)
    with OperatorEngine(c, theory) as engine:
        yield c, theory, engine


def _run_forked_dag_checks(groups: list[list[tuple[str, object]]]) -> dict[str, str]:
    children: list[tuple[int, int]] = []
    for group in groups:
        if not group:
            continue
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            import gc
            gc.disable()
            os.close(r_fd)
            res: dict[str, str] = {}
            for name, fn in group:
                try:
                    fn()
                    res[name] = ""
                except BaseException:
                    res[name] = traceback.format_exc()
            exit_child(w_fd, json.dumps(res).encode("utf-8"))
        os.close(w_fd)
        children.append((pid, r_fd))
    out: dict[str, str] = {}
    for pid, r_fd in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        if status != 0 or not parts:
            raise AssertionError(f"forked dag worker exited with status {status}")
        out.update(json.loads(b"".join(parts).decode("utf-8")))
    return out


def _assert_dag_check(results: dict[str, str] | None, name: str, fn) -> None:
    if results is None:
        fn()
        return
    err = results[name]
    if err:
        raise AssertionError(err)


@pytest.fixture(scope="module")
def _parallel_dag_checks(request, real) -> dict[str, str] | None:
    """Run the independent heavy read-only DAG checks (and unit-propagation fuzz seeds)
    concurrently across 4 forked workers, splitting `weak_sep` into DAG + reductions."""
    n_workers = min(4, os.process_cpu_count() or 1)
    if (
        n_workers <= 1
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or len(request.session.items) < 4
    ):
        return None
    from topology_by_example import profile_dag

    has_native = profile_dag._NATIVE_UNIT is not None
    selected_seeds = [
        item.callspec.params["seed"]
        for item in request.session.items
        if item.originalname == "test_native_unit_propagation_is_the_sat_solvers"
        and hasattr(item, "callspec")
        and "seed" in item.callspec.params
    ]
    groups: list[list[tuple[str, object]]] = [
        [("weak_sep_dag", lambda: _check_weak_sep_dag(real))],
        [*([("native_edge", lambda: _check_native_edge(real))] if has_native else [])],
        [
            ("main_68", lambda: _check_main_68(real)),
            *([
                (f"unit_seed_{s}", lambda s=s: _check_unit_prop_seed(s))
                for s in selected_seeds[::2]
            ] if has_native else []),
        ],
        [
            ("weak_sep_reds", lambda: _check_weak_sep_reds(real)),
            *([
                (f"unit_seed_{s}", lambda s=s: _check_unit_prop_seed(s))
                for s in selected_seeds[1::2]
            ] if has_native else []),
        ],
    ]
    groups = [g for g in groups if g]
    return _run_forked_dag_checks(groups)


@pytest.mark.integration
def test_profile_dag_on_real_weak_separation_slice(real, _parallel_dag_checks):
    _assert_dag_check(_parallel_dag_checks, "weak_sep_dag", lambda: _check_weak_sep_dag(real))
    _assert_dag_check(_parallel_dag_checks, "weak_sep_reds", lambda: _check_weak_sep_reds(real))


def _check_weak_sep_dag(real):
    c, theory, engine = real
    s = c.slices["weak-separation"]
    rep = build_profile_dag(
        c,
        s.properties,
        s.ambient,
        label="slice:weak-separation",
        theory=theory,
        engine=engine,
    )
    assert not rep.truncated
    assert rep.u_zfc == 249
    assert rep.witnessed_zfc_closure >= 200
    assert rep.scc_count <= rep.unresolved_count
    assert rep.effective_independent_rows is not None
    assert rep.effective_independent_rows <= rep.scc_count + 1e-9
    summary = rep.to_summary_dict()
    assert summary["u_zfc"] == 249


def _check_weak_sep_reds(real):
    c, _theory, engine = real
    s = c.slices["weak-separation"]
    reds = discover_symbolic_reductions(engine, s.properties, s.ambient, count_collapsed=False)
    assert any(r.verified and r.canonical_op == "kolmogorov-quotient" for r in reds)


@pytest.mark.integration
def test_compile_bitwise_sum_and_symbolic_reductions_on_main_68(real, _parallel_dag_checks):
    _assert_dag_check(_parallel_dag_checks, "main_68", lambda: _check_main_68(real))


def _check_main_68(real):
    c, theory, engine = real
    main_props = tuple(sorted(pid for pid, p in c.properties.items() if p.main))
    compiled = compile_bitwise_sum(engine, main_props)
    assert compiled is not None
    assert compiled.is_complete
    # Spot-check bitwise sum matches exact SAT engine on two concrete spaces
    from topology_by_example.content import space_row

    ra = dict(space_row(c, "real-line").values)
    rb = dict(space_row(c, "two-point-indiscrete").values)
    sat_bits = engine.evaluate_edge_on_slice("sum", ra, main_props, arg2_vals=rb)
    assert sat_bits is not None
    bit_bits = compiled.apply(encode_profile(ra, main_props), encode_profile(rb, main_props))
    assert bit_bits == sat_bits

    reds = discover_symbolic_reductions(engine, main_props, count_collapsed=False)
    assert any(
        r.verified and r.canonical_op == "kolmogorov-quotient" and r.inverse_op == "single-point-blowup"
        for r in reds
    )


def _solver_propagation(clauses, assumptions):
    """PySAT's propagation on a solver that was only given the clauses: whether it went without
    a conflict and, if so, the set of the literals it set."""
    from pysat.solvers import Solver

    with Solver(name="g4", bootstrap_with=clauses) as solver:
        ok, lits = solver.propagate(assumptions=assumptions)
    return ok, (set(lits) if ok else None)


def _check_unit_prop_seed(seed: int) -> None:
    import random

    from topology_by_example import profile_dag

    rng = random.Random(seed)
    failed = 0
    for _ in range(150):
        n = rng.randrange(2, 14)
        lit = lambda: rng.choice((1, -1)) * rng.randrange(1, n + 1)  # noqa: E731
        clauses = [
            [lit() for _ in range(rng.choice((1, 2, 2, 2, 3, 3, 4)))]
            for _ in range(rng.randrange(0, 3 * n))
        ]
        native = profile_dag._NATIVE_UNIT(clauses)
        for _ in range(4):
            assumptions = [lit() for _ in range(rng.randrange(0, 5))]
            ok, lits = _solver_propagation(clauses, assumptions)
            got_ok, got = native.propagate(assumptions)
            assert got_ok == ok
            assert not ok or set(got) == lits and len(got) == len(lits)
            failed += not ok
            # with literals given: as if they were unit clauses
            given = [lit() for _ in range(rng.randrange(0, 3))]
            ok, lits = _solver_propagation(clauses + [[g] for g in given], assumptions)
            got_ok, got = native.propagate(assumptions, given)
            assert got_ok == ok
            assert not ok or set(got) == lits
    assert 100 < failed < 1100


@pytest.mark.parametrize("seed", range(4))
def test_native_unit_propagation_is_the_sat_solvers(seed, _parallel_dag_checks):
    """The Rust unit propagator (``_query.UnitPropagator``) against Glucose's ``propagate``, on
    random clause sets with unit clauses, contradictions, repeated literals and tautologies."""
    from topology_by_example import profile_dag

    if profile_dag._NATIVE_UNIT is None:
        pytest.skip("the extension lacks the unit propagation kernel")
    key = f"unit_seed_{seed}"
    if _parallel_dag_checks is not None and key in _parallel_dag_checks:
        _assert_dag_check(_parallel_dag_checks, key, lambda: _check_unit_prop_seed(seed))
        return
    _check_unit_prop_seed(seed)


def _without_solvers(engine: OperatorEngine) -> OperatorEngine:
    """An engine with the compiled operators of ``engine`` and no solver or propagator yet."""
    import copy

    fresh = copy.copy(engine)
    fresh._solvers, fresh._propagators, fresh._reduction_solvers = {}, {}, {}
    return fresh


@pytest.mark.integration
def test_native_edge_evaluation_is_the_reference(real, _parallel_dag_checks):
    """``OperatorEngine.evaluate_edge_literals`` with the shared Rust propagator against the
    reference (a solver of the operator's own clauses, which has solved nothing yet), for a
    sample of operators and rows; and ``evaluate_edge_literals_each`` against the single calls."""
    from topology_by_example import profile_dag

    if profile_dag._NATIVE_UNIT is None:
        pytest.skip("the extension lacks the unit propagation kernel")
    _assert_dag_check(_parallel_dag_checks, "native_edge", lambda: _check_native_edge(real))


def _check_native_edge(real):
    import random

    from topology_by_example import profile_dag
    from topology_by_example.content import space_row

    c, theory, engine = real
    rng = random.Random(5)
    s = c.slices["weak-separation"]
    plans = [engine.slice_plan(s.properties, s.ambient), engine.slice_plan(s.properties, ())]
    full = [dict(space_row(c, sid).values) for sid in rng.sample(sorted(c.spaces), 8)]
    amb = {(a[1:] if a.startswith("~") else a): not a.startswith("~") for a in s.ambient}
    partial = [{**amb, **decode_profile(rng.randrange(1 << len(s.properties)), s.properties)}
               for _ in range(8)]
    # The random spaces change with the catalogue and can all have partial profiles.
    # Keep examples with enough known signs to exercise successful propagation too.
    full.extend(dict(space_row(c, sid).values) for sid in (
        "one-point-space", "indiscrete-pair", "sierpinski-space", "discrete-naturals",
        "cofinite-naturals", "unit-interval", "real-line", "opc-discrete-naturals",
    ))
    rows = full + partial
    unary = [o for o, op in engine.operators.items() if op.arity == 1]
    binary = [o for o, op in engine.operators.items() if op.arity == 2]
    answers = 0
    # (an engine asks an operator's solver once it has one, so both sides start without any: the
    # solvers of ``reference`` are made here, and only propagate)
    with _without_solvers(engine) as reference, _without_solvers(engine) as native:
        for op_id in rng.sample(unary, 4) + binary:
            op = engine.operators[op_id]
            for plan in plans:
                for row in rows:
                    lits = engine.arg_literals(row)
                    if op.arity == 2:
                        seconds = [engine.arg_literals(r, theory.nvars) for r in rng.sample(rows, 3)]
                        expected = [reference._edge_literals_reference(op_id, lits + l2, plan)
                                    for l2 in seconds]
                        assert [native.evaluate_edge_literals(op_id, lits + l2, plan)
                                for l2 in seconds] == expected
                        assert native.evaluate_edge_literals_each(op_id, lits, seconds, plan) == expected
                    else:
                        expected = [reference._edge_literals_reference(op_id, lits, plan)]
                        assert [native.evaluate_edge_literals(op_id, lits, plan)] == expected
                    answers += sum(e is not None for e in expected)
        assert answers > 20
        assert not native._solvers and not reference._propagators
        # an operator that has a solver is answered by it
        with pytest.MonkeyPatch.context() as monkeypatch:
            lits = engine.arg_literals(rows[0])
            answer = native.evaluate_edge_literals(unary[0], lits, plans[1])
            solver = native._solver(unary[0])
            monkeypatch.setattr(solver, "propagate", lambda assumptions: (False, []))
            assert native.evaluate_edge_literals(unary[0], lits, plans[1]) is None
            assert native.evaluate_edge_literals_each(unary[0], lits, [[]], plans[1]) == [None]
    # and so is every operator when the extension lacks the kernel
    with pytest.MonkeyPatch.context() as monkeypatch:
        monkeypatch.setattr(profile_dag, "_NATIVE_UNIT", None)
        with _without_solvers(engine) as plain:
            assert plain.evaluate_edge_literals(unary[0], lits, plans[1]) == answer
            assert plain.evaluate_edge_literals_each(unary[0], lits, [[]], plans[1]) == [answer]
            assert not plain._propagators and unary[0] in plain._solvers


def test_cubes_partition_the_projected_models():
    from topology_by_example.modelcount import count_models
    from topology_by_example.profile_dag import split_cubes

    # Variable 1 is fixed at the root, 9 is in no clause, and 7 and 8 are not counted.
    clauses = [(1,), (-1, 2, 3), (-2, 4), (-3, 5), (-4, -5, 6), (7, 8), (-6, 7)]
    counted = [1, 2, 3, 4, 5, 6, 9]
    whole = count_models(clauses, 9, project=counted)[0]
    for max_open in (0, 2, 4, 9):
        cubes = split_cubes(9, clauses, counted, max_open)
        parts = [count_models([*clauses, *((lit,) for lit in cube)], 9, project=counted)[0] for cube in cubes]
        assert sum(parts) == whole
        assert all(abs(lit) in counted for cube in cubes for lit in cube)
    assert len(split_cubes(9, clauses, counted, 9)) == 1
    assert split_cubes(9, [*clauses, (-1,)], counted, 0) == []


def test_split_count_agrees_with_a_single_count():
    from topology_by_example import profile_dag

    if not profile_dag.has_pyganak():
        pytest.skip("optional pyganak")
    clauses = [(i, i + 1, -(i + 2)) for i in range(1, 29)]
    for sampling in (None, list(range(1, 21))):
        whole = profile_dag._ganak_count(30, clauses, sampling)
        for jobs in (1, 2):
            assert profile_dag.split_model_count(30, clauses, sampling, max_open=12, jobs=jobs) == whole


def test_native_sum_closure_agrees_with_python(monkeypatch):
    import random

    from topology_by_example import profile_dag

    if profile_dag._NATIVE_SUM_CLOSURE is None:
        pytest.skip("needs the Rust extension")
    # Constant, AND, OR and a table on two bits of each summand.
    table = {(a, b): (a ^ b) & 1 == 1 and a != 3 for a in range(4) for b in range(4)}
    rules = profile_dag.CompiledBitwiseSum(
        target_props=tuple("abcdefg"), const_zero_mask=0, const_one_mask=1, and_mask=0b1110, or_mask=0b110000,
        table_rules=((6, (3, 6), table),), uncompiled_bits=())
    rng = random.Random(0)
    pool = {rng.randrange(256) for _ in range(12)}
    generators = sorted(pool)[:5]
    expected, frontier = set(pool), set(pool)
    for _ in range(8):
        frontier = {rules.apply(a, b) for a in frontier for b in generators} - expected
        expected |= frontier
    got = profile_dag._NATIVE_SUM_CLOSURE(list(pool), list(pool), generators, *rules.native_rules(), 8, 10**6)
    assert set(got) == expected and len(got) == len(expected)
