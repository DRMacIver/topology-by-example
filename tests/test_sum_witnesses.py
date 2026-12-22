"""Construction closure and separation of conditional finite-sum pools."""

from types import SimpleNamespace

from topology_by_example import finite_sums as sums
from topology_by_example import sum_witnesses as inputs
from topology_by_example.profile_dag import OperatorEngine, TheoryCNF


def theory(props, guards=None):
    return TheoryCNF(props, {p: i for i, p in enumerate(props, 1)}, (), guards or {})


def test_cofinite_layer_reuses_the_compact_point_extension():
    th = theory((sums.EMPTY, "compact", "baire"))

    def transfer(op, *clauses):
        return SimpleNamespace(kind="transfer", operator=op, status="lean", axioms=(),
                               conditions=(), rule=None, clauses=clauses)

    point, layer = "cofinite-point", "cofinite-layer"
    nonempty = (("result", sums.EMPTY, False),)
    content = SimpleNamespace(
        operators={op: SimpleNamespace(arity=1, lean="formal", stub=False)
                   for op in (point, layer)},
        theorems={
            "point": transfer(point, nonempty, (("result", "compact", True),)),
            "layer": transfer(layer, nonempty, (("result", "baire", True),),
                              (("arg1", "compact", False), ("result", "compact", True))),
        },
    )
    with OperatorEngine(content, th) as engine:
        batches = inputs.extension_product_batches(engine, [{sums.EMPTY: False}], [])
        signs = {(r.get("compact"), r.get("baire")) for batch, _ in batches for r in batch}
    assert signs == {(True, None), (None, True), (True, True)}


def test_nonempty_prefixes_recover_unconditional_operator_facts():
    first, second = inputs.EXTENSIONS
    th = theory((sums.EMPTY, "a", "b"))

    def transfer(name, clauses):
        return SimpleNamespace(kind="transfer", operator=name, status="lean",
                               axioms=(), conditions=(), rule=None, clauses=clauses)

    # A result unit is already set at decision level zero. The second
    # extension uses that unit and a second consequence of nonemptiness.
    content = SimpleNamespace(
        operators={k: SimpleNamespace(arity=1, lean="formal", stub=False)
                   for k in (first, second)},
        theorems={
            "one": transfer(first, [(("result", sums.EMPTY, False),),
                                    (("arg1", sums.EMPTY, True), ("result", "a", True))]),
            "two": transfer(second, [(("arg1", "a", False), ("result", sums.EMPTY, False)),
                                     (("arg1", "a", False), ("result", "b", True))]),
        },
    )

    def rows(seed):
        with OperatorEngine(content, th) as engine:
            return [row for batch, _ in inputs.construction_batches(
                engine, [seed], [], named=[seed]) for row in batch]

    base = {sums.EMPTY: False}
    assert base | {"a": True} in rows(base)
    assert base | {"b": True} in rows(base)
    assert not rows({}) and not rows({sums.EMPTY: True})
    content.operators[first].stub = True
    assert not rows(base)
    content.operators[first].stub = False
    content.theorems["one"].axioms = ("ch",)
    assert not rows(base)


def test_conditional_counts_require_joint_guards_and_disjoint_profiles(monkeypatch):
    count, size = inputs.COUNTABLE, inputs.SMALL
    props = (count, size, "feature", "colour", sums.EMPTY)
    # The two contexts force opposite colours on uncountable spaces of
    # size at most c. Colour is observable, but has no sum rule.
    guards = {("ch",): ((1, -2, 4),), ("~ch",): ((1, -2, -4),),
              ("diamond", "missing"): ((-3,),)}
    th = theory(props, guards)
    c = SimpleNamespace(operators={}, theorems={}, slices={})
    base = {sums.EMPTY: False, size: True, count: True, "feature": True}
    large = base | {count: False}
    rows = [("base", True, base), ("large", True, large),
            ("guarded", False, large | {"feature": False}),
            ("unavailable", False, base | {"feature": False})]
    requirements = {"guarded": {"diamond"}, "unavailable": {"diamond", "missing"}}
    certified = {inputs.CH_CONTEXT, ("~ch",)}
    monkeypatch.setattr(inputs, "consistency_covered", lambda c, ctx: ctx in certified)
    monkeypatch.setattr(inputs, "axiom_closure", lambda c, ctx: set(ctx))
    monkeypatch.setattr(inputs, "space_requirements", lambda c, sid: requirements[sid])

    def derive(c, sid, ctx):
        assert sid != "unavailable" and ctx == inputs.CH_CONTEXT
        return SimpleNamespace(derivations={}, contradictions=[])

    monkeypatch.setattr(inputs, "space_row", derive)
    monkeypatch.setattr(sums, "sum_laws", lambda e, target: dict.fromkeys(props[:3], True))
    with OperatorEngine(c, th) as engine:
        def evaluate(target=props):
            return sums.count_projections(engine, target, [r for _, z, r in rows if z],
                                          named=rows, conditional=True)

        # Projecting out colour hides the only distinction between contexts.
        assert evaluate(props[:3])[1]["conditional_count"] == 3
        assert evaluate(props[:4])[1]["conditional_count"] == 4
        # Two ZFC outputs. CH has one additional output. The second
        # context contributes just the uncountable ZFC output.
        n, info = evaluate()
        assert n == 2 and info["conditional_count"] == 4
        certified.remove(("~ch",))
        assert evaluate()[1]["conditional_count"] == 3
        certified.add(("~ch",))
        guards.pop(("~ch",))
        assert evaluate()[1]["conditional_count"] == 3
        certified.remove(inputs.CH_CONTEXT)
        assert evaluate()[1]["conditional_count"] == 2


def test_restricted_marker_keeps_both_obligations():
    keep = (inputs.COUNTABLE, inputs.SMALL, "x")
    # Require a marker as well as an uncountable supplier. Unknown size
    # excludes a supplier even when its other signs would suffice.
    matrix = {"0001", "1000", "1?10", "1110"}
    case = inputs.require_uncountable(matrix, keep, True)
    assert case == ({"0010", "0001"}, 2)
    assert sums.count_matrices([case], native=False) == [1]


def test_products_before_and_after_extensions_use_only_unconditional_factors():
    th = theory((sums.EMPTY, "colour", "extended", "before", "after"))
    opened = inputs.EXTENSIONS[0]

    def transfer(op, *clauses):
        return SimpleNamespace(kind="transfer", operator=op, status="lean", axioms=(),
                               conditions=(), rule=None, clauses=clauses)

    nonempty = (("result", sums.EMPTY, False),)
    content = SimpleNamespace(
        operators={op: SimpleNamespace(arity=arity, lean="formal", stub=False)
                   for op, arity in [(opened, 1), ("product", 2)]},
        theorems={
            "open": transfer(opened, nonempty, (("result", "extended", True),),
                             (("arg1", "colour", False), ("result", "before", True))),
            "product": transfer("product", nonempty,
                                (("arg2", "colour", False), ("result", "colour", True)),
                                (("arg1", "extended", False), ("arg2", "colour", False),
                                 ("result", "after", True))),
        },
    )
    base = {sums.EMPTY: False}
    factor = base | {"colour": True}

    def signs(partner=factor, zfc=True, seed=base):
        named = [("indiscrete-pair", zfc, partner), ("rationals", True, base)]
        with OperatorEngine(content, th) as engine:
            return [p for batch, _ in inputs.extension_product_batches(engine, [seed], named)
                    for row in batch for p in ("before", "after") if row.get(p)]

    assert signs() == ["before", "after"]
    assert not signs(zfc=False)
    assert not signs({"colour": True})
    assert not signs(seed={})
    content.operators["product"].stub = True
    assert not signs()
    content.operators["product"].stub = False
    content.theorems["open"].axioms = ("ch",)
    assert not signs()


def test_iterated_poles_require_nonempty_intermediate():
    poles = "two-pole-extension"
    th = theory((sums.EMPTY, "a", "b"))
    step = SimpleNamespace(kind="transfer", operator=poles, status="lean", axioms=(),
                           conditions=(), rule=None,
                           clauses=[(("result", "a", True),),
                                    (("arg1", "a", False), ("result", "b", True))])
    content = SimpleNamespace(operators={poles: SimpleNamespace(arity=1, lean="formal", stub=False)},
                              theorems={"step": step})

    def rows():
        with OperatorEngine(content, th) as engine:
            return [row for batch, _ in inputs.extension_product_batches(engine, [{sums.EMPTY: False}], ())
                    for row in batch]

    assert not rows()
    step.clauses.append((("result", sums.EMPTY, False),))
    assert [row.get("b") for row in rows()] == [None, True]
