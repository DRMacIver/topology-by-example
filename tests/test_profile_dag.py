"""Unit and integration tests for profile reachability DAG, SCC condensation, and meta-#SAT."""
from __future__ import annotations

import math

import pytest

from topology_by_example.content import load_content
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
def real():
    """The real content and its theory, loaded once for the tests below."""
    c = load_content()
    return c, extract_theory_cnf(c)


@pytest.mark.integration
def test_profile_dag_on_real_weak_separation_slice(real):
    c, theory = real
    s = c.slices["weak-separation"]
    with OperatorEngine(c, theory) as engine:
        rep = build_profile_dag(
            c,
            s.properties,
            s.ambient,
            label="slice:weak-separation",
            theory=theory,
            engine=engine,
        )
        reds = discover_symbolic_reductions(engine, s.properties, s.ambient, count_collapsed=False)
    assert not rep.truncated
    assert rep.u_zfc == 249
    assert rep.witnessed_zfc_closure >= 200
    assert rep.scc_count <= rep.unresolved_count
    assert rep.effective_independent_rows is not None
    assert rep.effective_independent_rows <= rep.scc_count + 1e-9
    assert any(r.verified and r.canonical_op == "kolmogorov-quotient" for r in reds)
    summary = rep.to_summary_dict()
    assert summary["u_zfc"] == 249


@pytest.mark.integration
def test_compile_bitwise_sum_and_symbolic_reductions_on_main_68(real):
    c, theory = real
    main_props = tuple(sorted(pid for pid, p in c.properties.items() if p.main))
    with OperatorEngine(c, theory) as engine:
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
