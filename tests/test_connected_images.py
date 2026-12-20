"""Distinguish the two poles, the two extensions and the old marker-only outputs."""

from types import SimpleNamespace

from topology_by_example import finite_sums as sums
from topology_by_example.connected_images import (
    CONNECTED, H1, HYPER, PATH, POLES, Image, connected_images, extra_profiles, project,
)
from topology_by_example.finite_sums import EMPTY, HFPP
from topology_by_example.profile_dag import OperatorEngine, TheoryCNF


def operators():
    props = ("a", "b", CONNECTED, EMPTY, HFPP, HYPER, PATH, H1)
    th = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, ((-7, 3),), {})
    ops = {}
    rules = {}

    def add(name, *clauses):
        ops[name] = SimpleNamespace(arity=1, lean="op", stub=False)
        rules[name] = SimpleNamespace(
            kind="transfer", operator=name, status="lean", axioms=(), conditions=(), rule=None,
            clauses=clauses + (
                (("result", EMPTY, False),),
                (("result", PATH, True),),
                (("arg1", "a", True), ("result", "a", False)),
                (("arg1", "a", False), ("result", "a", True)),
                # One direction alone cannot copy b.
                (("arg1", "b", True), ("result", "b", False)),
            ))

    for name, hyper in (("open-extension", False), ("closed-extension", True)):
        add(name, (("result", HYPER, hyper),), (("result", HFPP, True),))
    add(POLES, (("arg1", HFPP, True), ("result", HFPP, False)),
        (("arg1", PATH, True), ("result", H1, False)),
        (("arg1", PATH, False), ("result", H1, True)))
    content = SimpleNamespace(operators=ops, theorems=rules,
                              properties={p: SimpleNamespace(lean_invariant="inv") for p in props})
    return OperatorEngine(content, th), props


def test_projection_and_visibility():
    engine, props = operators()
    with engine:
        laws = {"a": True, "b": False}
        images = list(connected_images(engine, props, laws))
        assert len(images) == 4 and all(im.copied == ("a",) for im in images)
        assert project({"?1", "10", "1?"}, laws, images[0]) == {"?", "1"}
        for hidden, n in [(HFPP, 0), (CONNECTED, 0), (H1, 2), (HYPER, 2)]:
            assert len(list(connected_images(engine, set(props) - {hidden}, laws))) == n
        engine.content.operators[POLES].stub = True
        assert len(list(connected_images(engine, props, laws))) == 2


def test_only_positive_images_pay_for_possible_marker_collisions():
    images = [Image(str(i), ("a",), {HFPP: i < 2}) for i in range(4)]
    assert extra_profiles(images, (3, 2, 4, 5), 3) == 11
    assert extra_profiles(images, (3, 2, 4, 5), 10) == 9


def test_refinement_markers_and_competing_projections(monkeypatch):
    orbit, size = sums.GROUPS[0], sums.GROUP_SIZES[0]
    props = ("a", "b", orbit, size, HFPP, CONNECTED, EMPTY, HYPER, "subsingleton")
    th = TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), {})
    content = SimpleNamespace(properties={p: SimpleNamespace(lean_invariant="inv") for p in props})
    engine = SimpleNamespace(content=content, theory=th)
    monkeypatch.setattr(sums, "sum_laws", lambda *args: {"a": True, "b": True})
    monkeypatch.setattr("topology_by_example.connected_images.connected_images", lambda *args: [
        Image("open", ("a", "b"), {HFPP: True, HYPER: False}),
        Image("closed", ("a", "b"), {HFPP: True, HYPER: True}),
    ])
    base = {EMPTY: False, "a": True, "b": True, orbit: True, size: True, "subsingleton": False,
            CONNECTED: True, HFPP: True}
    rows = [base, base | {size: False}, base | {"a": False, HFPP: False},
            base | {"b": False, HFPP: False}]
    total, info = sums.count_projections(engine, props, rows, extra_keep_sets=[["b"]])
    # One signature before refinement, one at the orbit layer and two
    # at the size layer. The distinct images contribute 2 * 4 - 4.
    assert info["marker_cap"] == 4
    assert info["connected_gain"] == 4
    assert total == 4 + 4 + sum(info["group_refinements"]) + 4
