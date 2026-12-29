"""Tests for the Rust-backed Topological Space Query Engine."""
from __future__ import annotations

import json
import subprocess
import pytest

from forked import exit_child
from topology_by_example.query import QueryEngine, verify_lean_proof
from topology_by_example.query_kb import KB_VERSION, compile_kb_json


def test_lean_verification_rejects_an_incomplete_proof(monkeypatch):
    warning = "<stdin>:7:0: warning: declaration uses 'sorry'"
    reply = subprocess.CompletedProcess([], 0, stdout=warning, stderr="")
    monkeypatch.setattr(subprocess, "run", lambda *a, **kw: reply)
    assert verify_lean_proof("") == (False, warning)


def _prop(pid: str, pred: str, neg: str, lean: str) -> dict:
    return {
        "id": pid,
        "name": pid,
        "aliases": [],
        "role": "main",
        "lean": lean,
        "lean_invariant": f"{pid}_invariant",
        "forms": {
            "predicate": pred,
            "negation": neg,
            "plural": pred,
            "plural_negation": neg,
            "adjective": pid,
            "noun": None,
        },
    }


def _synthetic_kb() -> dict:
    return {
        "version": KB_VERSION,
        "fingerprint": "synthetic",
        "properties": [
            _prop("compact", "is compact", "is not compact", "CompactSpace X"),
            _prop("t2", "is Hausdorff", "is not Hausdorff", "T2Space X"),
            _prop("normal", "is normal", "is not normal", "NormalSpace X"),
            _prop("metrizable", "is metrizable", "is not metrizable", "TopologicalSpace.MetrizableSpace X"),
            _prop("connected", "is connected", "is not connected", "ConnectedSpace X"),
            _prop("biconnected", "is biconnected", "is not biconnected", "BiconnectedSpace X"),
            _prop("countable", "is countable", "is not countable", "Countable X"),
            _prop("second-countable", "is second countable", "is not second countable", "SecondCountableTopology X"),
            _prop("linearly-orderable", "is linearly orderable", "is not linearly orderable", "LinearlyOrderable X"),
            _prop("suborderable", "is suborderable", "is not suborderable", "Suborderable X"),
            _prop("efimov", "is Efimov", "is not Efimov", "EfimovSpace X"),
            _prop("mysterious", "is mysterious", "is not mysterious", "MysteriousSpace X"),
        ],
        "conditions": [
            {
                "id": "nonempty",
                "lean": "Nonempty X",
                "forms": {"predicate": "is nonempty", "negation": "is empty", "plural": "are nonempty", "plural_negation": "are empty"},
                "implied_by": [],
                "implied_by_proof": None,
            }
        ],
        "axioms": [
            {
                "id": "ch",
                "name": "Continuum Hypothesis",
                "abbreviation": "CH",
                "negation": "~CH",
                "lean": "Cardinal.continuum = Cardinal.aleph 1",
                "consistent_pos": True,
                "consistent_neg": True,
            }
        ],
        "axiom_implications": [],
        "consistency_regimes": [],
        "operators": [
            {
                "id": "sum",
                "name": "Disjoint sum",
                "arity": 2,
                "lean": "{arg1} ⊕ {arg2}",
                "notation": None,
                "phrase": "the disjoint sum of {arg1} and {arg2}",
                "stub": False,
            },
            {
                "id": "product",
                "name": "Binary product",
                "arity": 2,
                "lean": "{arg1} × {arg2}",
                "notation": None,
                "phrase": "the product of {arg1} and {arg2}",
                "stub": False,
            },
        ],
        "families": [
            {
                "id": "discrete-spaces",
                "name": "Discrete spaces",
                "aliases": ["discrete"],
                "parameters": "a set X",
                "conditions": [],
                "values": [
                    {
                        "id": "metrizable",
                        "property": "metrizable",
                        "condition": None,
                        "value": True,
                        "when": [],
                        "lean": "discrete_metrizable",
                        "lean_proof": None,
                    }
                ],
                "lean_binders": None,
                "lean_space": None,
                "lean_module": None,
                "subject": "a discrete space",
                "parametric_kind": "discrete",
            }
        ],
        "spaces": [
            {
                "id": "unit-interval",
                "name": "Unit interval",
                "aliases": ["I"],
                "subject": "the unit interval",
                "family": None,
                "family_hypothesis": [],
                "construction": None,
                "requires": [],
                "lean_type": "Set.Icc (0 : ℝ) 1",
                "lean_module": "TopologyByExample.Spaces.UnitInterval",
                "conditions": [],
                "facts": [
                    {"property": "compact", "value": True, "lean": "inferInstance", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "t2", "value": True, "lean": "inferInstance", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "connected", "value": True, "lean": "inferInstance", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "metrizable", "value": True, "lean": "inferInstance", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "countable", "value": False, "lean": "not_countable_Icc", "lean_proof": None, "direct": True, "from_family": None},
                ],
                "pos_props": [0, 1, 3, 4],
                "neg_props": [6],
                "independent_cases": [],
                "cardinals": [{"left": "size", "op": "=", "right": "c", "lean": "mk_Icc"}],
            },
            {
                "id": "omega-one",
                "name": "First uncountable ordinal",
                "aliases": ["omega_1"],
                "subject": "the first uncountable ordinal",
                "family": None,
                "family_hypothesis": [],
                "construction": None,
                "requires": [],
                "lean_type": "Set.Iio Ordinal.omega1",
                "lean_module": "TopologyByExample.Spaces.OmegaOne",
                "conditions": [],
                "facts": [
                    {"property": "compact", "value": False, "lean": "not_compact_omega1", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "t2", "value": True, "lean": "inferInstance", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "metrizable", "value": False, "lean": "not_metrizable_omega1", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "countable", "value": False, "lean": "not_countable_omega1", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "linearly-orderable", "value": True, "lean": "inferInstance", "lean_proof": None, "direct": True, "from_family": None},
                ],
                "pos_props": [1, 8],
                "neg_props": [0, 3, 6],
                "independent_cases": [],
                "cardinals": [{"left": "size", "op": "=", "right": "aleph1", "lean": "mk_omega1"}],
            },
            {
                "id": "ch-efimov",
                "name": "Fedorchuk-like CH Efimov space",
                "aliases": [],
                "subject": "the CH Efimov space",
                "family": None,
                "family_hypothesis": [],
                "construction": None,
                "requires": ["ch"],
                "lean_type": "CHEfimov",
                "lean_module": None,
                "conditions": [],
                "facts": [
                    {"property": "compact", "value": True, "lean": "ch_efimov_compact", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "t2", "value": True, "lean": "ch_efimov_t2", "lean_proof": None, "direct": True, "from_family": None},
                    {"property": "efimov", "value": True, "lean": "ch_efimov_efimov", "lean_proof": None, "direct": True, "from_family": None},
                ],
                "pos_props": [0, 1, 10],
                "neg_props": [],
                "independent_cases": [],
                "cardinals": [],
            },
        ],
        "implications": [
            {
                "id": "compact-t2-implies-normal",
                "name": "Compact Hausdorff spaces are normal",
                "axioms": [],
                "conditions": [],
                "hypotheses": [["compact", True], ["t2", True]],
                "conclusion": ["normal", True],
                "lean": "normalSpace_of_compactSpace_t2Space",
                "lean_proof": None,
                "is_induced": False,
            },
            {
                "id": "lots-implies-suborderable",
                "name": "Linearly orderable spaces are suborderable",
                "axioms": [],
                "conditions": [],
                "hypotheses": [["linearly-orderable", True]],
                "conclusion": ["suborderable", True],
                "lean": "suborderable_of_linearlyOrderable",
                "lean_proof": None,
                "is_induced": False,
            },
            {
                "id": "no-uncountable-suborderable-biconnected",
                "name": "No uncountable suborderable space is biconnected",
                "axioms": [],
                "conditions": [],
                "hypotheses": [["countable", False], ["suborderable", True], ["biconnected", True]],
                "conclusion": None,
                "lean": "not_biconnected_of_uncountable_suborderable",
                "lean_proof": None,
                "is_induced": False,
            },
        ],
        "transfers": [],
        "characterisations": [],
        "cardinal_bridges": [
            {
                "property": "countable",
                "left": "size",
                "op": "<=",
                "right": "aleph0",
                "lean": "Cardinal.mk_le_aleph0_iff",
                "domain": None,
            }
        ],
        "cardinal_rules": [],
        "relational_transfers": [
            {
                "id": "hereditary-metrizable",
                "relation": "embeds",
                "embed_quals": {"closed": False, "open": False, "dense": False},
                "map_quals": {"open": False, "closed": False, "quotient": False, "perfect": False},
                "premise_prop": "metrizable",
                "conclusion_prop": "metrizable",
                "guards": [],
                "lean_term": "hf.metrizableSpace",
                "lean_module": "Mathlib.Topology.Metrizable.Basic",
            },
            {
                "id": "hereditary-suborderable",
                "relation": "embeds",
                "embed_quals": {"closed": False, "open": False, "dense": False},
                "map_quals": {"open": False, "closed": False, "quotient": False, "perfect": False},
                "premise_prop": "suborderable",
                "conclusion_prop": "suborderable",
                "guards": [],
                "lean_term": "suborderable_of_isEmbedding hf",
                "lean_module": "TopologyByExample.Theorems.Order",
            },
        ],
        "operator_relations": [
            {
                "id": "sum-inl-clopen-embedding",
                "operator": "sum",
                "relation": "embeds",
                "arg_index": 0,
                "embed_quals": {"closed": True, "open": True, "dense": False},
                "map_quals": {},
                "lean_embed_expr": "Topology.IsOpenEmbedding.isEmbedding isOpenEmbedding_inl",
                "lean_closed_proof": "⟨Sum.inl, Topology.IsClosedEmbedding.inl⟩",
                "lean_open_proof": "⟨Sum.inl, Topology.IsOpenEmbedding.inl⟩",
                "lean_clopen_proof": "⟨Sum.inl, Topology.IsClosedEmbedding.inl, Topology.IsOpenEmbedding.inl⟩",
                "lean_bare_proof": "⟨Sum.inl, Topology.IsOpenEmbedding.inl.isEmbedding⟩",
                "lean_module": "",
                "desc": "clopen summand embedding (left)",
            },
            {
                "id": "sum-inr-clopen-embedding",
                "operator": "sum",
                "relation": "embeds",
                "arg_index": 1,
                "embed_quals": {"closed": True, "open": True, "dense": False},
                "map_quals": {},
                "lean_embed_expr": "Topology.IsOpenEmbedding.isEmbedding isOpenEmbedding_inr",
                "lean_closed_proof": "⟨Sum.inr, Topology.IsClosedEmbedding.inr⟩",
                "lean_open_proof": "⟨Sum.inr, Topology.IsOpenEmbedding.inr⟩",
                "lean_clopen_proof": "⟨Sum.inr, Topology.IsClosedEmbedding.inr, Topology.IsOpenEmbedding.inr⟩",
                "lean_bare_proof": "⟨Sum.inr, Topology.IsOpenEmbedding.inr.isEmbedding⟩",
                "lean_module": "",
                "desc": "clopen summand embedding (right)",
            },
        ],
        "concrete_relations": [],
        "open_problems": [
            {
                "id": "TBE-OP-0001",
                "title": "Existence of an Efimov space in ZFC",
                "kind": "existence",
                "facts": [["compact", True], ["t2", True], ["efimov", True]],
                "carrier": None,
                "counterexample": False,
                "necessary_only": False,
                "resolved": None,
                "domain": "set-theoretic-topology",
                "tier": "S",
            },
            {
                "id": "TBE-OP-9999",
                "title": "Consequence of Efimov space",
                "kind": "opaque",
                "facts": [],
                "carrier": None,
                "counterexample": False,
                "necessary_only": False,
                "resolved": None,
                "domain": "set-theoretic-topology",
                "tier": "B",
            },
        ],
        "problem_links": [
            {"from": "TBE-OP-0001", "to": "TBE-OP-9999", "proof": "Links.implies0001_9999"}
        ],
    }


@pytest.fixture(scope="module")
def synth_engine() -> QueryEngine:
    return QueryEngine(json.dumps(_synthetic_kb()))


@pytest.mark.parametrize("width", [128, 129, 193])
def test_wide_profiles_and_exclusions(width: int) -> None:
    kb = _synthetic_kb()
    start = len(kb["properties"])
    props = [f"flag-{i}" for i in range(width)]
    kb["properties"].extend(_prop(p, p, f"no {p}", "True") for p in props)
    low, middle, high = 0, 64, width - 1
    full = (1 << width) - 1
    # Two named spaces differ only in the last bit. No other space has
    # complete information on these properties.
    for i, space in enumerate(kb["spaces"][:2]):
        space["pos_props"].extend(range(start, start + width - i))
        if i:
            space["neg_props"].append(start + high)
    kb["open_problems"][0]["facts"] = [[props[high], False], [props[middle], False]]
    engine = QueryEngine(json.dumps(kb))
    # Leave a three-dimensional cube, then exclude one edge by the open
    # problem and one by an explicit signed mask in mixed decimal and hex.
    exclusions = [(0, 1 << i) for i in range(width) if i not in (low, middle, high)]
    exclusions += [(str(1 << high), "0X1"), (1 << (width + 80), 0)]
    result = engine.enumerate_profiles(
        props, max_depth=0, exclude_masks=exclusions, exclude_open_problems=True,
    )
    assert not result["unwitnessed_truncated"]
    assert {w["mask_hex"] for w in result["verified_witnessed"]} == {
        hex(full), hex(full ^ (1 << high)),
    }
    assert result["unwitnessed_count"] == 2
    assert set(result["unwitnessed_masks_hex"]) == {
        hex(full ^ (1 << middle)), hex(full ^ (1 << high) ^ 1),
    }
    with pytest.raises(ValueError, match="invalid hex mask"):
        engine.enumerate_profiles(props, max_depth=0, exclude_masks=[("0xg", 0)])


def test_parse_rejects_bare_property(synth_engine: QueryEngine) -> None:
    with pytest.raises(ValueError, match="requires an explicit space argument"):
        synth_engine.parse("connected & compact")


def test_parse_explicit_quantifiers_and_relations(synth_engine: QueryEngine) -> None:
    canon = synth_engine.parse("exists(x, y, ~connected(x) & compact(y) & embeds(closed, x, y))")
    assert "exists(x, y," in canon
    assert "embeds closed in" in canon

    canon2 = synth_engine.parse("exists(x, contains(dense, x, I) & embeds(closed, x, omega_1))")
    assert "unit-interval embeds dense in x" in canon2
    assert "x embeds closed in omega-one" in canon2


def test_signed_image_queries_with_legacy_kb(synth_engine: QueryEngine) -> None:
    call = "exists(x, y, embeds(closed nowhere-dense ~open proper compact-closure, y, x))"
    reverse = "exists(x, y, contains(~open proper compact_closure nowhere_dense closed, x, y))"
    assert synth_engine.parse(call) == synth_engine.parse(reverse)
    assert synth_engine.parse(call) == synth_engine.parse(synth_engine.parse(call))

    result = synth_engine.run("forall(x, y, embeds(~locally-closed, y, x) -> contains(~open ~closed proper, x, y))")
    assert result["status"] == "yes"
    statement = result["proof"]["lean"]
    assert "¬ IsLocallyClosed (Set.range f)" in statement
    assert "¬ Function.Surjective f" in statement
    assert "¬ IsOpen (Set.range f)" in statement
    assert "¬ IsClosed (Set.range f)" in statement

    impossible = synth_engine.run("exists(x, y, embeds(clopen dense proper, x, y))")
    assert impossible["status"] == "no"


def test_signed_image_statements(synth_engine: QueryEngine) -> None:
    # Check the proposition on both sides of the implication, independently
    # of any helper lemmas used to prove it.
    for qualifier, positive, negative in (
        ("open", "Topology.IsOpenEmbedding f", "¬ IsOpen (Set.range f)"),
        ("closed", "Topology.IsClosedEmbedding f", "¬ IsClosed (Set.range f)"),
        ("dense", "DenseRange f", "¬ DenseRange f"),
        ("locally-closed", "IsLocallyClosed (Set.range f)", "¬ IsLocallyClosed (Set.range f)"),
        ("nowhere-dense", "IsNowhereDense (Set.range f)", "¬ IsNowhereDense (Set.range f)"),
        ("compact-closure", "IsCompact (closure (Set.range f))", "¬ IsCompact (closure (Set.range f))"),
        ("proper", "¬ Function.Surjective f", "Function.Surjective f"),
    ):
        for word, predicate in ((qualifier, positive), ("~" + qualifier, negative)):
            query = f"forall(x, y, embeds({word}, x, y) -> contains({word}, y, x))"
            result = synth_engine.run(query)
            assert result["status"] == "yes"
            statement = result["proof"]["lean"].partition(":= by")[0]
            if word not in {"open", "closed"}:
                predicate = "Topology.IsEmbedding f ∧ " + predicate
            assert statement.count(predicate) == 2, query


def test_existential_witness_and_proofs(synth_engine: QueryEngine) -> None:
    res = synth_engine.run("exists(x, connected(x) & compact(x))")
    assert res["status"] == "yes"
    assert res["proof"]["witness_assignments"] == [["x", "unit-interval"]]
    assert "theorem query_result" in res["proof"]["lean"]
    assert "unit interval" in res["proof"]["english"]


def test_universal_theorem_and_refutation(synth_engine: QueryEngine) -> None:
    yes = synth_engine.run("forall(x, compact(x) & t2(x) -> normal(x))")
    assert yes["status"] == "yes"
    assert "compact-t2-implies-normal" in yes["proof"]["cited_theorems"]

    no = synth_engine.run("exists(x, compact(x) & t2(x) & ~normal(x))")
    assert no["status"] == "no"
    assert "compact-t2-implies-normal" in no["proof"]["cited_theorems"]


def test_multi_space_relational_refutation(synth_engine: QueryEngine) -> None:
    res = synth_engine.run(
        "exists(x, y, ~countable(x) & second-countable(x) & biconnected(x) "
        "& ~metrizable(y) & linearly-orderable(y) & embeds(x, y))"
    )
    assert res["status"] == "no"
    assert "lots-implies-suborderable" in res["proof"]["cited_theorems"]
    assert "no-uncountable-suborderable-biconnected" in res["proof"]["cited_theorems"]
    assert "hereditary-suborderable" in res["proof"]["english"]


def test_arbitrary_quantifier_alternation(synth_engine: QueryEngine) -> None:
    # ∃∀
    r1 = synth_engine.run("exists(x, ~countable(x) & forall(y, metrizable(y) -> ~embeds(x, y)))")
    assert r1["status"] == "yes"
    assert r1["proof"]["witness_assignments"] == [["x", "omega-one"]]

    # ∀∃ with parametric witness
    r2 = synth_engine.run("forall(x, exists(y, embeds(closed, x, y) & |y| > |x|))")
    assert r2["status"] == "yes"
    assert any("discrete-spaces" in v for _, v in r2["proof"]["witness_assignments"])


def test_independent_and_axiom_filtering(synth_engine: QueryEngine) -> None:
    ind = synth_engine.run("|omega_1| < |I|", sweep_axioms=True)
    assert ind["status"] == "independent"
    assert ind["yes_branch"]["axioms"] == ["~ch"]
    assert ind["no_branch"]["axioms"] == ["ch"]

    under_ch = synth_engine.run("assuming ch: |omega_1| < |I|", sweep_axioms=True)
    assert under_ch["status"] == "no"
    assert under_ch["axioms"] == ["ch"]

    under_not_ch = synth_engine.run("assuming ~ch: |omega_1| < |I|", sweep_axioms=True)
    assert under_not_ch["status"] == "yes"
    assert under_not_ch["axioms"] == ["~ch"]


def test_unknown_with_conditional_and_open_problem_impact(synth_engine: QueryEngine) -> None:
    res = synth_engine.run("exists(x, compact(x) & t2(x) & efimov(x))", sweep_axioms=True)
    assert res["status"] == "unknown"
    # Conditional CH witness found automatically!
    assert any(c["answer"] == "yes" and c["axioms"] == ["ch"] for c in res["conditional"])
    # Open problem impact reports both direct TBE-OP-0001 and linked TBE-OP-9999!
    if_yes_ids = {item["id"]: item["resolution"] for item in res["impact"]["if_yes"]}
    if_no_ids = {item["id"]: item["resolution"] for item in res["impact"]["if_no"]}
    assert if_yes_ids.get("TBE-OP-0001") == "proved"
    assert if_yes_ids.get("TBE-OP-9999") == "proved"
    assert if_no_ids.get("TBE-OP-0001") == "disproved"
    assert res["impact"]["incomplete"] is False

    # Under `assuming ~ch`, the CH conditional witness MUST NOT be returned!
    under_not_ch = synth_engine.run("assuming ~ch: exists(x, compact(x) & t2(x) & efimov(x))", sweep_axioms=True)
    assert under_not_ch["status"] == "unknown"
    assert not any("ch" in c["axioms"] for c in under_not_ch["conditional"])


def test_cli_output_says_when_the_impact_is_incomplete(synth_engine: QueryEngine) -> None:
    from topology_by_example.query import _format_human

    res = synth_engine.run("exists(x, compact(x) & t2(x) & efimov(x))", timeout_ms=0)
    assert res["impact"]["incomplete"] is False
    assert "time limit" not in _format_human(res)

    cut = {**res, "impact": {"if_yes": res["impact"]["if_yes"], "if_no": [], "incomplete": True}}
    assert "The time limit was reached before every open problem was checked" in _format_human(cut)
    # The warning matters most when nothing at all was listed.
    empty = {**res, "impact": {"if_yes": [], "if_no": [], "incomplete": True}}
    assert "The time limit was reached before every open problem was checked" in _format_human(empty)


def test_cli_output_says_when_the_sweep_or_the_examples_are_incomplete(synth_engine: QueryEngine) -> None:
    from topology_by_example.query import _format_human

    sweep = "The time limit was reached before every consistent set of axioms was tried"
    examples = "The time limit was reached before every example was checked"
    statuses = {
        "exists(x, compact(x) & connected(x))": "yes",
        "forall(x, compact(x) -> metrizable(x) | ~metrizable(x))": "yes",
        "forall(x, compact(x))": "no",
        "|omega_1| < |I|": "independent",
        "exists(x, compact(x) & t2(x) & efimov(x))": "unknown",
    }
    for query, status in statuses.items():
        res = synth_engine.run(query, timeout_ms=0, max_witnesses=20, include_partial=True)
        assert res["status"] == status
        assert res["matches_incomplete"] is False
        assert "time limit" not in _format_human(res)
        cut = _format_human({**res, "matches_incomplete": True})
        assert examples in cut and sweep not in cut
        # Only an unknown answer can have lost a conditional one.
        if status == "unknown":
            assert res["conditional_incomplete"] is False
            cut = _format_human({**res, "conditional": [], "conditional_incomplete": True})
            assert sweep in cut and examples not in cut
        else:
            assert "conditional_incomplete" not in res


@pytest.mark.integration
@pytest.mark.parametrize(("query", "limits"), [
    ("|omega_1| < |I|", range(1, 40, 2)),
    ("exists(x, aleph_1 < |x|)", range(2, 160, 8)),
    ("exists(x, compact(x) & t2(x) & aleph_1 < |x| & |x| < c)", range(5, 400, 20)),
    ("exists(x, y, ~connected(x) & compact(y) & embeds(x, y))", range(2, 160, 8)),
])
def test_short_time_limits_never_cut_the_answer_silently(
    real_kb_engine: QueryEngine, query: str, limits: range,
) -> None:
    lists = ("matches", "conditional_matches", "partial_matches", "yes_matches", "no_matches")

    def run(timeout_ms: int) -> dict:
        return real_kb_engine.run(query, timeout_ms=timeout_ms, max_witnesses=200, include_partial=True)

    full = run(0)
    assert not full["matches_incomplete"] and not full.get("conditional_incomplete")
    # As above: check what holds whichever limits cut the answer. The Rust unit tests stop the
    # work at every check in turn, without a clock.
    for timeout_ms in limits:
        try:
            res = run(timeout_ms)
        except TimeoutError:
            continue
        if not res.get("conditional_incomplete"):
            assert res["status"] == full["status"]
            assert res.get("conditional") == full.get("conditional")
        if res["status"] == full["status"] and not res["matches_incomplete"]:
            assert [res.get(k) for k in lists] == [full.get(k) for k in lists]


@pytest.mark.integration
def test_short_time_limits_never_cut_the_witnessed_profiles_silently(real_kb_engine: QueryEngine) -> None:
    props = ["compact", "t2", "normal", "connected", "metrizable", "separable", "first-countable", "lindelof"]

    def run(timeout_ms: int) -> dict:
        return real_kb_engine.enumerate_profiles(
            props, operators=["uniform-cone", "alexandroff-duplicate"], max_depth=2, enumerate_unwitnessed=False,
            timeout_ms=timeout_ms)

    full = run(0)
    assert not full["witnessed_truncated"]
    truncated = 0
    for timeout_ms in (1, 2, 5, 10, 20, 50, 100):
        res = run(timeout_ms)
        truncated += res["witnessed_truncated"]
        if not res["witnessed_truncated"]:
            assert res["verified_witnessed"] == full["verified_witnessed"]
    assert truncated


@pytest.mark.integration
def test_short_time_limits_never_cut_the_impact_silently(real_kb_engine: QueryEngine) -> None:
    query = (
        "exists(x, ~finite(x) & compact(x) & t2(x) & not has-nontrivial-convergent-sequence(x)"
        " & not contains-beta-nat(x))"
    )
    full = real_kb_engine.run(query, timeout_ms=0)
    assert full["status"] == "unknown"
    assert full["impact"]["incomplete"] is False
    assert full["impact"]["if_yes"] and full["impact"]["if_no"]
    # Which limits time out, cut the lists or suffice depends on the machine, so check what holds
    # for all of them. The Rust unit test covers an expired deadline deterministically.
    for timeout_ms in range(5, 65, 3):
        try:
            res = real_kb_engine.run(query, timeout_ms=timeout_ms)
        except TimeoutError:
            continue
        assert res["status"] == "unknown"
        if not res["impact"]["incomplete"]:
            assert res["impact"] == full["impact"]
        for side in ("if_yes", "if_no"):
            assert {p["id"] for p in res["impact"][side]} <= {p["id"] for p in full["impact"][side]}


def test_describe_and_search(synth_engine: QueryEngine) -> None:
    prop_info = synth_engine.describe("compact")
    assert prop_info["kind"] == "property"
    assert prop_info["id"] == "compact"
    assert prop_info["count_yes"] >= 1

    space_info = synth_engine.describe("I")
    assert space_info["kind"] == "space"
    assert space_info["id"] == "unit-interval"
    assert "compact" in space_info["true_properties"]

    hits = synth_engine.search("comp")
    assert any(h["kind"] == "property" and h["id"] == "compact" for h in hits)


@pytest.fixture(scope="module")
def _bg_kb_reference_check(request, real_content):
    """Overlap ``test_query_data_kernels_match_reference`` (reference + native ``compile_kb_json``
    in forked children) with ``real_kb_engine`` and the KB query tests during serial module runs."""
    import hashlib
    import os
    import signal
    import traceback
    from topology_by_example import content_lean, query_kb

    if (
        not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or (os.process_cpu_count() or 1) < 2
        or len(request.session.items) < 8
    ):
        yield None
        return
    # Warm shared solution YAML cache and ZFC space rows once before forking so parent and children
    # share them copy-on-write. Fork `ref_proc` BEFORE warming `native_index()` (which `ref_proc`
    # ignores under `TBX_KB_REFERENCE=1`) so the slowest child starts ~80ms earlier.
    import gc
    from concurrent.futures import ThreadPoolExecutor
    from topology_by_example.content import prefetch_space_rows
    from topology_by_example.open_problems import DEFAULT_CATALOGUE_PATH, DEFAULT_SOLUTIONS_PATH, load_solutions

    # Overlap GIL-releasing Rust `load_solutions_dir` with `prefetch_space_rows` and shut down
    # the 1-thread executor cleanly BEFORE `os.fork()`.
    if DEFAULT_SOLUTIONS_PATH.is_dir():
        with ThreadPoolExecutor(max_workers=1) as _warm_pool:
            _sol_fut = _warm_pool.submit(load_solutions, DEFAULT_SOLUTIONS_PATH)
            prefetch_space_rows(real_content, real_content.spaces)
            _sol_fut.result()
    else:
        prefetch_space_rows(real_content, real_content.spaces)

    def _spawn(is_ref: bool) -> tuple[int, int]:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            gc.disable()
            os.close(r_fd)
            try:
                if is_ref:
                    os.environ["TBX_KB_REFERENCE"] = "1"
                    content_lean._DECL_INDEX_CACHE = {}
                    content_lean._DECL_SIGS_CACHE = {}
                    query_kb._READ = {}
                    query_kb._SIG_SCANS = {}
                with content_lean.one_module_listing():
                    out = compile_kb_json(real_content, lean_only=False, use_cache=False)
                b = out.encode("utf-8")
                digest = hashlib.sha256(b).hexdigest()
                n_spaces = len(json.loads(out)["spaces"]) if not is_ref else 0
                payload, status = f"OK:{digest}:{len(b)}:{n_spaces}", 0
            except BaseException:
                payload, status = f"ERR:{traceback.format_exc()}", 1
            exit_child(w_fd, payload.encode("utf-8", errors="replace"), status)
        os.close(w_fd)
        return pid, r_fd

    running: list[tuple[int, int]] = []  # (the children not waited for yet)

    def _collect() -> tuple[str, str]:
        msgs: list[str] = []
        while running:
            pid, r_fd = running[0]
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            del running[0]
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            msg = b"".join(parts).decode("utf-8", errors="replace")
            assert status == 0 and msg.startswith("OK:"), msg
            msgs.append(msg)
        return msgs[0], msgs[1]

    try:
        running.append(_spawn(True))
        content_lean.native_index()
        if DEFAULT_CATALOGUE_PATH.is_file():
            meta = query_kb._catalogue_meta(DEFAULT_CATALOGUE_PATH)
            if meta:
                query_kb._catalogue_shapes(meta)
        query_kb._load_checked_links_from_lean()
        running.append(_spawn(False))
        yield _collect
    finally:
        for pid, r_fd in running:  # (their result is not wanted: do not wait for it)
            os.close(r_fd)
            os.kill(pid, signal.SIGKILL)
            os.waitpid(pid, 0)


@pytest.fixture(scope="module")
def real_kb_engine(real_content, _bg_kb_reference_check) -> QueryEngine:
    from topology_by_example import content_lean

    with content_lean.one_module_listing():
        return QueryEngine(compile_kb_json(real_content, lean_only=True, include_open_problems=True))


@pytest.mark.integration
@pytest.mark.parametrize(
    ("conditions", "theorem"),
    [
        ("proximal(x) & t1(y) & countable-extent(y)", "proximal_countableExtent"),
        ("corson-compact(x) & scattered(x) & normal(y)", "scattered_corson"),
        ("corson-compact(x) & scattered(y) & locally-compact(y) & normal(y)", "locallyCompact_scattered"),
    ],
)
def test_dowker_subspace_obstructions(real_kb_engine: QueryEngine, conditions: str, theorem: str) -> None:
    result = real_kb_engine.run(
        f"forall(x, y, (embeds(y, x) & {conditions}) -> countably-paracompact(y))",
        sweep_axioms=False,
    )
    assert result["status"] == "yes"
    assert f"countablyParacompact_of_{theorem}" in result["proof"]["lean"]


@pytest.mark.integration
def test_cover_degree_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, covK(x) <= cofK(x))",
        "forall(x, compact-covering-number(x) <= compactCofinality(x))",
        "forall(x, omegaL(x) <= kL(x))",
        "forall(x, k-lindelof-degree(x) <= k-network-weight(x))",
        "forall(x, locally-compact(x) -> knw(x) = w(x))",
        "forall(x, hemicompact(x) -> cofK(x) = aleph_0)",
        "forall(x, knw(x) <= aleph_0 -> k-lindelof(x))",
        "forall(x, y, covK(x + y) = max(covK(x), covK(y)))",
        "forall(x, y, cofK(x * y) <= max(cofK(x), cofK(y)))",
        "forall(x, y, regular(x) & regular(y) -> knw(x * y) <= max(knw(x), knw(y)))",
        "forall(x, kL(x * x) = kL(x))",
        "forall(x, regular(x) -> knw(countable-power(x)) = knw(x))",
        "forall(x, k : card, regular(x) -> knw(x^k) <= max(k, knw(x)))",
        "forall(x, y, ~empty-space-property(x) -> kL(y) <= kL(x * y))",
        "forall(x, y, ~empty-space-property(x) & ~empty-space-property(y) -> omegaL(x + y) = omegaL(x * y))",
        "forall(x, y, kL(x * y) <= max(kL(x), cofK(y)))",
        "forall(x, y, omegaL(x * y) <= max(covK(x), omegaL(y)))",
        "forall(x, y, embeds(x, y) -> knw(x) <= knw(y))",
        "forall(x, y, embeds(closed, x, y) -> kL(x) <= kL(y))",
        "forall(x, y, surjects(x, y) -> omegaL(y) <= omegaL(x))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])
    # A square-specific law must not identify the degrees of unrelated factors.
    mixed = "kL(one-point-space * discrete-reals) = kL(one-point-space)"
    assert real_kb_engine.run(mixed, sweep_axioms=False, timeout_ms=5000)["status"] == "no"


@pytest.mark.integration
def test_closure_degree_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, wL(x) <= aL(x))",
        "forall(x, aL(x) <= l(x))",
        "forall(x, regular(x) -> almost-lindelof-degree(x) = l(x))",
        "forall(x, paracompact(x) -> weak-lindelof-degree(x) = l(x))",
        "forall(x, sigma-locally-finite-base(x) -> wL(x) = w(x))",
        "forall(x, sigma-locally-finite-k-network(x) -> knw(x) = l(x))",
        "forall(x, almost-lindelof(x) -> aL(x) = aleph_0)",
        "forall(x, y, wL(x + y) = max(wL(x), wL(y)))",
        "forall(x, y, aL(x * y) <= max(aL(x), covK(y)))",
        "forall(x, y, quasi-h-closed(x) -> wL(x * y) <= wL(y))",
        "forall(x, y, quasi-h-closed(y) -> aL(x * y) <= aL(x))",
        "forall(x, y, embeds(dense, x, y) -> wL(y) <= wL(x))",
        "forall(x, y, surjects(x, y) -> aL(y) <= aL(x))",
        "forall(x, dense-isolated-points(x) -> piw(x) = c(x))",
        "forall(x, sigma-locally-finite-pi-base(x) -> piw(x) = wL(x))",
        "forall(x, t-half(x) & sigma-locally-finite-pi-base(x) -> piw(x) <= e(x))",
        "forall(x, t-d(x) & nodec(x) & resolvable(x) -> s(x) = e(x))",
        "forall(x, t-d(x) & nodec(x) -> s(x) <= max(c(x), e(x)))",
        "forall(x, k : card, t-d(x) & nodec(x) & c(x) <= k & e(x) <= k -> s(x) <= k)",
        "forall(x, w(x) <= max(card(x), character(x)))",
        "forall(x, piw(x) <= max(d(x), piCharacter(x)))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_power_bounds_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, o(x) <= 2^nw(x))",
        "forall(x, ro(x) <= 2^d(x))",
        "forall(x, t0(x) -> |x| <= 2^nw(x))",
        "forall(x, k : card, nw(x) <= k -> o(x) <= 2^k)",
        "forall(x, regular(x) -> w(x) <= 2^d(x))",
        "forall(x, t2(x) -> |x| <= 2^(2^d(x)))",
        "forall(x, t2(x) -> |x| <= 2^max(character(x), l(x)))",
        "forall(x, t2(x) -> |x| <= 2^max(c(x), character(x)))",
        "forall(x, t2(x) -> w(x) <= 2^(2^max(d(x), l(x))))",
        "forall(x, k : card, t2(x) & l(x) <= k & character(x) <= k -> |x| <= 2^k)",
        "forall(x, separable(x) & ~countably-many-regular-open-sets(x) -> ro(x) = c)",
        "forall(x, countable-network(x) & ~no-infinite-discrete-subspace(x) -> o(x) = c)",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_open_family_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, w(x) <= o(x))",
        "forall(x, t0(x) -> |x| <= o(x))",
        "forall(x, clop(x) <= ro(x) & ro(x) <= o(x))",
        "forall(x, zero-dimensional(x) -> w(x) <= clop(x))",
        "forall(x, semiregular(x) -> w(x) <= ro(x))",
        "forall(x, quasi-regular(x) -> piw(x) <= ro(x))",
        "forall(x, compact(x) -> clop(x) <= knw(x))",
        "forall(x, noetherian(x) -> o(x) = knw(x))",
        "forall(x, nodec(x) -> l(x) = max(wL(x), e(x)))",
        "forall(x, nodec(x) -> hL(x) = s(x))",
        "forall(x, y, surjects(x, y) -> ro(y) <= ro(x) & clop(y) <= clop(x) & o(y) <= o(x))",
        "forall(x, y, embeds(dense, x, y) -> ro(x) = ro(y))",
        "forall(x, y, embeds(open, x, y) -> ro(x) <= ro(y))",
        "forall(x, y, embeds(x, y) -> o(x) <= o(y))",
        "forall(x, ro(x) = aleph0 & t2(x) -> finite(x))",
        "forall(x, unique-sequential-limits(x) & o(x) = aleph0 -> finite(x))",
        "forall(x, y, surjects(x, y) & no-infinite-discrete-subspace(x) -> no-infinite-discrete-subspace(y))",
        "forall(x, y, embeds(x, y) & no-infinite-discrete-subspace(y) -> no-infinite-discrete-subspace(x))",
        "forall(x, no-infinite-discrete-subspace(x) & t1(x) -> noetherian(x))",
        "forall(x, quasi-regular(x) & ro(x) = aleph0 -> partition-topology(x))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_iweight_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, functionally-hausdorff(x) -> rdelta(x) <= iw(x) & i-weight(x) <= nw(x))",
        "forall(x, compact(x) & t2(x) -> w(x) = delta(x) & iw(x) = w(x))",
        "forall(x, functionally-hausdorff(x) & iw(x) = aleph0 -> separable-compression(x))",
        "forall(x, separable-compression(x) -> iw(x) = aleph0)",
        "forall(x, y, embeds(x, y) & functionally-hausdorff(y) -> iw(x) <= iw(y))",
        "forall(x, y, functionally-hausdorff(x) & functionally-hausdorff(y) -> iw(x + y) = max(iw(x), iw(y)))",
        "forall(x, y, functionally-hausdorff(x) & functionally-hausdorff(y) & |x| > 0 & |y| > 0 -> iw(x * y) = max(iw(x), iw(y)))",
        "forall(x, functionally-hausdorff(x) -> iw(countable-power(x)) = iw(x))",
        "forall(x, k : card, functionally-hausdorff(x) -> iw(x^k) <= max(k, iw(x)))",
        "forall(x, alster(x) & rothberger(x) -> lindelof-gdelta-modification(x))",
        "forall(x, omega-resolvable(x) -> resolvable(x))",
        "forall(x, y, |y| > 0 -> Ldelta(x) <= Ldelta(x * y))",
        "forall(x, y, |x| > 0 -> Ldelta(y) <= Ldelta(x * y))",
        "forall(x, y, lindelof-gdelta-modification(x) -> Ldelta(x * y) <= Ldelta(y))",
        "forall(x, y, lindelof-gdelta-modification(y) -> Ldelta(x * y) <= Ldelta(x))",
        "forall(x, y, gdelta-points(y) & |x| > 0 & |y| > 0 -> Ldelta(x * y) = max(Ldelta(x), Ldelta(y)))",
        "forall(x, y, p-space(x) & lindelof(y) -> L(x * y) <= L(x))",
        "forall(x, y, p-space(y) & lindelof(x) -> L(x * y) <= L(y))",
        "forall(x, we(knaster-bouquet(x)) = max(aleph0, |x|))",
        "forall(x, nw(knaster-bouquet(x)) = max(aleph0, |x|))",
        "forall(x, w(knaster-bouquet(x)) = max(w(x), |x|))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_diagonal_degree_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, t1(x) -> psi(x) <= delta(x) & delta(x) <= max(aleph0, |x|))",
        "forall(x, urysohn(x) -> Δ(x) <= rΔ(x) & psic(x) <= rdelta(x))",
        "forall(x, t1(x) & diagonal-degree(x) = aleph0 -> gdelta-diagonal(x))",
        "forall(x, regular-gdelta-diagonal(x) -> regular-diagonal-degree(x) = aleph0)",
        "forall(x, Δ-space(x) -> delta-set-space(x))",
        "forall(x, δ-space(x) -> delta-space(x))",
        "forall(x, L(x) <= Ldelta(x) & Lδ(x) <= max(aleph0, |x|))",
        "forall(x, p-space(x) -> gdelta-lindelof-degree(x) = L(x))",
        "forall(x, gdelta-points(x) -> Ldelta(x) = max(aleph0, |x|))",
        "forall(x, L(gdelta-modification(x)) = Ldelta(x))",
        "forall(x, Ldelta(gdelta-modification(x)) = Ldelta(x))",
        "forall(x, |gdelta-modification(x)| = |x|)",
        "forall(x, y, embeds(x, y) & urysohn(y) -> rdelta(x) <= rdelta(y))",
        "forall(x, y, embeds(x, y) & t1(y) -> delta(x) <= delta(y))",
        "forall(x, y, embeds(closed, x, y) -> Ldelta(x) <= Ldelta(y))",
        "forall(x, y, surjects(x, y) -> Ldelta(y) <= Ldelta(x))",
        "forall(x, y, Ldelta(x + y) = max(Ldelta(x), Ldelta(y)))",
        "forall(x, y, urysohn(x) & urysohn(y) -> rdelta(x + y) = max(rdelta(x), rdelta(y)))",
        "forall(x, y, t2(x) & t2(y) -> psic(x + y) = max(psic(x), psic(y)))",
        "forall(x, y, t1(x) & t1(y) -> psi(x + y) = max(psi(x), psi(y)))",
        "forall(x, y, t1(x) & t1(y) -> delta(x * y) <= max(delta(x), delta(y)))",
        "forall(x, y, urysohn(x) & urysohn(y) & |x| > 0 & |y| > 0 -> rdelta(x * y) = max(rdelta(x), rdelta(y)))",
        "forall(x, y, t2(x) & t2(y) & |x| > 0 & |y| > 0 -> psic(x * y) = max(psic(x), psic(y)))",
        "forall(x, t1(x) -> delta(countable-power(x)) = delta(x))",
        "forall(x, t2(x) -> psic(countable-power(x)) = psic(x))",
        "forall(x, k : card, t1(x) & nondegenerate(x) -> k <= psi(x^k))",
        "forall(x, k : card, t1(x) & k >= 1 -> delta(x) <= delta(x^k))",
        "forall(x, k : card, urysohn(x) -> rdelta(x^k) <= max(k, rdelta(x)))",
        "forall(x, k : card, t2(x) -> psic(x^k) <= max(k, psic(x)))",
        "forall(x, k : card, t1(x) -> psi(x^k) <= max(k, psi(x)))",
        "forall(x, y, compact(x) & compact(y) & |x| > 0 & |y| > 0 -> clop(x * y) = max(clop(x), clop(y)))",
        "forall(x, compact(x) -> clop(countable-power(x)) = clop(x))",
        "forall(x, k : card, compact(x) -> clop(x^k) <= max(k, clop(x)))",
        "forall(x, k : card, ~connected(x) -> k <= clop(x^k))",
        "forall(x, k : card, k >= 1 -> clop(x) <= clop(x^k))",
        "forall(x, locally-lindelof(x) & para-lindelof(x) -> L(x) <= clop(x))",
        "forall(x, locally-lindelof(x) & para-lindelof(x) & ~lindelof(x) -> 2^L(x) <= clop(x))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_closure_point_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "psic(finite-orientations) = power",
        "aHL(finite-orientations) = aleph0",
        "completely-baire(bernstein-set) & ~projectively-menger(bernstein-set)",
        "forall(x, ordinal-space(x) -> functionally-countable(x))",
        "forall(x, scattered(x) & compact-bounded(x) -> functionally-countable(x))",
        "forall(x, completely-baire(x) & t-d(x) & locally-countable(x) -> scattered(x))",
        "forall(x, sigma-closed-discrete(x) -> gdelta-diagonal(x))",
        "forall(x, submaximal(x) -> torsion-free-homology(x))",
        "forall(x, t0(x) -> dense-isolated-points(alexandroff-duplicate(x)))",
        "forall(x, t1(x) & almost-p-space(x) -> almost-p-space(alexandroff-duplicate(x)))",
        "forall(x, almost-p-space(alexandroff-duplicate(x)) & gdelta-points(x) -> discrete(x))",
        "forall(x, sigma-discrete(x) -> s(x) = max(aleph0, |x|))",
        "forall(x, sigma-closed-discrete(x) -> e(x) = max(aleph0, |x|))",
        "forall(x, y, every-subset-gdelta(x) & sigma-closed-discrete(y) -> every-subset-gdelta(x * y))",
        "forall(x, y, delta-set-space(x) & sigma-closed-discrete(y) -> delta-set-space(x * y))",
        "forall(x, y, sigma-locally-finite-pi-base(x * y) & weakly-locally-compact(y) & |y| > 0"
        " -> sigma-locally-finite-pi-base(x))",
        "forall(x, sigma-discrete(countable-power(x)) -> subsingleton(x))",
        "forall(x, y, sigma-discrete(x) & sigma-discrete(y) -> sigma-discrete(x * y))",
        "forall(x, y, completely-baire(x) & completely-baire(y) -> completely-baire(x + y))",
        "forall(x, t2(x) -> psi(x) <= psic(x) & psic(x) <= chi(x))",
        "forall(x, t2(x) -> closed-pseudocharacter(x) <= max(L(x), psi(x)))",
        "forall(x, regular(x) & t1(x) -> psic(x) = psi(x))",
        "forall(x, t2(x) -> psi(x) <= aHL(x))",
        "forall(x, urysohn(x) -> psic(x) <= aHL(x))",
        "forall(x, aL(x) <= aHL(x) & aHL(x) <= hL(x))",
        "forall(x, aHL(x) <= ro(x))",
        "forall(x, ultraconnected(x) -> superconnected(x))",
        "forall(x, regular(x) -> almost-hereditary-lindelof(x) = hL(x))",
        "forall(x, y, surjects(x, y) -> aHL(y) <= aHL(x))",
        "forall(x, y, embeds(open, x, y) -> aHL(x) <= aHL(y))",
        "forall(x, y, embeds(x, y) & t2(y) -> psic(x) <= psic(y))",
        "forall(x, y, aHL(x + y) = max(aHL(x), aHL(y)))",
        "forall(x, y, aHL(x * y) <= max(aHL(x), nw(y)))",
        "forall(x, y, aHL(x * y) <= max(aHL(y), nw(x)))",
        "forall(x, superconnected(x) & urysohn(x) -> subsingleton(x))",
        "forall(x, anti-urysohn(x) & quasi-regular(x) -> hyperconnected(x))",
        "forall(x, urysohn(x) & lindelof-deleted-square(x) -> regular-gdelta-diagonal(x))",
        "forall(x, weakly-sigma-discrete(x) & normal(x) -> ultranormal(x))",
        "forall(x, compact-sets-countable(x) -> ~contains-cantor-set(x))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_selection_product_sum_comparisons(real_kb_engine: QueryEngine) -> None:
    for p in ("delta-space", "gamma-space", "omega-hurewicz", "powerfully-lindelof"):
        for left, right in (("x * y", "x + y"), ("x + y", "x * y")):
            query = f"forall(x, y, ~empty(x) & ~empty(y) & {p}({left}) -> {p}({right}))"
            result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
            assert result["status"] == "yes", (query, result["status"])
            assert f"{p}-product-iff-sum" in result["proof"]["cited_theorems"]
        # Omitting either guard would give a false implication. The product
        # is empty while the sum is an uncountable discrete space.
        for x, y in (("discrete-reals", "empty-space"), ("empty-space", "discrete-reals")):
            query = f"{p}({x} * {y}) -> {p}({x} + {y})"
            result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
            assert result["status"] == "no", (query, result["status"])


@pytest.mark.integration
def test_transfers_by_maps_and_implications(real_kb_engine: QueryEngine) -> None:
    # These deductions need no dedicated transfer record for the operator.
    for query in (
        "forall(x, y, ~empty(y) & no-infinite-discrete-subspace(x * y) -> no-infinite-discrete-subspace(x))",
        "forall(x, y, ~empty(y) & powerfully-lindelof(x + y) -> powerfully-lindelof(x))",
        "forall(x, y, ~empty(x) & ~empty(y) -> ~anti-urysohn(x + y))",
        "forall(x, y, ~empty(x) & ~empty(y) -> ~superconnected(x + y))",
        *(f"forall(x, {p}(countable-power(x)) -> {p}(x))" for p in (
            "dense-isolated-points", "productively-lindelof", "alster", "hurewicz",
            "omega-hurewicz", "submaximal", "t-half", "point-finite-base",
            "locally-countable-base", "locally-finite-base", "almost-hereditarily-lindelof",
        )),
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_cardinal_consequences_on_space_profiles(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, t1(x) & countable-extent(x) -> strongly-star-lindelof(x))",
        "forall(x, semiregular(x) & countably-many-regular-open-sets(x) -> second-countable(x))",
        "forall(x, point-countable-base(x) & density-at-most-c(x) -> weight-at-most-c(x))",
        "|triangle-incidence| = 9",
        "w(sigma-cantor-trace) = power",
        "w(finite-orientations) = power",
        "d(finite-orientations) = power",
        "|countable-deletion-toronto| <= power",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_star_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, e(private-extension(x)) = e(x))",
        "forall(x, e(private-star(x)) = e(x))",
        "forall(x, e(shared-extension(x)) = e(x))",
        "forall(x, we(kolmogorov-quotient(x)) = we(x))",
        "forall(x, we(single-point-super-blowup(x)) = we(x))",
        "forall(x, stL(indiscrete-double(x)) = stL(x))",
        "forall(x, stL(indiscrete-continuum-prod(x)) = stL(x))",
        "forall(x, star-lindelof(x) -> star-lindelof(indiscrete-countable-prod(x)))",
        "forall(x, strongly-star-compact(single-point-blowup(x)) -> strongly-star-compact(x))",
        "we(successor-edge-plank) = aleph1",
        "stL(successor-edge-plank) = aleph1",
        "e(successor-edge-plank) = aleph1",
        "we(sigma-cantor-trace) = c",
        "d(sigma-cantor-trace) = c",
        "e(sigma-cantor-trace) = power",
        "forall(x, we(x) <= d(x))",
        "forall(x, we(x) <= s(x))",
        "forall(x, we(x) <= l(x))",
        "forall(x, t1(x) -> we(x) <= e(x))",
        "forall(x, collectionwise-hausdorff(x) -> e(x) <= we(x))",
        "forall(x, collectionwise-hausdorff(x) & t1(x) -> we(x) = e(x))",
        "forall(x, stL(x) <= we(x))",
        "forall(x, stL(x) <= wL(x))",
        "forall(x, fully-t4(x) -> stL(x) = l(x))",
        "forall(x, para-lindelof(x) -> stL(x) = l(x))",
        "forall(x, meta-lindelof(x) -> we(x) = l(x))",
        "forall(x, paracompact(x) & star-compact(x) -> compact(x))",
        "forall(x, star-lindelof(x) -> stL(x) = aleph0)",
        "forall(x, weak-extent(x) = aleph0 -> strongly-star-lindelof(x))",
        "forall(x, y, we(x + y) = max(we(x), we(y)))",
        "forall(x, y, stL(x + y) = max(stL(x), stL(y)))",
        "forall(x, y, surjects(x, y) -> we(y) <= we(x) & stL(y) <= stL(x))",
        "forall(x, y, stL(x * y) <= max(stL(x), covK(y)))",
        "forall(x, y, stL(x * y) <= max(stL(y), covK(x)))",
        "forall(x, y, we(x * y) <= max(we(x), max(d(y), covK(y))))",
        "forall(x, y, we(x * y) <= max(we(y), max(d(x), covK(x))))",
        "forall(x, we(x) <= we(countable-power(x)))",
        "forall(x, y, ~empty-space-property(x) -> stL(y) <= stL(x * y))",
        "forall(x, y, star-compact(x) & compact(y) -> star-compact(x * y))",
        "forall(x, y, strongly-star-lindelof(x) & separable(y) & sigma-compact(y) -> strongly-star-lindelof(x * y))",
        "forall(x, y, surjects(x, y) & star-compact(x) -> star-compact(y))",
        "forall(x, y, surjects(x, y) & strongly-star-compact(x) -> strongly-star-compact(y))",
        "forall(x, y, surjects(x, y) & star-lindelof(x) -> star-lindelof(y))",
        "forall(x, y, surjects(x, y) & strongly-star-lindelof(x) -> strongly-star-lindelof(y))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])
    # A nontrivial indiscrete doubling can have no nonempty closed discrete subsets.
    weaker = "forall(x, collectionwise-hausdorff(x) -> we(x) = e(x))"
    assert real_kb_engine.run(weaker, sweep_axioms=False, timeout_ms=5000)["status"] == "no"


@pytest.mark.integration
def test_lindelof_and_bases_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, sigma-closed-discrete(x) -> every-subset-gdelta(x))",
        "forall(x, gdelta-diagonal(x) -> small-diagonal(x))",
        "forall(x, sigma-closed-discrete(x) & countable-extent(x) -> countable(x))",
        "forall(x, sigma-discrete(x) & countable-spread(x) -> countable(x))",
        "forall(x, lindelof-deleted-square(x) & functionally-hausdorff(x) -> separable-compression(x))",
        "forall(x, gdelta-diagonal(x) -> gdelta-diagonal(countable-power(x)))",
        "forall(x, y, gdelta-diagonal(x) & gdelta-diagonal(y) -> gdelta-diagonal(x * y))",
        "forall(x, point-countable-base(x) -> w(x) = d(x))",
        "forall(x, sigma-disjoint-base(x) -> w(x) = c(x))",
        "forall(x, sigma-locally-countable-base(x) -> w(x) = wL(x))",
        "forall(x, alster(x) -> productively-lindelof(x) & omega-hurewicz(x))",
        "forall(x, powerfully-lindelof(x) -> lindelof-square(x))",
        "forall(x, countable-network(x) -> lindelof-sigma(x))",
        "forall(x, lindelof-sigma(x) -> powerfully-lindelof(x))",
        "forall(x, lindelof-sigma(x) & t2(x) & gdelta-diagonal(x) -> countable-network(x))",
        "forall(x, point-countable-base(x) -> countable-type(x))",
        "forall(x, y, embeds(closed, x, y) & lindelof-sigma(y) -> lindelof-sigma(x))",
        "forall(x, y, surjects(x, y) & lindelof-sigma(x) -> lindelof-sigma(y))",
        "forall(x, y, productively-lindelof(x) & lindelof(y) -> lindelof(x * y))",
        "forall(x, y, alster(x) & alster(y) -> alster(x * y))",
        "forall(x, y, surjects(x, y) & alster(x) -> alster(y))",
        "forall(x, y, surjects(x, y) & productively-lindelof(x) -> productively-lindelof(y))",
        "forall(x, y, surjects(x, y) & powerfully-lindelof(x) -> powerfully-lindelof(y))",
        "forall(x, y, surjects(x, y) & lindelof-square(x) -> lindelof-square(y))",
        "forall(x, y, embeds(closed, x, y) & alster(y) -> alster(x))",
        "forall(x, y, embeds(closed, x, y) & productively-lindelof(y) -> productively-lindelof(x))",
        "forall(x, y, embeds(closed, x, y) & powerfully-lindelof(y) -> powerfully-lindelof(x))",
        "forall(x, y, embeds(closed, x, y) & lindelof-square(y) -> lindelof-square(x))",
        "forall(x, y, embeds(x, y) & point-countable-base(y) -> point-countable-base(x))",
        "forall(x, y, embeds(x, y) & point-finite-base(y) -> point-finite-base(x))",
        "forall(x, y, embeds(x, y) & locally-countable-base(y) -> locally-countable-base(x))",
        "forall(x, y, embeds(x, y) & locally-finite-base(y) -> locally-finite-base(x))",
        "forall(x, y, embeds(x, y) & sigma-locally-countable-base(y) -> sigma-locally-countable-base(x))",
        "forall(x, y, embeds(x, y) & sigma-point-finite-base(y) -> sigma-point-finite-base(x))",
        "forall(x, y, embeds(x, y) & sigma-disjoint-base(y) -> sigma-disjoint-base(x))",
        "forall(x, y, embeds(x, y) & sigma-discrete-base(y) -> sigma-discrete-base(x))",
        "forall(x, y, point-countable-base(x) & point-countable-base(y) -> point-countable-base(x * y))",
        "forall(x, y, point-finite-base(x) & point-finite-base(y) -> point-finite-base(x * y))",
        "forall(x, y, locally-countable-base(x) & locally-countable-base(y) -> locally-countable-base(x * y))",
        "forall(x, y, locally-finite-base(x) & locally-finite-base(y) -> locally-finite-base(x * y))",
        "forall(x, y, sigma-locally-countable-base(x) & sigma-locally-countable-base(y) -> sigma-locally-countable-base(x * y))",
        "forall(x, y, sigma-point-finite-base(x) & sigma-point-finite-base(y) -> sigma-point-finite-base(x * y))",
        "forall(x, y, sigma-disjoint-base(x) & sigma-disjoint-base(y) -> sigma-disjoint-base(x * y))",
        "forall(x, y, sigma-discrete-base(x) & sigma-discrete-base(y) -> sigma-discrete-base(x * y))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_product_algebra_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, y, o(x * y) <= o(x)^nw(y))",
        "forall(x, y, o(x * y) <= o(y)^nw(x))",
        "forall(x, y, clop(x * y) <= clop(x)^density(y))",
        "forall(x, y, clop(x * y) <= clop(y)^density(x))",
        "forall(x, y, ro(x * y) <= ro(x)^piw(y))",
        "forall(x, y, ro(x * y) <= ro(y)^piw(x))",
        "forall(x, y, separable(y) -> clop(x * y) <= clop(x)^aleph0)",
        "forall(x, y, countable-network(y) -> o(x * y) <= o(x)^aleph0)",
        "forall(x, y, countable-pi-weight(x) -> ro(x * y) <= ro(y)^aleph0)",
        "forall(x, ro(countable-power(x)) = aleph0 -> hyperconnected(x))",
        "forall(x, o(countable-power(x)) = aleph0 -> indiscrete(x))",
        "forall(x, no-infinite-discrete-subspace(countable-power(x)) -> indiscrete(x))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


def test_infinity_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, nw(one-point-compactification(x)) = nw(x))",
        "forall(x, o(one-point-compactification(x)) = o(x))",
        "forall(x, ro(one-point-compactification(x)) = ro(x))",
        "forall(x, clop(one-point-compactification(x)) <= clop(x))",
        "forall(x, kc-space(x) -> character(one-point-compactification(x)) = max(character(x), cofK(x)))",
        "forall(x, kc-space(x) -> w(one-point-compactification(x)) = max(w(x), cofK(x)))",
        "forall(x, t2(x) -> pseudocharacter(one-point-compactification(x)) = max(pseudocharacter(x), covK(x)))",
        "forall(x, kc-space(x) & second-countable(one-point-compactification(x)) -> hemicompact(x))",
        "forall(x, kc-space(x) & gdelta-points(one-point-compactification(x)) -> sigma-compact(x))",
        "forall(x, y, finitely-many-open-sets(x) -> o(x * y) <= o(y))",
        "forall(x, y, finitely-many-open-sets(y) -> o(x * y) <= o(x))",
        "forall(x, y, finitely-many-open-sets(x) & o(y) = aleph0 -> o(x * y) = aleph0)",
        "cofK(rationals) = dominating",
        "covK(baire-space) = dominating",
        "cofK(baire-space) = dominating",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


def test_open_transfers_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, ro(x) = aleph0 -> locally-connected(x) & projectively-gamma(x))",
        "forall(x, no-infinite-discrete-subspace(x) -> limit-point-compact(x))",
        "forall(x, y, ro(x) = aleph0 & ro(y) = aleph0 -> ro(x * y) = aleph0)",
        "forall(x, y, clop(x + y) = aleph0 -> clop(x) = aleph0)",
        "forall(x, y, clop(x + y) = max(clop(x), clop(y)))",
        "forall(x, y, ro(x + y) = max(ro(x), ro(y)))",
        "forall(x, y, o(x + y) = max(o(x), o(y)))",
        "forall(x, ro(x) = aleph0 & piw(x) = aleph0 -> countably-pracompact(x))",
        "forall(x, ro(x) = aleph0 & piw(x) = aleph0 -> selectively-sequentially-pseudocompact(x))",
        "forall(x, countably-pracompact(x) & countable-sets-closed(x) -> finite(x))",
        "forall(x, y, compact-bounded(x) & compact-bounded(y) -> compact-bounded(x * y))",
        "forall(x, y, surjects(x, y) & compact-bounded(x) -> compact-bounded(y))",
        "forall(x, baire(x) & ro(x) = aleph0 -> compact-bounded(x))",
        "forall(x, y, feebly-compact(x) & weakly-compact-bounded(y) -> feebly-compact(x * y))",
        "forall(x, y, strategically-menger(x) & hurewicz(y) -> hurewicz(x * y))",
        "forall(x, y, gamma-space(x) & strategically-rothberger(y) -> gamma-space(x * y))",
        "forall(x, w(discrete-tail-extension(x)) = max(card(x), character(x)))",
        "forall(x, t(discrete-tail-extension(x)) = t(x))",
        "forall(x, character(discrete-tail-extension(x)) = character(x))",
        "forall(x, e(discrete-tail-extension(x)) = max(aleph0, |x|))",
        "forall(x, c(discrete-tail-extension(x)) = max(aleph0, |x|))",
        "forall(x, max(aleph0, |discrete-tail-extension(x)|) = max(aleph0, |x|))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_discrete_tail_countable_floor(real_kb_engine: QueryEngine) -> None:
    result = real_kb_engine.run(
        "forall(x, e(discrete-tail-extension(x)) = |x|)", sweep_axioms=False, timeout_ms=5000
    )
    assert result["status"] == "no"


@pytest.mark.integration
def test_refinement_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, |nowhere-dense-refinement(x)| = |x|)",
        "forall(x, piw(nowhere-dense-refinement(x)) = piw(x))",
        "forall(x, piCharacter(x) <= piCharacter(nowhere-dense-refinement(x)))",
        "forall(x, d(nowhere-dense-refinement(x)) = d(x))",
        "forall(x, c(nowhere-dense-refinement(x)) = c(x))",
        "forall(x, wL(nowhere-dense-refinement(x)) = wL(x))",
        "forall(x, aL(nowhere-dense-refinement(x)) = aL(x))",
        "forall(x, clop(nowhere-dense-refinement(x)) = clop(x))",
        "forall(x, ro(nowhere-dense-refinement(x)) = ro(x))",
        "forall(x, nodec(nowhere-dense-refinement(x)))",
        "forall(x, ro(x) = aleph0 -> sequentially-pseudocompact(x))",
        "forall(x, o(x) = aleph0 -> markov-rothberger(x) & gamma-space(x))",
        "forall(x, o(x) = aleph0 -> countable-dimensional(x) & sigma-compact(x))",
        "forall(x, discrete(x) & projectively-sigma-compact(x) -> countable(x))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_sequence_compactness_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, countably-compact(x) & k1-space(x) -> totally-countably-compact(x))",
        "forall(x, y, totally-countably-compact(x) & countably-compact(y) -> countably-compact(x * y))",
        "forall(x, totally-countably-compact(x) -> totally-countably-compact(countable-power(x)))",
        "forall(x, countably-pracompact(x) -> selectively-pseudocompact(x))",
        "forall(x, sequentially-pseudocompact(x) -> sequentially-pseudocompact(countable-power(x)))",
        "forall(x, y, surjects(x, y) & countably-pracompact(x) -> countably-pracompact(y))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_projective_and_subspace_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, y, surjects(x, y) & projectively-menger(x) -> projectively-menger(y))",
        "forall(x, y, surjects(x, y) & projectively-gamma(x) -> projectively-gamma(y))",
        "forall(x, projectively-menger(countable-power(x)) -> pseudocompact(countable-power(x)))",
        "forall(x, strongly-connected(x) -> projectively-rothberger(countable-power(x)))",
        "forall(x, projectively-sigma-compact(x) & projectively-rothberger(x) -> functionally-countable(x))",
        "forall(x, completely-regular(x) & lindelof(x) & projectively-hurewicz(x) -> hurewicz(x))",
        "forall(x, y, embeds(closed, x, y) & countable-type(y) -> countable-type(x))",
        "forall(x, y, embeds(closed, x, y) & pointwise-countable-type(y) -> pointwise-countable-type(x))",
        "forall(x, y, embeds(dense, x, y) & sigma-locally-finite-pi-base(y) -> sigma-locally-finite-pi-base(x))",
        "forall(x, y, surjects(open, x, y) & volterra(x) -> volterra(y))",
        "forall(x, y, surjects(open, x, y) & weakly-volterra(x) -> weakly-volterra(y))",
        "forall(x, y, surjects(open, x, y) & has-compact-set-of-countable-character(x) -> has-compact-set-of-countable-character(y))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_signed_and_functional_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, nodec(x) -> s(x) <= max(c(x), e(x)))",
        "forall(x, k : card, nodec(x) & c(x) <= k & e(x) <= k -> s(x) <= k)",
        "forall(x, t0(x) & nodec(x) & ~has-isolated-point(x) -> s(x) = e(x))",
        "forall(x, van-douwen-d-space(x) -> l(x) = e(x))",
        "forall(x, y, surjects(x, y) & functionally-countable(x) -> functionally-countable(y))",
        "forall(x, compact(x) & t2(x) & functionally-countable(x) -> scattered(x))",
        "forall(x, sigma-compact(x) & scattered(x) -> functionally-countable(x))",
        "forall(x, normal(x) & functionally-countable(x) -> countable-extent(x))",
        "forall(x, strategically-menger(x) -> hurewicz(x))",
        "forall(x, locally-lindelof(countable-power(x)) -> lindelof(x))",
        "forall(x, locally-sigma-compact(countable-power(x)) -> compact(x))",
        "forall(x, locally-countable-network(countable-power(x)) -> countable-network(x))",
        "forall(x, t0(x) & nodec(x) -> van-douwen-d-space(x))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])
    # Omitting the negative guard would wrongly force countable spread.
    query = "forall(x, t0(x) & nodec(x) & countable-extent(x) -> countable-spread(x))"
    assert real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)["status"] == "no"


@pytest.mark.integration
def test_network_and_local_queries(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, y, nw(x + y) = max(nw(x), nw(y)))",
        "forall(x, y, nw(x * y) <= max(nw(x), nw(y)))",
        "forall(x, nw(countable-power(x)) = nw(x))",
        "forall(x, k : card, nw(x^k) <= max(k, nw(x)))",
        "forall(x, y, ~empty-space-property(y) -> knw(x) <= knw(x * y))",
        "forall(x, y, ~empty-space-property(x) -> cofK(y) <= cofK(x * y))",
        "forall(x, y, k1-hausdorff(x) & k1-hausdorff(y) -> knw(x * y) <= max(knw(x), knw(y)))",
        "forall(x, k1-hausdorff(x) -> knw(countable-power(x)) = knw(x))",
        "forall(x, k : card, k1-hausdorff(x) -> knw(x^k) <= max(k, knw(x)))",
        "forall(x, locally-separable(x) -> d(x) = wL(x))",
        "forall(x, locally-ccc(x) -> c(x) = wL(x))",
        "forall(x, locally-second-countable(x) -> w(x) = l(x))",
        "forall(x, locally-countable-network(x) -> nw(x) = l(x))",
        "forall(x, locally-sigma-compact(x) -> covK(x) = l(x))",
        "forall(x, regular(x) & locally-countable-k-network(x) -> knw(x) = l(x))",
        "forall(x, k1-hausdorff(x) & locally-countable-k-network(x) -> knw(x) = l(x))",
        "forall(x, y, embeds(x, y) & k1-hausdorff(y) -> k1-hausdorff(x))",
        "forall(x, y, embeds(x, y) & locally-countable-k-network(y) -> locally-countable-k-network(x))",
        "forall(x, y, embeds(closed, x, y) & locally-lindelof(y) -> locally-lindelof(x))",
        "forall(x, y, embeds(open, x, y) & locally-ccc(y) -> locally-ccc(x))",
        "forall(x, y, surjects(open, x, y) & locally-separable(x) -> locally-separable(y))",
        "forall(x, y, locally-lindelof(x) & locally-sigma-compact(y) -> locally-lindelof(x * y))",
        "forall(x, y, locally-ccc(x) & locally-separable(y) -> locally-ccc(y * x))",
        "forall(x, y, locally-second-countable(x + y) -> locally-second-countable(x))",
        "forall(x, locally-ccc(x) & locally-pseudometrizable(x) -> locally-second-countable(x))",
        "forall(x, real-tvs-topology(x) & locally-separable(x) -> separable(x))",
        "forall(x, real-tvs-topology(x) & locally-ccc(x) -> countable-chain-condition(x))",
        "forall(x, real-tvs-topology(x) & locally-second-countable(x) -> second-countable(x))",
        "forall(x, real-tvs-topology(x) & locally-countable-network(x) -> countable-network(x))",
        "forall(x, real-tvs-topology(x) & locally-countable-k-network(x) -> countable-k-network(x))",
        "forall(x, real-tvs-topology(x) & locally-lindelof(x) -> lindelof(x))",
        "forall(x, real-tvs-topology(x) & locally-sigma-compact(x) -> sigma-compact(x))",
        "dowker(attached-lines(marked-balogh)) & countable-pi-character(attached-lines(marked-balogh))",
        "forall(x, cech-complete(x) & menger(x) -> sigma-compact(x))",
        "~lindelof(paired-moore * paired-moore)",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_closure_and_selection_transfers(real_kb_engine: QueryEngine) -> None:
    for query in (
        "forall(x, frechet-urysohn(x * rationals) -> strongly-frechet-urysohn(x))",
        "forall(x, strongly-frechet-urysohn(x) -> frechet-urysohn(x * rationals))",
        "strongly-frechet-urysohn(moore-zfc-l-space) & strongly-frechet-urysohn(moore-rationals)",
        "~countable-strong-fan-tightness(collapsed-bernstein-set)",
        "p-space(countable-subsets-omega-one) & ~countably-compact(countable-subsets-omega-one)",
        "forall(x, y, embeds(x, y) & t-half(y) -> t-half(x))",
        "forall(x, y, embeds(x, y) & nodec(y) -> nodec(x))",
        "forall(x, y, embeds(x, y) & submaximal(y) -> submaximal(x))",
        "forall(x, y, embeds(open, x, y) & resolvable(y) -> resolvable(x))",
        "forall(x, y, surjects(open, x, y) & dense-isolated-points(x) -> dense-isolated-points(y))",
        "forall(x, y, surjects(x, y) & quasi-h-closed(x) -> quasi-h-closed(y))",
        "forall(x, y, surjects(x, y) & feebly-compact(x) -> feebly-compact(y))",
        "forall(x, y, embeds(dense, x, y) & quasi-regular(y) -> quasi-regular(x))",
        "forall(x, h-closed(h-closed-envelope(x)))",
        "forall(x, feebly-compact(x) & quasi-regular(x) -> baire(x))",
        "forall(x, omega-choose-groupable(x) & omega-menger(x) -> omega-hurewicz(x))",
        "forall(x, gamma-space(x) -> delta-space(x))",
        "forall(x, y, surjects(x, y) & gamma-space(x) -> gamma-space(y))",
        "forall(x, y, embeds(closed, x, y) & gamma-space(y) -> gamma-space(x))",
        "forall(x, y, embeds(closed, x, y) & delta-space(y) -> delta-space(x))",
        "forall(x, y, embeds(closed, x, y) & hurewicz(y) -> hurewicz(x))",
        "forall(x, y, embeds(closed, x, y) & omega-hurewicz(y) -> omega-hurewicz(x))",
        "forall(x, delta-space(x) & regular(x) -> omega-rothberger(x))",
        "forall(x, strategically-rothberger(x) -> gamma-space(x))",
        "forall(x, ultraconnected(x) & menger(x) -> omega-menger(x))",
    ):
        result = real_kb_engine.run(query, sweep_axioms=False, timeout_ms=5000)
        assert result["status"] == "yes", (query, result["status"])


@pytest.mark.integration
def test_timeout_raises_timeout_error(real_kb_engine: QueryEngine) -> None:
    engine = real_kb_engine
    with pytest.raises(TimeoutError, match="query timed out after 1ms"):
        engine.run(
            "exists(x, y, ~connected(x) & compact(y) & surjects(x, y))",
            timeout_ms=1,
        )


@pytest.mark.integration
@pytest.mark.integration
def test_conditional_cardinal_computations_pass_their_axioms(real_kb_engine: QueryEngine) -> None:
    """The computation on a conditional space is a function of the space's axioms."""
    res = real_kb_engine.run("|filippov-sphere| = c")
    under_ch, = (h for h in res["conditional"] if h["axioms"] == ["ch"])
    assert under_ch["answer"] == "yes"
    assert "(TopologyByExample.FilippovSphere.cardinality h_ax0)" in under_ch["proof"]["lean"]


@pytest.mark.integration
@pytest.mark.parametrize(
    "predicate,product",
    [
        ("~t0", "cantor-cube-two-to-c-times-indiscrete-pair"),
        ("locally-relatively-compact", "diagonal-sequence-line-times-chen"),
        ("injectively-path-connected", "gap-grid-times-l1"),
    ],
)
def test_named_product_proofs_import_both_factors(real_content, real_kb_engine, predicate, product):
    result = real_kb_engine.run(f"{predicate}({product})", sweep_axioms=False, timeout_ms=5000)
    assert result["status"] == "yes"
    lines = result["proof"]["lean"].splitlines()
    assert "import TopologyByExample" not in lines
    for factor in real_content.spaces[product].args:
        module = real_content.spaces[factor].lean["module"]
        assert f"import {module}" in lines


def _run_queries_parallel(engine: QueryEngine, specs: list[tuple[str, dict]]) -> dict[tuple[str, tuple], dict]:
    """Run independent read-only queries against ``engine`` concurrently (Rust releases the GIL)."""
    from concurrent.futures import ThreadPoolExecutor
    import os

    n_workers = min(4, len(specs), os.process_cpu_count() or 1)
    if n_workers <= 1 or os.environ.get("PYTEST_XDIST_WORKER"):
        return {(q, tuple(sorted(kw.items()))): engine.run(q, **kw) for q, kw in specs}
    with ThreadPoolExecutor(max_workers=n_workers) as pool:
        futs = [(q, tuple(sorted(kw.items())), pool.submit(engine.run, q, **kw)) for q, kw in specs]
        return {(q, kw_key): fut.result() for q, kw_key, fut in futs}


@pytest.fixture(scope="module")
def _real_kb_prefetched(request, real_kb_engine: QueryEngine) -> dict[tuple[str, tuple], dict]:
    """Run independent read-only real-KB queries across all real-KB integration tests in one
    4-thread batch (Rust releases the GIL), overlapping shorter queries with the heaviest one."""
    names = {item.originalname for item in request.session.items}
    specs: list[tuple[str, dict]] = []
    if "test_real_content_kb_queries" in names:
        specs.extend([
            ("forall(f : family, forall(x in f, sequentially-compact(x)) -> countably-compact(prod(f)))", {"sweep_axioms": True}),
            ("exists(x, y, connected(x) & compact(x) & weight(x) < weight(y) and x surjects onto y)", {"sweep_axioms": True}),
            ("assuming ch : forall(x, compact(x) & t2(x) & countable-tightness(x) -> sequential(x))", {"sweep_axioms": True, "timeout_ms": 3000}),
            ("forall(x, ~finite(x) & compact(x) & t2(x) -> has-nontrivial-convergent-sequence(x) | contains-beta-nat(x))", {"sweep_axioms": True, "timeout_ms": 3000}),
            ("forall(y, compact(y) & metrizable(y) & surjects(cell-like, cantor-set, y) -> dim(y) <= 1)", {"sweep_axioms": True}),
            ("exists(x, compact(x) & t2(x) & ~metrizable(x) & compact(vietoris(x)))", {"sweep_axioms": True}),
            ("exists(x, aleph_1 < |x|)", {"max_witnesses": 20, "include_partial": True, "timeout_ms": 30_000}),
            ("exists(x, size(x) >= aleph_0 & compact(x) & t2(x) & not has-nontrivial-convergent-sequence(x) & not contains-beta-nat(x))", {"sweep_axioms": True, "max_witnesses": 200, "include_partial": True, "timeout_ms": 30_000}),
            ("exists(x, ~finite(x) & compact(x) & t2(x) & not has-nontrivial-convergent-sequence(x) & not contains-beta-nat(x))", {"sweep_axioms": True, "max_witnesses": 200, "include_partial": True, "timeout_ms": 30_000}),
            ("exists(x, compact(x) & t2(x) & ~finite(x) & ~has-nontrivial-convergent-sequence(x) & ~contains-beta-nat(x))", {"sweep_axioms": True}),
            ("forall(x, forall(y, compact(x) & metrizable(x) & compact(y) & metrizable(y) & finite-dimensional(x) & surjects(cell-like, x, y) -> finite-dimensional(y)))", {"sweep_axioms": True}),
            ("normal(countable-box-product-reals)", {"sweep_axioms": True}),
            ("ch & exists(x, compact(x) & t2(x) & ~sequential(x) & countable-tightness(x))", {}),
            ("diamond -> exists(x, compact(x) & t2(x) & ~finite(x) & ~has-nontrivial-convergent-sequence(x) & ~contains-beta-nat(x))", {}),
            ("homogeneous(vietoris(double-arrow))", {}),
            ("lindelof(ck(real-line))", {}),
            ("exists(x, compact(x) & metrizable(x) & forall(y, (tychonoff-space(y) & second-countable(y)) -> embeds(y, x)))", {}),
            ("exists(x, compact(x) & t2(x) & zero-dimensional(x) & forall(y, (zero-dimensional(y) & t0(y) & weight(y) <= c) -> embeds(y, x)))", {}),
            ("exists(x, polish(x) & forall(y, (polish(y) & ~empty-space-property(y)) -> surjects(x, y)))", {}),
            ("exists(x, weight(x) <= aleph_0 & forall(y, (t0(y) & weight(y) <= aleph_1) -> embeds(y, x)))", {}),
            ("exists(x, compact(x) & t0(x) & weight(x) <= 2^aleph_0 & forall(y, (t0(y) and weight(y) < 2^aleph_0) -> y is a subspace of x))", {}),
            ("exists(x, second-countable(x) and forall(y, (t0(y) and weight(y) <= 2^aleph_0) -> y is a subspace of x))", {}),
            ("exists(x, weight(x) < c & forall(y, (t0(y) & weight(y) <= c) -> embeds(y, x)))", {}),
            ("exists(x, compact(x) & t2(x) & forall(y, (compact(y) & t2(y) & separable(y) & ~empty-space-property(y)) -> surjects(x, y)))", {}),
            ("exists(x, forall(y, (t0(y) and weight(y) < 2^aleph_0) -> y is a subspace of x))", {}),
            ("forall(k : card, ~exists(x, weight(x) < k & forall(y, (t0(y) & weight(y) <= k) -> embeds(y, x))))", {}),
            ("forall(k : card, exists(x, compact(x) & t2(x) & forall(y, (tychonoff-space(y) & weight(y) <= k) -> embeds(y, x))))", {}),
            ("forall(k : card, exists(x, forall(y, (|y| <= k & ~empty-space-property(y)) -> surjects(x, y))))", {}),
            ("|omega_1| < |I|", {}),
            ("forall(x, exists(y, embeds(closed, x, y) & |y| > |x|))", {}),
        ])
    if "test_real_kb_bugfix_regressions" in names:
        formerly_slow = [
            "exists(x, (~(anticompact(x)) & ~(contains-beta-nat(x)) & ~(has-nontrivial-convergent-sequence(x))))",
            "exists(x, (compact(x) & ~(contains-beta-nat(x)) & ~(sequentially-compact(x))))",
            "exists(x, (~(coherent(x)) & ~(contains-beta-nat(x)) & ~(has-nontrivial-convergent-sequence(x))))",
            "exists(x, (~(contains-beta-nat(x)) & ~(has-nontrivial-convergent-sequence(x)) & ~(well-filtered(x))))",
            "exists(x, (completely-normal(x) & ~(perfectly-normal(x)) & regular(x) & separable(x)))",
            "exists(x, (core-compact(x) & unique-sequential-limits(x) & ~(locally-compact(x))))",
            "forall(x, forall(y, (((completely-regular(x) & t1(x)) & (completely-regular(y) & t1(y)) & discrete(y) & homeo(cp(cp(x)), cp(cp(y)))) -> discrete(x))))",
        ]
        specs.extend([
            ("exists(x, noetherian(x) & rigid(x) & ~locally-path-connected(x))", {"sweep_axioms": False, "timeout_ms": 3000}),
            *((q, {"sweep_axioms": True, "timeout_ms": 1000}) for q in formerly_slow),
            *((f"forall(f : family, forall(x in f, {prop}(x)) -> {prop}(prod(f)))", {"sweep_axioms": False})
              for prop in ("normal", "paracompact", "lindelof", "metrizable", "locally-compact")),
            ("forall(x, exists(y, lindelof(y) & surjects(y, x)))", {"sweep_axioms": False}),
            ("forall(x, compact(x) & t2(x) & ~empty(x) & density(x) <= 2^c -> exists(y, compact(y) & extremally-disconnected(y) & surjects(y, x)))", {"sweep_axioms": False}),
            ("exists(x, compact(x) & t2(x) & first-countable(x) & ~(density(x) = cellularity(x)))", {"sweep_axioms": True, "timeout_ms": 1000}),
            ("forall(x, ((regular(x) & t1(x) & (separable(x) & countable-dense-homogeneous(x))) -> (completely-regular(x) & t1(x))))", {"sweep_axioms": True, "timeout_ms": 1000}),
            ("forall(x, forall(y, (((completely-regular(x) & t1(x)) & compact(x) & t2(x) & dyadic(x) & (completely-regular(y) & t1(y)) & eberlein-compact(y) & embeds(cp(x), cp(y))) -> metrizable(x))))", {"sweep_axioms": True, "timeout_ms": 1000}),
        ])
    if "test_real_kb_research_workflows" in names:
        specs.extend([
            (q, {"sweep_axioms": False})
            for q in (
                "exists(x, y, k : card, y homeomorphic to x^k)",
                "exists(x, y, exists(k : card, y homeomorphic to x^k))",
                "exists(x, y, k : card, normal(x) & ~normal(y) & y homeomorphic to x^k)",
                "exists(x, y, exists(k : card, y ~= x^k) & normal(x) & ~normal(y))",
                "exists(x, y, k : card, ~compact(x) & compact(y) & y homeomorphic to x^k)",
                "exists(x, y, k : card, k >= 1 & ~compact(x) & compact(y) & y homeomorphic to x^k)",
                "exists(x, y, k : card, compact(x) & ~compact(y) & y homeomorphic to x^k)",
                "forall(x, y, k : card, compact(x) & y homeomorphic to x^k -> compact(y))",
                "forall(x, y, k : card, k >= 1 & compact(y) & y homeomorphic to x^k -> compact(x))",
            )
        ])
    if not specs:
        return {}
    # Submit the heaviest sweep_axioms=True queries first (LPT): family-product and two-space
    # relational sweeps are longest, followed by remaining sweeps longest-first.
    def _sweep_priority(item: tuple[str, dict]) -> tuple[int, int]:
        q, kw = item
        if not kw.get("sweep_axioms"):
            return (3, -len(q))
        if q.startswith(("forall(f : family,", "exists(x, y,")):
            return (0, -len(q))
        return (1, -len(q))

    specs.sort(key=_sweep_priority)
    return _run_queries_parallel(real_kb_engine, specs)


@pytest.mark.integration
def test_real_content_kb_queries(real_kb_engine: QueryEngine, _real_kb_prefetched) -> None:
    _base_engine = real_kb_engine
    stats = _base_engine.stats()
    assert stats["spaces"] > 500
    assert stats["properties"] > 200
    assert stats["implications"] > 1000

    _prefetched = _real_kb_prefetched

    class _EngineProxy:
        parse = _base_engine.parse

        def run(self, q: str, **kw):
            key = (q, tuple(sorted(kw.items())))
            hit = _prefetched.get(key)
            return hit if hit is not None else _base_engine.run(q, **kw)

    engine = _EngineProxy()

    assert engine.run("exists(x, connected(x) & compact(x))")["status"] == "yes"
    r_univ = engine.run("forall(x, compact(x) & t2(x) -> normal(x))")
    assert r_univ["status"] == "yes"
    assert "arbitrary space" not in (r_univ["proof"]["english"] or "")

    # `!` alias for negation (coexisting with `!=`) and built-in shorthand/Unicode space aliases
    assert engine.parse("exists(x, !compact(x) & |x| != 0)") == "exists(x, ~compact(x) & |x| != 0)"
    assert engine.parse("assuming !ch : |omega_1| < |I|") == "assuming ~ch: |omega-one| < |unit-interval|"
    for alias, target in [
        ("R", "real-line"),
        ("ℝ", "real-line"),
        ("I", "unit-interval"),
        ("Q", "rationals"),
        ("ℚ", "rationals"),
        ("N", "discrete-naturals"),
        ("ℕ", "discrete-naturals"),
        ("S1", "circle"),
        ("S2", "sphere"),
        ("S3", "three-sphere"),
        ("R2", "plane"),
        ("RP2", "real-projective-plane"),
    ]:
        assert engine.parse(f"compact({alias})") == f"compact({target})"

    # Simplicity ordering prefers elementary spaces over exotic constructions.
    r_big = engine.run("exists(x, aleph_1 < |x|)")
    assert r_big["status"] == "yes"
    assert r_big["proof"]["witness_assignments"] == [["x", "discrete-supercontinuum"]]
    r_unc = engine.run("exists(x, |x| > aleph_0)")
    assert r_unc["status"] == "yes"
    assert r_unc["proof"]["witness_assignments"] == [["x", "discrete-reals"]]
    r_nn = engine.run("exists(x, ~normal(x))")
    assert r_nn["status"] == "yes"
    assert r_nn["proof"]["witness_assignments"] == [["x", "cofinite-naturals"]]
    assert engine.run("exists(x, compact(x) & t2(x) & ~normal(x))")["status"] == "no"
    assert engine.run("exists(x, compact(x) & t2(x) & separable(x) & ~metrizable(x) & w(x) = aleph_1)")["status"] == "yes"
    assert engine.run("forall(x, exists(y, embeds(closed, x, y) & |y| > |x|))")["status"] == "yes"
    assert engine.run("forall(x, exists(y, contractible(y) & embeds(closed, x, y)))")["status"] == "yes"
    assert engine.run("forall(x, compact(x) & metrizable(x) & ~empty-space-property(x) -> surjects(cantor-set, x))")["status"] == "yes"
    # Polish spaces are strongly Choquet and paracompact, so Menger gives a winning
    # strategy. In metrizable spaces this implies σ-compactness.
    assert engine.run("exists(x, polish(x) & menger(x) & ~sigma-compact(x))")["status"] == "no"
    assert engine.run("|omega_1| < |I|")["status"] == "independent"

    # Regression: axiom sweep must NEVER combine incompatible base+extra axioms (e.g. ch + pfa)!
    r48 = engine.run(
        "assuming ch : forall(x, compact(x) & t2(x) & countable-tightness(x) -> sequential(x))",
        sweep_axioms=True,
        timeout_ms=3000,
    )
    assert r48["status"] == "unknown"
    assert not any("pfa" in c["axioms"] for c in r48["conditional"])
    assert any(c["answer"] == "no" and "diamond" in c["axioms"] for c in r48["conditional"])

    # Regression: ground cell open-problem impact & Efimov catalogue impact
    r_box = engine.run("normal(countable-box-product-reals)", sweep_axioms=True)
    assert r_box["status"] == "unknown"
    assert any(p["id"] == "TBE-OP-0062" for p in r_box["impact"]["if_yes"])
    assert any(p["id"] == "TBE-OP-0095" for p in r_box["impact"]["if_no"])

    r_efimov = engine.run(
        "forall(x, ~finite(x) & compact(x) & t2(x) -> has-nontrivial-convergent-sequence(x) | contains-beta-nat(x))",
        sweep_axioms=True,
        timeout_ms=3000,
    )
    assert r_efimov["status"] == "unknown"
    assert any(p["id"] == "TBE-OP-0001" for p in r_efimov["impact"]["if_yes"])

    # New language features: arbitrary products, covering dimension + nat quantifiers, map qualifiers, hyperspaces
    assert engine.run("forall(f : family, forall(x in f, compact(x)) -> compact(prod(f)))")["status"] == "yes"
    assert engine.run("forall(f : family, forall(x in f, locally-compact(x)) -> locally-compact(prod(f)))")["status"] == "no"
    assert engine.run("forall(x, dim-at-most-one(x) -> dim(x) <= 2)")["status"] == "yes"
    assert engine.run("forall(x, finite-dimensional(x) -> exists(n : nat, dim(x) <= n))")["status"] == "yes"
    assert engine.run("forall(x, subsingleton(x) -> dim(x) = 0)")["status"] == "yes"
    assert engine.run("forall(x, y, surjects(proper, x, y) -> surjects(closed, x, y))")["status"] == "yes"
    assert engine.run("homogeneous(vietoris(double-arrow))")["status"] == "unknown"
    assert engine.run("lindelof(ck(real-line))")["status"] == "unknown"

    # Richer ambient-model constraints (`assuming` cardinal arithmetic + inline 0-ary axiom propositions)
    assert engine.run("assuming c = aleph_1 : |omega_1| = |I|")["status"] == "yes"
    assert engine.run("assuming c = aleph_2 : |omega_1| < |I|")["status"] == "yes"
    assert engine.run("assuming c > aleph_1 : |omega_1| < |I|")["status"] == "yes"
    assert engine.run("assuming b < d : b < c")["status"] == "yes"
    assert engine.run("assuming t = c : p <= c")["status"] == "yes"
    assert engine.run("ch -> |omega_1| = |I|")["status"] == "yes"
    assert engine.run("diamond -> ch")["status"] == "yes"
    assert engine.run("pfa -> ~binary-souslin-tree")["status"] == "yes"
    assert engine.run("ch | ~ch")["status"] == "yes"
    assert engine.run("ch & ~ch")["status"] == "no"
    assert engine.run("diamond -> exists(x, compact(x) & t2(x) & ~finite(x) & ~has-nontrivial-convergent-sequence(x) & ~contains-beta-nat(x))")["status"] == "yes"
    assert engine.run("ch & exists(x, compact(x) & t2(x) & ~sequential(x) & countable-tightness(x))")["status"] == "independent"

    # One-sided consistency stays `unknown` with explicit partial-answer note
    r_efimov_ex = engine.run(
        "exists(x, compact(x) & t2(x) & ~finite(x) & ~has-nontrivial-convergent-sequence(x) & ~contains-beta-nat(x))",
        sweep_axioms=True,
    )
    assert r_efimov_ex["status"] == "unknown"
    assert any(c["answer"] == "yes" and "diamond" in c["axioms"] for c in r_efimov_ex["conditional"])
    assert "consistent (YES holds under" in r_efimov_ex["note"]

    # Equivalence of cardinal-bridged vs property forms + multiple/partial match enumeration
    r_ef_card = engine.run(
        "exists(x, size(x) >= aleph_0 & compact(x) & t2(x) & not has-nontrivial-convergent-sequence(x) & not contains-beta-nat(x))",
        sweep_axioms=True,
        max_witnesses=200,
        include_partial=True,
        timeout_ms=30_000,
    )
    r_ef_prop = engine.run(
        "exists(x, ~finite(x) & compact(x) & t2(x) & not has-nontrivial-convergent-sequence(x) & not contains-beta-nat(x))",
        sweep_axioms=True,
        max_witnesses=200,
        include_partial=True,
        timeout_ms=30_000,
    )
    assert r_ef_card["status"] == "unknown"
    assert r_ef_card["conditional_matches"] == r_ef_prop["conditional_matches"]
    assert len(r_ef_card["conditional_matches"]) >= 20
    assert r_ef_card["partial_matches"] == r_ef_prop["partial_matches"]
    assert len(r_ef_card["partial_matches"]) >= 5
    assert r_ef_card["impact"]["incomplete"] is False
    assert r_ef_prop["impact"]["incomplete"] is False
    assert r_ef_card["impact"] == r_ef_prop["impact"]
    assert any(p["id"] == "TBE-OP-0001" for p in r_ef_card["impact"]["if_yes"])

    # A partial collection can have 20 entries while still missing witnesses
    # whose cardinal bounds have to be proved from other invariants.
    r_many = engine.run(
        "exists(x, aleph_1 < |x|)",
        max_witnesses=20,
        include_partial=True,
        timeout_ms=30_000,
    )
    assert r_many["status"] == "yes"
    assert r_many["matches_incomplete"] is False
    assert len(r_many["matches"]) >= 3
    many_ids = [m["assignments"][0][1] for m in r_many["matches"]]
    assert "stone-cech-naturals" in many_ids
    assert "discrete-supercontinuum" in many_ids

    # Cardinal construction bounds (powers, products, sums, one-point compactification) + max/min lattice closure
    assert engine.run("exists(x, y, weight(x) < weight(x^aleph_0))")["status"] == "no"
    assert engine.run("forall(x, weight(x^aleph_0) = weight(x))")["status"] == "yes"
    assert engine.run("forall(x, k : card, weight(x^k) <= max(k, weight(x)))")["status"] == "yes"
    assert engine.run("forall(x, k : card, k >= 1 -> weight(x) <= weight(x^k))")["status"] == "yes"
    assert engine.run("forall(x, k : card, k <= weight(x) -> weight(x^k) <= weight(x))")["status"] == "yes"
    assert engine.run("forall(x, t1(x) & nondegenerate(x) -> aleph_1 <= tightness(x^aleph_1))")["status"] == "yes"
    assert engine.run("forall(x, y, weight(x + y) = max(weight(x), weight(y)))")["status"] == "yes"
    assert engine.run("forall(x, y, character(x + y) = max(character(x), character(y)))")["status"] == "yes"
    assert engine.run("forall(x, y, density(x + y) = max(density(x), density(y)))")["status"] == "yes"
    assert engine.run("exists(x, y, weight(x * y) > max(weight(x), weight(y)))")["status"] == "no"
    assert engine.run("exists(x, y, density(x * y) > max(density(x), density(y)))")["status"] == "no"
    assert engine.run("exists(x, y, character(x * y) > max(character(x), character(y)))")["status"] == "no"
    assert engine.run("forall(x, y, ~empty-space-property(x) & ~empty-space-property(y) -> weight(x * y) = max(weight(x), weight(y)))")["status"] == "yes"
    assert engine.run("forall(x, y, compact(y) -> extent(x * y) <= extent(x))")["status"] == "yes"
    assert engine.run("forall(x, y, compact(x) -> extent(x * y) <= extent(y))")["status"] == "yes"
    assert engine.run("forall(x, character(x) <= character(one-point-compactification(x)))")["status"] == "yes"

    # Declarative relational cardinal monotonicity laws
    assert engine.run("forall(x, y, embeds(open, x, y) -> pi-character(x) <= pi-character(y))")["status"] == "yes"
    assert engine.run("forall(x, y, t1(x) & surjects(x, y) -> extent(y) <= extent(x))")["status"] == "yes"
    assert engine.run("forall(x, y, surjects(closed, x, y) -> tightness(y) <= tightness(x))")["status"] == "yes"

    # Auto-discovered relational property transfers & structural operator embeddings/projections
    assert engine.run("forall(x, y, embeds(closed, x, y) & fully-t4(y) -> fully-t4(x))")["status"] == "yes"
    assert engine.run("forall(x, y, surjects(quotient, x, y) & p-space(x) -> p-space(y))")["status"] == "yes"
    assert engine.run("forall(x, y, surjects(open, x, y) & p-space(x) -> p-space(y))")["status"] == "yes"
    assert engine.run("forall(x, y, embeds(dense, x, y) & extremally-disconnected(y) -> extremally-disconnected(x))")["status"] == "yes"
    assert engine.run("forall(x, y, compact(x) & locally-connected(x) & t2(y) & surjects(x, y) -> locally-connected(y))")["status"] == "yes"
    assert engine.run("forall(x, y, embeds(open, x, y) & k2-space(y) -> k2-space(x))")["status"] == "yes"
    assert engine.run("forall(x, embeds(closed, x, attached-lines(x)))")["status"] == "yes"
    assert engine.run("forall(x, embeds(closed, x, interval-fan(x)))")["status"] == "yes"
    assert engine.run("forall(x, embeds(open, x, two-pole-extension(x)))")["status"] == "yes"
    assert engine.run("forall(x, surjects(open, countable-power(x), x))")["status"] == "yes"

    # Universal spaces: embeddings into Alexandroff/Tychonoff/Hilbert/Cantor cubes and universal surjections
    r_univ_t0 = engine.run(
        "exists(x, forall(y, (t0(y) and weight(y) < 2^aleph_0) -> y is a subspace of x))"
    )
    assert r_univ_t0["status"] == "yes"
    assert r_univ_t0["proof"]["witness_assignments"] == [["x", "(sierpinski-space)^c"]]

    r_univ_t0_compact = engine.run(
        "exists(x, compact(x) & t0(x) & weight(x) <= 2^aleph_0 & forall(y, (t0(y) and weight(y) < 2^aleph_0) -> y is a subspace of x))"
    )
    assert r_univ_t0_compact["status"] == "yes"

    r_univ_no_sc = engine.run(
        "exists(x, second-countable(x) and forall(y, (t0(y) and weight(y) <= 2^aleph_0) -> y is a subspace of x))"
    )
    assert r_univ_no_sc["status"] == "no"
    assert engine.run(
        "exists(x, weight(x) < c & forall(y, (t0(y) & weight(y) <= c) -> embeds(y, x)))"
    )["status"] == "no"
    assert engine.run(
        "exists(x, weight(x) <= aleph_0 & forall(y, (t0(y) & weight(y) <= aleph_1) -> embeds(y, x)))"
    )["status"] == "no"
    assert engine.run(
        "forall(k : card, ~exists(x, weight(x) < k & forall(y, (t0(y) & weight(y) <= k) -> embeds(y, x))))"
    )["status"] == "yes"

    r_univ_hilbert = engine.run(
        "exists(x, compact(x) & metrizable(x) & forall(y, (tychonoff-space(y) & second-countable(y)) -> embeds(y, x)))"
    )
    assert r_univ_hilbert["status"] == "yes"
    assert r_univ_hilbert["proof"]["witness_assignments"] == [["x", "hilbert-cube"]]

    assert engine.run(
        "forall(k : card, exists(x, compact(x) & t2(x) & forall(y, (tychonoff-space(y) & weight(y) <= k) -> embeds(y, x))))"
    )["status"] == "yes"
    assert engine.run(
        "exists(x, compact(x) & t2(x) & zero-dimensional(x) & forall(y, (zero-dimensional(y) & t0(y) & weight(y) <= c) -> embeds(y, x)))"
    )["status"] == "yes"
    assert engine.run(
        "exists(x, compact(x) & t2(x) & forall(y, (compact(y) & t2(y) & separable(y) & ~empty-space-property(y)) -> surjects(x, y)))"
    )["status"] == "yes"
    assert engine.run(
        "exists(x, polish(x) & forall(y, (polish(y) & ~empty-space-property(y)) -> surjects(x, y)))"
    )["status"] == "yes"
    assert engine.run(
        "forall(k : card, exists(x, forall(y, (|y| <= k & ~empty-space-property(y)) -> surjects(x, y))))"
    )["status"] == "yes"

    # Performance regressions: heavy multi-space relational, family-product, and hyperspace queries under 1s
    assert engine.run(
        "forall(x, forall(y, compact(x) & metrizable(x) & compact(y) & metrizable(y) & finite-dimensional(x) & surjects(cell-like, x, y) -> finite-dimensional(y)))",
        sweep_axioms=True,
    )["status"] == "unknown"
    assert engine.run(
        "forall(y, compact(y) & metrizable(y) & surjects(cell-like, cantor-set, y) -> dim(y) <= 1)",
        sweep_axioms=True,
    )["status"] == "unknown"
    assert engine.run(
        "exists(x, compact(x) & t2(x) & ~metrizable(x) & compact(vietoris(x)))",
        sweep_axioms=True,
    )["status"] == "unknown"
    assert engine.run(
        "forall(f : family, forall(x in f, sequentially-compact(x)) -> countably-compact(prod(f)))",
        sweep_axioms=True,
    )["status"] == "unknown"
    assert engine.run(
        "exists(x, y, connected(x) & compact(x) & weight(x) < weight(y) and x surjects onto y)",
        sweep_axioms=True,
    )["status"] == "unknown"


def test_parse_error_diagnostics(synth_engine: QueryEngine) -> None:
    with pytest.raises(ValueError) as exc1:
        synth_engine.parse("exists(x, y, x surjects y)")
    msg1 = str(exc1.value)
    assert "line 1, column 25" in msg1
    assert "found `y`" in msg1
    assert "x surjects onto y" in msg1
    assert "^" in msg1

    with pytest.raises(ValueError) as exc2:
        synth_engine.parse("exists(x, compct(x))")
    msg2 = str(exc2.value)
    assert "Did you mean `compact`" in msg2
    assert "^~~~~~" in msg2

    with pytest.raises(ValueError) as exc3:
        synth_engine.parse("exists(x, compact(z))")
    msg3 = str(exc3.value)
    assert "unknown symbol `z`" in msg3
    assert "forget to bind it" in msg3

    with pytest.raises(ValueError) as exc4:
        synth_engine.parse("exists(x, compact(x) connected(x))")
    msg4 = str(exc4.value)
    assert "Did you forget a connective" in msg4

    # Natural forms that now parse directly
    assert synth_engine.parse("exists(x, !compact(x) & |x| != 0)") == "exists(x, ~compact(x) & |x| != 0)"
    assert synth_engine.parse("assuming !ch : |omega_1| < |I|") == "assuming ~ch: |omega-one| < |unit-interval|"
    assert synth_engine.parse("exists(x, y, y is homeomorphic to x)") == "exists(x, y, y ~= x)"
    assert synth_engine.parse("exists(x, y, y is not homeomorphic to x)") == "exists(x, y, ~(y ~= x))"
    assert synth_engine.parse("exists(x, y, y ≃ x)") == "exists(x, y, y ~= x)"
    assert synth_engine.parse("exists(x, y, x is a closed subspace of y)") == "exists(x, y, x embeds closed in y)"
    assert synth_engine.parse("exists(x, y, x is a dense subset of y)") == "exists(x, y, x embeds dense in y)"
    assert synth_engine.parse("exists(x, y, y is a continuous image of x)") == "exists(x, y, y is continuous image of x)"
    assert synth_engine.parse("forall(x, compact(x) implies normal(x))") == "forall(x, (compact(x) -> normal(x)))"
    assert synth_engine.parse("forall(x, compact(x) iff normal(x))") == "forall(x, (compact(x) <-> normal(x)))"

    # Targeted diagnostics for common mistakes
    for bad, expected_substr in [
        ("exists(x, y, k : card, y = x^k)", "cannot use `=` to compare space"),
        ("exists(x, y, y == x)", "unexpected operator `==`"),
        ("exists(x, y, y ~ x)", "is homeomorphic to"),
        ("exists(x, compact(x) && connected(x))", "unexpected operator `&&`"),
        ("exists(x, compact(x) || connected(x))", "unexpected operator `||`"),
        ("forall(x, compact(x) => normal(x))", "unexpected operator `=>`"),
        ("forall(x, compact(x) <=> normal(x))", "unexpected operator `<=>`"),
        ("exists x, y. connected(x) & compact(y)", "unexpected character `.`"),
        ("exists x, y such that connected(x) & compact(y)", "such that"),
        ("exists x, connected(x)", "Use parentheses"),
        ("there exists x such that connected(x)", "unexpected `there exists`"),
        ("for all x, compact(x) -> normal(x)", "unexpected `for all`"),
        ("given CH : |omega_1| = c", "unexpected `given`"),
        ("exists(x, y, x maps onto y)", "surjects onto"),
        ("exists(x, y, x -> y)", "logical implication"),
        ("exists(x, y, k : card, y ~= x^(k+1))", "postfix `+`"),
        ("exists(x, compact(x) & )", "expected a formula"),
    ]:
        with pytest.raises(ValueError) as exc:
            synth_engine.parse(bad)
        assert expected_substr in str(exc.value), f"{bad!r} -> {exc.value}"


def _research_kb() -> dict:
    """Synthetic KB modelling the custom constructions from the 5 desiderata:
    - `decorated-bridge-bouquet(discrete-reals)` introduces 5 properties that `discrete-reals` lacks
    - `fan-test-bouquet(x)` has two incomparable minimal sufficient conditions on `x`
    """
    kb = _synthetic_kb()
    extra_props = [
        _prop("discrete", "is discrete", "is not discrete", "DiscreteTopology X"),
        _prop("fully-normal", "is fully normal", "is not fully normal", "FullyNormalSpace X"),
        _prop("dispersion-free", "is dispersion-free", "is not dispersion-free", "DispersionFree X"),
        _prop(
            "has-countable-dispersion-set",
            "has a countable dispersion set",
            "has no countable dispersion set",
            "HasCountableDispersionSet X",
        ),
        _prop("second-category", "is second category", "is not second category", "SecondCategory X"),
        _prop("perfectly-normal", "is perfectly normal", "is not perfectly normal", "PerfectlyNormalSpace X"),
        _prop("sequential", "is sequential", "is not sequential", "SequentialSpace X"),
        _prop("countable-tightness", "has countable tightness", "lacks countable tightness", "CountableTightness X"),
        _prop("scattered", "is scattered", "is not scattered", "ScatteredSpace X"),
    ]
    kb["properties"].extend(extra_props)
    kb["operators"].extend(
        [
            {
                "id": "decorated-bridge-bouquet",
                "name": "Decorated bridge bouquet",
                "arity": 1,
                "lean": "DecoratedBridgeBouquet {arg1}",
                "notation": None,
                "phrase": "the decorated bridge bouquet of {arg1}",
                "stub": False,
            },
            {
                "id": "fan-test-bouquet",
                "name": "Fan test bouquet",
                "arity": 1,
                "lean": "FanTestBouquet {arg1}",
                "notation": None,
                "phrase": "the fan test bouquet of {arg1}",
                "stub": False,
            },
        ]
    )
    kb["spaces"].extend(
        [
            {
                "id": "discrete-reals",
                "name": "Discrete reals",
                "aliases": [],
                "subject": "the discrete reals",
                "family": "discrete-spaces",
                "construction": None,
                "requires": [],
                "lean_type": "DiscreteReals",
                "lean_module": "TopologyByExample.Spaces.DiscreteReals",
                "needs_shrink": False,
                "conditions": [{"condition": "nonempty", "lean": "inferInstance"}],
                "facts": [
                    {"property": "discrete", "value": True, "lean": "inferInstance", "direct": True},
                    {"property": "countable", "value": False, "lean": "not_countable", "direct": True},
                    {"property": "connected", "value": False, "lean": "not_connected", "direct": True},
                    {"property": "biconnected", "value": False, "lean": "not_biconnected", "direct": True},
                    {"property": "dispersion-free", "value": False, "lean": "not_df", "direct": True},
                    {"property": "metrizable", "value": True, "lean": "inferInstance", "direct": True},
                ],
                "pos_props": [],
                "neg_props": [],
                "independent_cases": [],
                "cardinals": [],
            },
            {
                "id": "scattered-compact-nonmetrizable",
                "name": "Scattered compact non-metrizable space",
                "aliases": [],
                "subject": "a scattered compact non-metrizable space",
                "family": None,
                "construction": None,
                "requires": [],
                "lean_type": "ScatteredCompactNonMetrizable",
                "lean_module": "TopologyByExample.Spaces.ScatteredCompact",
                "needs_shrink": False,
                "conditions": [{"condition": "nonempty", "lean": "inferInstance"}],
                "facts": [
                    {"property": "scattered", "value": True, "lean": "inferInstance", "direct": True},
                    {"property": "compact", "value": True, "lean": "inferInstance", "direct": True},
                    {"property": "metrizable", "value": False, "lean": "not_metr", "direct": True},
                    {"property": "discrete", "value": False, "lean": "not_disc", "direct": True},
                ],
                "pos_props": [],
                "neg_props": [],
                "independent_cases": [],
                "cardinals": [],
            },
            {
                "id": "partial-target-space",
                "name": "Partial target space",
                "aliases": [],
                "subject": "the partial target space",
                "family": None,
                "construction": None,
                "requires": [],
                "lean_type": "PartialTargetSpace",
                "lean_module": None,
                "needs_shrink": False,
                "conditions": [],
                "facts": [
                    {"property": "compact", "value": True, "lean": "inferInstance", "direct": True},
                    {"property": "connected", "value": True, "lean": "inferInstance", "direct": True},
                ],
                "pos_props": [],
                "neg_props": [],
                "independent_cases": [],
                "cardinals": [],
            },
        ]
    )

    def _tr(tid: str, op: str, prem: list[tuple[str, str, bool]], concl: tuple[str, bool]) -> dict:
        lits = [{"role": r, "property": p, "positive": not v} for r, p, v in prem]
        lits.append({"role": "result", "property": concl[0], "positive": concl[1]})
        return {
            "id": tid,
            "name": tid,
            "operator": op,
            "axioms": [],
            "conditions": [],
            "clauses": [{"literals": lits, "conditions": [], "lean": "inferInstance"}],
            "lean": "inferInstance",
            "lean_modules": [],
        }

    # Transfer laws for `decorated-bridge-bouquet`: uncountable discrete arg => all 5 target properties!
    for prop_id, val in [
        ("fully-normal", True),
        ("biconnected", True),
        ("dispersion-free", True),
        ("has-countable-dispersion-set", False),
        ("second-category", True),
    ]:
        kb["transfers"].append(
            _tr(
                f"dbb-{prop_id}",
                "decorated-bridge-bouquet",
                [("arg1", "discrete", True), ("arg1", "countable", False)],
                (prop_id, val),
            )
        )

    # Transfer laws for `fan-test-bouquet`: TWO incomparable sufficient condition paths!
    # Path A: `discrete & ~countable`
    # Path B: `scattered & compact & ~metrizable`
    for prop_id, val in [
        ("perfectly-normal", True),
        ("sequential", False),
        ("countable-tightness", True),
    ]:
        kb["transfers"].append(
            _tr(
                f"ftb-a-{prop_id}",
                "fan-test-bouquet",
                [("arg1", "discrete", True), ("arg1", "countable", False)],
                (prop_id, val),
            )
        )
        kb["transfers"].append(
            _tr(
                f"ftb-b-{prop_id}",
                "fan-test-bouquet",
                [("arg1", "scattered", True), ("arg1", "compact", True), ("arg1", "metrizable", False)],
                (prop_id, val),
            )
        )

    return kb


def test_desideratum1_generic_backward_construction_search() -> None:
    """Generic transfer-driven backward construction search finds `decorated-bridge-bouquet(discrete-reals)`
    even though `discrete-reals` lacks the desired properties of the result."""
    eng = QueryEngine(json.dumps(_research_kb()))
    q = (
        "exists(x, "
        "fully-normal(x) & "
        "biconnected(x) & "
        "dispersion-free(x) & "
        "~has-countable-dispersion-set(x) & "
        "second-category(x))"
    )
    res = eng.run(q, sweep_axioms=False)
    assert res["status"] == "yes", res
    witnesses = dict(res["proof"]["witness_assignments"])
    assert witnesses["x"] == "decorated-bridge-bouquet(discrete-reals)"


def test_desideratum3_construction_argument_search_and_sufficient_conditions() -> None:
    """Argument search for `exists(x, ... op(x) ...)` plus all incomparable minimal sufficient conditions."""
    eng = QueryEngine(json.dumps(_research_kb()))
    q = (
        "exists(x, "
        "perfectly-normal(fan-test-bouquet(x)) & "
        "~sequential(fan-test-bouquet(x)) & "
        "countable-tightness(fan-test-bouquet(x)))"
    )
    res = eng.run(q, sweep_axioms=False)
    assert res["status"] == "yes", res
    witnesses = dict(res["proof"]["witness_assignments"])
    assert witnesses["x"] in {"discrete-reals", "scattered-compact-nonmetrizable"}

    report = eng.sufficient_conditions(
        "fan-test-bouquet",
        ["perfectly-normal", "~sequential", "countable-tightness"],
    )
    assert report["possible"] is True
    assert report["arity"] == 1
    req_sets = [frozenset(c["arg_requirements"].get("arg1", ())) for c in report["minimal_conditions"]]
    assert frozenset({"discrete", "~countable"}) in req_sets
    assert frozenset({"scattered", "compact", "~metrizable"}) in req_sets
    all_wits = {w[0] for c in report["minimal_conditions"] for w in c["example_witnesses"]}
    assert {"discrete-reals", "scattered-compact-nonmetrizable"} <= all_wits


def test_desideratum4_partial_matches_and_missing_obligations() -> None:
    """Partial matches rank closest spaces, compute minimal missing facts, and diagnose missing transfers."""
    eng = QueryEngine(json.dumps(_research_kb()))
    # `partial-target-space` knows `compact` & `connected`, missing `t2` and `normal`.
    # Since `compact & t2 -> normal`, minimal missing facts reduces `[t2, normal]` to `[t2]`!
    pm = eng.partial_matches(
        ["compact", "connected", "t2", "normal"],
        max_contradicted=1,
        limit=10,
        include_constructions=False,
    )
    by_recipe = {m["recipe"]: m for m in pm["matches"]}
    assert "partial-target-space" in by_recipe
    pts = by_recipe["partial-target-space"]
    assert pts["contradicted_count"] == 0
    assert pts["unknown_count"] == 2
    assert pts["consistent_with_unknowns"] is True
    assert pts["minimal_missing_facts"] == ["t2"]

    # Construction partial match diagnoses missing transfer law for an unestablished target (`metrizable`).
    pm_c = eng.partial_matches(
        ["fully-normal", "biconnected", "dispersion-free", "metrizable"],
        max_contradicted=0,
        max_unknown=2,
        include_constructions=True,
    )
    c_by_recipe = {m["recipe"]: m for m in pm_c["matches"] if m["is_construction"]}
    assert "decorated-bridge-bouquet(discrete-reals)" in c_by_recipe
    dbb = c_by_recipe["decorated-bridge-bouquet(discrete-reals)"]
    assert dbb["satisfied_count"] == 3
    assert dbb["unknown"] == ["metrizable"]
    assert any("Add transfer law for `decorated-bridge-bouquet`" in s for s in dbb["missing_transfer_suggestions"])


def test_desideratum2_and_5_profiles_batch_and_hypothetical_separation() -> None:
    """Batch recipe evaluation, profile enumeration, exclusions, and strict hypothetical coverage separation."""
    base = QueryEngine(json.dumps(_research_kb()))
    assert not base.has_hypothetical_transfers

    # Direct space_profile & batch eval_recipes_batch without parsing textual queries
    sp = base.space_profile("discrete-reals", properties=["discrete", "countable", "biconnected"])
    assert sp["true_properties"] == ["discrete"]
    assert set(sp["false_properties"]) == {"countable", "biconnected"}
    assert sp["pos_mask_hex"] == "0x1"
    assert sp["neg_mask_hex"] == "0x6"
    assert sp["uses_hypothetical"] is False

    batch = base.eval_recipes_batch(
        [
            "decorated-bridge-bouquet(discrete-reals)",
            ("fan-test-bouquet", "scattered-compact-nonmetrizable"),
            {"op": "fan-test-bouquet", "args": ["discrete-reals"]},
        ],
        properties=["fully-normal", "biconnected", "perfectly-normal", "sequential"],
    )
    assert len(batch) == 3
    assert "fully-normal" in batch[0]["true_properties"]
    assert "biconnected" in batch[0]["true_properties"]
    assert "perfectly-normal" in batch[1]["true_properties"]
    assert "sequential" in batch[1]["false_properties"]
    assert all(not item["uses_hypothetical"] for item in batch)

    # Fork with a brand-new temporary hypothetical operator not yet in content/operators/
    props = ["compact", "t2", "normal", "connected"]
    before = base.enumerate_profiles(props, max_depth=1, exclude_open_problems=True)
    assert before["hypothetical_new_count"] == 0
    assert before["hypothetical_witnessed"] == []

    hyp_laws = [
        {
            "id": "hyp-magic-compactifier",
            "operator": "magic-compactifier",
            "if": {"arg1": ["discrete", "~countable"]},
            "then": ["compact", "~t2", "~normal", "connected"],
        }
    ]
    forked = base.with_hypothetical_transfers(hyp_laws)
    assert forked.has_hypothetical_transfers
    assert not base.has_hypothetical_transfers  # base engine completely untouched

    prof_hyp = forked.eval_recipe("magic-compactifier(discrete-reals)", properties=props)
    assert prof_hyp["uses_hypothetical"] is True
    assert prof_hyp["hypothetical_laws_used"] == ["hyp-magic-compactifier"]
    assert set(prof_hyp["hypothetical_only_true"]) == {"compact", "connected"}
    assert set(prof_hyp["hypothetical_only_false"]) == {"t2", "normal"}

    after = forked.enumerate_profiles(props, max_depth=1, exclude_open_problems=True)
    # Verified coverage stays identical; the new row appears ONLY in `hypothetical_witnessed`!
    assert after["verified_witnessed_count"] == before["verified_witnessed_count"]
    assert after["hypothetical_new_count"] >= 1
    ver_masks = {w["mask_hex"] for w in after["verified_witnessed"]}
    hyp_masks = {w["mask_hex"] for w in after["hypothetical_witnessed"]}
    assert ver_masks.isdisjoint(hyp_masks)
    assert any(w["recipe"] == "magic-compactifier(discrete-reals)" and w["uses_hypothetical"] for w in after["hypothetical_witnessed"])
    # Unwitnessed masks must exclude both verified and hypothetical witnessed masks
    unwit_masks = set(after["unwitnessed_masks_hex"])
    assert unwit_masks.isdisjoint(ver_masks)
    assert unwit_masks.isdisjoint(hyp_masks)

    # Explicit mask exclusion (e.g. exclude all `~compact & t2` rows)
    excl = forked.enumerate_profiles(props, max_depth=0, exclude_masks=[(0b0010, 0b0001)])
    for mh in excl["unwitnessed_masks_hex"]:
        m = int(mh, 16)
        assert not ((m & 0b0010) == 0b0010 and (~m & 0b0001) == 0b0001)


@pytest.mark.integration
def test_real_kb_research_workflows(real_kb_engine: QueryEngine, _real_kb_prefetched) -> None:
    """End-to-end verification of all 5 desiderata on the full real Knowledge Base."""
    _base_engine = real_kb_engine
    _prefetched = _real_kb_prefetched

    class _EngineProxy:
        properties = _base_engine.properties
        operators = _base_engine.operators
        enumerate_profiles = _base_engine.enumerate_profiles
        sufficient_conditions = _base_engine.sufficient_conditions
        partial_matches = _base_engine.partial_matches
        eval_recipes_batch = _base_engine.eval_recipes_batch

        def run(self, q: str, **kw):
            key = (q, tuple(sorted(kw.items())))
            hit = _prefetched.get(key)
            return hit if hit is not None else _base_engine.run(q, **kw)

    engine = _EngineProxy()
    main_props = engine.properties(role="main")
    assert len(main_props) >= 60
    ops = engine.operators()
    assert len(ops) >= 15

    # Desideratum 2: enumerate 68-property profiles (depth=0 + DPLL unwitnessed) well under 2s
    rep = engine.enumerate_profiles(
        main_props,
        max_depth=0,
        exclude_open_problems=True,
        max_unwitnessed=5000,
        timeout_ms=3000,
    )
    assert rep["verified_witnessed_count"] > 200
    assert rep["hypothetical_new_count"] == 0
    assert rep["unwitnessed_count"] > 0

    # Desideratum 3: sufficient conditions on a real operator (`countable-power`)
    sc = engine.sufficient_conditions("countable-power", ["compact", "metrizable"])
    assert sc["possible"] is True
    assert len(sc["minimal_conditions"]) >= 1
    assert len(sc["direct_witnesses"]) >= 1

    # Desideratum 4: partial matches against an unwitnessed 68-property profile
    m = int(rep["unwitnessed_masks_hex"][0], 16)
    targets = [p if (m >> i) & 1 else f"~{p}" for i, p in enumerate(main_props)]
    pm = engine.partial_matches(targets, max_contradicted=1, limit=5)
    assert len(pm["matches"]) >= 1

    # Desideratum 5: batch evaluation of real recipes + hypothetical transfer ROI check
    sample_spaces = [w["recipe"] for w in rep["verified_witnessed"][:50]]
    batch = engine.eval_recipes_batch(
        [f"alexandroff-duplicate({s})" for s in sample_spaces],
        properties=main_props,
    )
    assert len(batch) == len(sample_spaces)
    assert all(not b["uses_hypothetical"] for b in batch)

    # Cardinal power queries (`exists(x, y, k : card, y homeomorphic to x^k)` etc.)
    assert engine.run("exists(x, y, k : card, y homeomorphic to x^k)", sweep_axioms=False)["status"] == "yes"
    assert engine.run("exists(x, y, exists(k : card, y homeomorphic to x^k))", sweep_axioms=False)["status"] == "yes"
    assert engine.run("exists(x, y, k : card, normal(x) & ~normal(y) & y homeomorphic to x^k)", sweep_axioms=False)["status"] == "yes"
    assert engine.run("exists(x, y, exists(k : card, y ~= x^k) & normal(x) & ~normal(y))", sweep_axioms=False)["status"] == "yes"
    assert engine.run("exists(x, y, k : card, ~compact(x) & compact(y) & y homeomorphic to x^k)", sweep_axioms=False)["status"] == "yes"
    assert engine.run("exists(x, y, k : card, k >= 1 & ~compact(x) & compact(y) & y homeomorphic to x^k)", sweep_axioms=False)["status"] == "no"
    assert engine.run("exists(x, y, k : card, compact(x) & ~compact(y) & y homeomorphic to x^k)", sweep_axioms=False)["status"] == "no"
    assert engine.run("forall(x, y, k : card, compact(x) & y homeomorphic to x^k -> compact(y))", sweep_axioms=False)["status"] == "yes"
    assert engine.run("forall(x, y, k : card, k >= 1 & compact(y) & y homeomorphic to x^k -> compact(x))", sweep_axioms=False)["status"] == "yes"


def test_cardinal_power_quantifiers(synth_engine: QueryEngine) -> None:
    """Explicit `k : card` power queries (`y homeomorphic to x^k`) and sort/unbound error hints."""
    with pytest.raises(ValueError) as exc1:
        synth_engine.parse("exists(x, y, y homeomorphic to x^k)")
    assert "k : card" in str(exc1.value)
    assert "Did you mean" not in str(exc1.value)

    with pytest.raises(ValueError) as exc2:
        synth_engine.parse("exists(x, y, y homeomorphic to k^k)")
    assert "both base and exponent" in str(exc2.value)
    assert "k : card" in str(exc2.value)

    with pytest.raises(ValueError) as exc3:
        synth_engine.parse("exists(x, y, k, y homeomorphic to k^k)")
    assert "variable `k` is a space, expected a cardinal" in str(exc3.value)
    assert "k : card" in str(exc3.value)
    assert "|k|" in str(exc3.value)

    with pytest.raises(ValueError) as exc4:
        synth_engine.parse("exists(x, y, k, y homeomorphic to x^k)")
    assert "variable `k` is a space, expected a cardinal" in str(exc4.value)

    with pytest.raises(ValueError) as exc5:
        synth_engine.parse("exists(x, y, k : card, y homeomorphic to k^k)")
    assert "expected a space as the base" in str(exc5.value)

    with pytest.raises(ValueError) as exc6:
        synth_engine.parse("exists(x, y, k, k >= 1 & y homeomorphic to x^k)")
    assert "cannot compare space variable `k` with `>=`" in str(exc6.value)
    assert "k : card" in str(exc6.value)

    with pytest.raises(ValueError) as exc7:
        synth_engine.parse("exists(x, n, dim(x) <= n)")
    assert "variable `n` is a space, expected a natural number" in str(exc7.value)
    assert "n : nat" in str(exc7.value)

    r1 = synth_engine.run("exists(x, y, k : card, y homeomorphic to x^k)", sweep_axioms=False)
    assert r1["status"] == "yes"
    r2 = synth_engine.run("exists(x, y, exists(k : card, y homeomorphic to x^k))", sweep_axioms=False)
    assert r2["status"] == "yes"
    r3 = synth_engine.run("forall(x, y, k : card, compact(x) & y homeomorphic to x^k -> compact(y))", sweep_axioms=False)
    assert r3["status"] == "yes"
    assert "Pi.compactSpace" in r3["proof"]["lean"]
    assert "_inv" in r3["proof"]["lean"]
    r4 = synth_engine.run("exists(x, y, k : card, compact(x) & ~compact(y) & y homeomorphic to x^k)", sweep_axioms=False)
    assert r4["status"] == "no"
    r5 = synth_engine.run("forall(x, y, k : card, k >= 1 & metrizable(y) & y homeomorphic to x^k -> metrizable(x))", sweep_axioms=False)
    assert r5["status"] == "yes"
    assert "LeftInverse.isEmbedding" in r5["proof"]["lean"]


def test_binary_transfer_lean_binders_and_cp_shorthand() -> None:
    """Binary transfers must bind `X` and `Y` (matching catalogue.py) and `cp(x)` desugars to `cp(x, R)`."""
    kb = _synthetic_kb()
    kb["spaces"].append(
        {
            "id": "real-line",
            "name": "Real line",
            "aliases": [],
            "subject": "the real line",
            "family": None,
            "construction": None,
            "requires": [],
            "lean_type": "ℝ",
            "lean_module": None,
            "needs_shrink": False,
            "conditions": [{"condition": "nonempty", "lean": "inferInstance"}],
            "facts": [],
            "pos_props": [],
            "neg_props": [],
            "independent_cases": [],
            "cardinals": [],
        }
    )
    kb["operators"].append(
        {
            "id": "pointwise-function-space",
            "name": "Pointwise function space",
            "arity": 2,
            "lean": "PointwiseFunctionSpace {arg1} {arg2}",
            "notation": None,
            "phrase": "the pointwise function space $C_p({arg1}, {arg2})$",
            "stub": False,
        }
    )
    kb["transfers"].append(
        {
            "id": "product-compact-xy",
            "name": "Product of compact spaces is compact",
            "operator": "product",
            "axioms": [],
            "rule": None,
            "rule_property": None,
            "conditions": [],
            "clauses": [
                {
                    "literals": [
                        {"role": "arg1", "property": "compact", "positive": False},
                        {"role": "arg2", "property": "compact", "positive": False},
                        {"role": "result", "property": "compact", "positive": True},
                    ],
                    "conditions": [],
                    "lean": None,
                }
            ],
            "lean": None,
            "lean_proof": "fun _ _ ↦ inferInstance (X := X) (Y := Y)",
            "lean_expr": "fun _ _ ↦ inferInstance (X := X) (Y := Y)",
            "lean_modules": [],
        }
    )
    eng = QueryEngine(json.dumps(kb))
    assert eng.parse("compact(cp(real-line))") == "compact(pointwise-function-space(real-line, real-line))"
    res = eng.run("compact(unit-interval * unit-interval)", sweep_axioms=False)
    assert res["status"] == "yes"
    lean = res["proof"]["lean"]
    assert "∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y]" in lean
    assert "(X1 : Type _)" not in lean


@pytest.mark.integration
def test_real_kb_bugfix_regressions(real_kb_engine: QueryEngine, _real_kb_prefetched) -> None:
    """Regression suite for open-problem refresh fixes: binary transfer binders, timeouts,
    product-family refutations, surjection refutations, `cp(x)` shorthand, and β(2^c) universality."""
    _base_engine = real_kb_engine

    formerly_slow = [
        "exists(x, (~(anticompact(x)) & ~(contains-beta-nat(x)) & ~(has-nontrivial-convergent-sequence(x))))",
        "exists(x, (compact(x) & ~(contains-beta-nat(x)) & ~(sequentially-compact(x))))",
        "exists(x, (~(coherent(x)) & ~(contains-beta-nat(x)) & ~(has-nontrivial-convergent-sequence(x))))",
        "exists(x, (~(contains-beta-nat(x)) & ~(has-nontrivial-convergent-sequence(x)) & ~(well-filtered(x))))",
        "exists(x, (completely-normal(x) & ~(perfectly-normal(x)) & regular(x) & separable(x)))",
        "exists(x, (core-compact(x) & unique-sequential-limits(x) & ~(locally-compact(x))))",
        "forall(x, forall(y, (((completely-regular(x) & t1(x)) & (completely-regular(y) & t1(y)) & discrete(y) & homeo(cp(cp(x)), cp(cp(y)))) -> discrete(x))))",
    ]
    _prefetched = _real_kb_prefetched

    class _EngineProxy:
        parse = _base_engine.parse

        def run(self, q: str, **kw):
            key = (q, tuple(sorted(kw.items())))
            hit = _prefetched.get(key)
            return hit if hit is not None else _base_engine.run(q, **kw)

    engine = _EngineProxy()

    # 1. Binary transfer Lean binders (`X`, `Y`, never `X1`/`X2`)
    r_wedge = engine.run(
        "exists(x, noetherian(x) & rigid(x) & ~locally-path-connected(x))",
        sweep_axioms=False,
        timeout_ms=3000,
    )
    assert r_wedge["status"] == "yes"
    assert "(X1 : Type _)" not in r_wedge["proof"]["lean"]
    assert "∀ (X : Type _) [TopologicalSpace X] (Y : Type _) [TopologicalSpace Y]" in r_wedge["proof"]["lean"]

    # 2. All 7 formerly timed-out open-problem queries complete well under 1000ms with axiom sweep!
    for q in formerly_slow:
        r = engine.run(q, sweep_axioms=True, timeout_ms=1000)
        assert r["status"] in {"yes", "no", "unknown", "independent"}

    # 3. Product-family refutations (`2 -> sorgenfrey-line`, `N -> real-line`, `aleph_1 -> real-line`)
    for prop in ("normal", "paracompact", "lindelof", "metrizable", "locally-compact"):
        r = engine.run(
            f"forall(f : family, forall(x in f, {prop}(x)) -> {prop}(prod(f)))",
            sweep_axioms=False,
        )
        assert r["status"] == "no", (prop, r["status"])
        assert "forall_const" in r["proof"]["lean"]

    # 4. Surjection counterexample search (`TBE-OP-0076`)
    r_surj = engine.run("forall(x, exists(y, lindelof(y) & surjects(y, x)))", sweep_axioms=False)
    assert r_surj["status"] == "no"
    assert dict(r_surj["proof"]["witness_assignments"])["x"] == "discrete-reals"

    # 5. Unary `cp(x)`, `omega-star` alias, and β(2^c) universal surjection
    assert engine.parse("normal(cp(real-line))") == "normal(pointwise-function-space(real-line, real-line))"
    assert engine.parse("compact(omega-star)") == "compact(stone-cech-remainder)"
    r_beta = engine.run(
        "forall(x, compact(x) & t2(x) & ~empty(x) & density(x) <= 2^c -> exists(y, compact(y) & extremally-disconnected(y) & surjects(y, x)))",
        sweep_axioms=False,
    )
    assert r_beta["status"] == "yes"
    assert "exists_continuous_surjective_ultrafilter" in r_beta["proof"]["lean"]

    # 6. Cardinal-bridge pair separation & axiom-sweep pre-filtering (`TBE-OP-1019`)
    r_1019 = engine.run(
        "exists(x, compact(x) & t2(x) & first-countable(x) & ~(density(x) = cellularity(x)))",
        sweep_axioms=True,
        timeout_ms=1000,
    )
    assert r_1019["status"] == "unknown"
    assert any(
        c["answer"] == "yes" and "binary-souslin-tree" in c["axioms"]
        for c in r_1019.get("conditional", [])
    ), r_1019.get("conditional")

    # 7. Disjunction distribution inside `exists` / `forall` avoids timeout (`TBE-OP-3773`)
    r_3773 = engine.run(
        "forall(x, ((regular(x) & t1(x) & (separable(x) & countable-dense-homogeneous(x))) -> (completely-regular(x) & t1(x))))",
        sweep_axioms=True,
        timeout_ms=1000,
    )
    assert r_3773["status"] == "unknown"

    # 8. Two-variable `exists` with `max_candidates_per_var <= 3` does not spuriously run backward construction search (`TBE-OP-1481`)
    r_1481 = engine.run(
        "forall(x, forall(y, (((completely-regular(x) & t1(x)) & compact(x) & t2(x) & dyadic(x) & (completely-regular(y) & t1(y)) & eberlein-compact(y) & embeds(cp(x), cp(y))) -> metrizable(x))))",
        sweep_axioms=True,
        timeout_ms=1000,
    )
    assert r_1481["status"] == "unknown"







def test_catalogue_profiles_follow_edited_files(tmp_path, monkeypatch) -> None:
    """The profiles extracted from the catalogue are kept between compilations, and made again
    when the catalogue, a statement or a solution is edited."""
    import os
    from pathlib import Path

    from topology_by_example import query_kb
    from topology_by_example.content import load_content

    monkeypatch.setenv("TBX_SITE_CACHE", "1")  # (the test is of what is kept)
    content = load_content(Path(__file__).parent / "fixtures" / "content")
    catalogue = tmp_path / "notes" / "open-problems-survey" / "catalogue.json"
    statements = tmp_path / "lean" / "Problems.lean"
    solutions = tmp_path / "data" / "open-problems" / "solutions"
    for d in (catalogue.parent, statements.parent, solutions):
        d.mkdir(parents=True)
    clock = iter(range(1, 100))

    def write(path, text):
        path.write_text(text, encoding="utf-8")
        t = 1_000_000_000 + next(clock)  # (a time of its own, whatever the clock's resolution)
        os.utime(path, (t, t))

    def entry(qid, line):
        return {"id": qid, "title": qid, "lean_file": "lean/Problems.lean", "lean_line": line}

    exists = "def P{} : Prop := ∃ (X : Type) (_ : TopologicalSpace X), ToyAlpha X ∧ ¬ ToyBeta X\n"
    write(statements, exists.format(1) + exists.format(2))
    write(catalogue, json.dumps({"problems": [entry("Q-1", 1), entry("Q-2", 2)]}))
    monkeypatch.setattr(query_kb, "REPO_ROOT", tmp_path)
    monkeypatch.setattr(query_kb, "_READ", {})

    def profiles():
        seen: set[str] = set()
        found = query_kb._extract_catalogue_profiles(content, query_kb._catalogue_meta(catalogue), seen)
        assert seen == {p["id"] for p in found}
        return {p["id"]: p["facts"] for p in found}

    both = {"Q-1": [["alpha", True], ["beta", False]], "Q-2": [["alpha", True], ["beta", False]]}
    assert profiles() == both
    # the statements are taken apart once for the files as they are ...
    made = query_kb._READ["shapes"][1]
    assert profiles() == both and query_kb._READ["shapes"][1] is made and len(made) == 2
    # ... and kept for the next process, by a digest of the bytes they are made from
    kept = list((tmp_path / "work" / "query_kb_cache").glob("shapes_*.json"))
    assert len(kept) == 1
    with monkeypatch.context() as m:
        m.setattr(query_kb, "_READ", {})
        m.setattr(query_kb, "_problem_shapes", None)  # (not called: the kept shapes are read)
        assert profiles() == both
        m.setenv("TBX_SITE_CACHE", "0")  # (asked to keep nothing: the statements are read)
        m.setattr(query_kb, "_READ", {})
        with pytest.raises(TypeError):
            profiles()
    # what a caller does with its copy is its own business
    found = query_kb._extract_catalogue_profiles(content, query_kb._catalogue_meta(catalogue), set())
    found[0]["facts"][0][1] = False
    found[0]["title"] = "changed"
    assert profiles() == both
    # a solution appears, changes to a half award, and goes
    write(solutions / "Q-1.yaml", "problem: Q-1\n")
    assert profiles() == {"Q-2": both["Q-2"]}
    write(solutions / "Q-1.yaml", "problem: Q-1\nside: consistent\n")
    assert profiles() == both
    (solutions / "Q-1.yaml").unlink()
    assert profiles() == both
    # a statement is edited
    write(statements, exists.format(1) + "def P2 : Prop := ∃ (X : Type) (_ : TopologicalSpace X), ToyGamma X\n")
    assert profiles() == {"Q-1": both["Q-1"], "Q-2": [["gamma", True]]}
    # the catalogue is edited
    write(catalogue, json.dumps({"problems": [entry("Q-2", 2)]}))
    assert profiles() == {"Q-2": [["gamma", True]]}
    # (one file of shapes is kept: that of the files as they are)
    assert len(list((tmp_path / "work" / "query_kb_cache").glob("shapes_*.json"))) == 1 and kept[0] not in (
        tmp_path / "work" / "query_kb_cache").iterdir()


def test_catalogue_statement_shapes() -> None:
    """The three shapes of statement a profile is read from, and what is looked up for each."""
    from topology_by_example import query_kb

    def meta(i):
        return {"id": f"Q-{i}", "title": f"Problem {i}", "domain": "d", "tier": "B"}

    bodies = {
        "Q-1": "∃ (Y : Type) (_ : TopologicalSpace Y), (CompactSpace Y) ∧ ¬ T2Space Y",
        "Q-2": "∀ (X : Type) [TopologicalSpace X] [CompactSpace X], T2Space X → Foo X ∧ Bar X → (Baz X ∨ ¬ Qux X)",
        "Q-3": "¬ (CompactSpace SomeSpace)",
        "Q-4": "∃ (X : Type) (_ : TopologicalSpace X), ∀ x : X, P x",  # (a quantifier: not read)
        "Q-5": "∀ (X : Type) [TopologicalSpace X], Foo X ∨ Bar X → Baz X",  # (a disjunction assumed)
        "Q-6": "∀ (X : Type) [TopologicalSpace X], Foo X",  # (nothing concluded from anything)
        "Q-7": "let n := 3; Foo n",
    }
    shapes = query_kb._problem_shapes({f"Q-{i}": meta(i) for i in range(1, 9)}, bodies)
    assert [(s[0], s[2]) for s in shapes] == [("Q-1", "exists"), ("Q-2", "forall"), ("Q-3", "cell")]
    assert shapes[0][3] == [("CompactSpace X", None), ("¬ T2Space X", "T2Space X")]
    assert shapes[1][3] == [("CompactSpace X", None), ("T2Space X", None), ("Foo X", None), ("Bar X", None)]
    assert shapes[1][4] == [("Baz X", None), ("¬ Qux X", "Qux X")]
    assert shapes[2][3:] == (True, "CompactSpace", "SomeSpace")
    lits = {"CompactSpace X": [("compact", True)], "T2Space X": [("t2", True)], "Foo X": [("foo", True)],
            "Bar X": [("a", True), ("b", False)], "Baz X": [("baz", True)], "Qux X": [("qux", True)],
            "¬ Qux X": [("unqux", True)]}
    found = query_kb._extract_profiles(shapes, set(), lits, {"CompactSpace": "compact"}, {"SomeSpace": "some"})
    assert [(p["id"], p["kind"], p["facts"], p["carrier"], p["counterexample"]) for p in found] == [
        ("Q-1", "existence", [["compact", True], ["t2", False]], None, False),
        # the hypotheses, and the negation of each part of the conclusion (an exact entry first)
        ("Q-2", "existence", [["compact", True], ["t2", True], ["foo", True], ["a", True], ["b", False],
                              ["baz", False], ["unqux", False]], None, True),
        ("Q-3", "cell", [["compact", False]], "some", False),
    ]
    assert found[0]["title"] == "Problem 1" and found[0]["domain"] == "d" and found[0]["tier"] == "B"
    # a problem that has a profile already; a part that is not known; one that negates two facts
    assert [p["id"] for p in query_kb._extract_profiles(shapes, {"Q-1"}, lits, {}, {})] == ["Q-2"]
    del lits["Foo X"]
    lits["T2Space X"] = [("t2", True), ("t1", True)]
    assert query_kb._extract_profiles(shapes, set(), lits, {}, {}) == []


def _shapes_agree(monkeypatch, meta) -> list:
    """The kernels and the references find the same bodies and shapes (returned) of the statements."""
    from topology_by_example import query_kb

    shapes = {}
    for reference in ("", "1"):
        monkeypatch.setenv("TBX_KB_REFERENCE", reference)
        monkeypatch.setenv("TBX_SITE_CACHE", "0")
        monkeypatch.setattr(query_kb, "_READ", {})
        shapes[reference] = query_kb._catalogue_bodies(meta), query_kb._catalogue_shapes(meta)
    assert shapes[""] == shapes["1"]
    return shapes[""][1]


def test_native_catalogue_shapes_are_the_references(tmp_path, monkeypatch) -> None:
    """Statements put together at random from the parts of the three shapes."""
    import random
    from collections import Counter

    from topology_by_example import query_kb

    pytest.importorskip("topology_by_example._query")
    monkeypatch.setattr(query_kb, "REPO_ROOT", tmp_path)
    rng = random.Random(20261222)

    def pick(*choices):
        return rng.choice(choices)

    def sloppy(text):  # now and then a character is lost, doubled or changed
        if text and rng.random() < 0.15:
            i = rng.randrange(len(text))
            text = text[:i] + pick("", text[i] * 2, *" ()[]:,X0¬∧→∨_{}.") + text[i + 1:]
        return text.replace(" ", pick(" ", " ", "  ", "\n  ", "\t"))

    def atom(v):
        return pick("", "", "¬ ", "¬", "(¬ ") + pick("(", "", "") + pick("T2Space", "Foo", f"My{v}Prop", "α₁.Bar") + pick(
            f" {v}", f" ({v} × {v})", f" {v}'", f" {v}{v} {v}", f" {v}_1", "") + pick(")", "", "")

    def statement():
        v = pick("X", "X", "Y", "α", "X₁", "Z_0", "X'")
        w = pick(v, v, v, v, v, "X", "Y")
        kind = pick("", " 0", "0", ".{0}", ".{1}", " ", "")
        if (r := rng.random()) < 0.35:
            return f"∃{pick(' ', '')}({v} : Type{kind}) (_ : TopologicalSpace {w}), " + pick(" ∧ ", "∧", " ∨ ", " ∧ ").join(
                atom(v) for _ in range(rng.randint(1, 3)))
        if r < 0.7:
            left, right = pick("[]", "[]", "()", "[)")
            return (f"∀ ({v} : Type{kind}) {left}{pick('', '', '_ : ', '_')}TopologicalSpace {w}{right}"
                    + "".join(pick(" ", "") + pick(f"[T2Space {v}]", f"[Foo {v}]", "[]", "[Foo (X]")
                              for _ in range(pick(0, 0, 1, 2)))
                    + ", " + pick(" → ", "→").join(atom(v) + pick("", "", f" ∧ {atom(v)}") for _ in range(rng.randint(1, 3)))
                    + pick("", f" ∨ {atom(v)}", " ∀ x, P x"))
        return pick("", "¬ ", "¬¬ ", "¬ (", "(", "let n := 3; ") + pick("CompactSpace", "") + pick(" SomeSpace", " (Prod A B)", "")

    (tmp_path / "A.lean").write_text("", encoding="utf-8")
    meta, lines = {}, []
    for i in range(6000):
        meta[f"Q-{rng.randrange(10**6)}"] = {"lean_file": "B.lean", "lean_line": len(lines) + pick(1, 1, 1, 1, 1, 0, 2, 3)}
        lines += (f"def P{i} : Prop :=" + pick(" ", "\n") + sloppy(statement())).split("\n") + pick([], [""], ["/-- doc -/"])
    meta |= {"no-file": {}, "missing": {"lean_file": "C.lean", "lean_line": 1}, "empty": {"lean_file": "A.lean"},
             "end": {"lean_file": "B.lean", "lean_line": len(lines) + 1},
             "past": {"lean_file": "B.lean", "lean_line": len(lines) + 100}, "first": {"lean_file": "B.lean"}}
    (tmp_path / "B.lean").write_text("\n".join(lines), encoding="utf-8")
    kinds = Counter(s[2] for s in _shapes_agree(monkeypatch, meta))
    assert min(kinds[k] for k in ("exists", "forall", "cell")) > 100
    # a file that is no text is an error, not a file without statements
    (tmp_path / "C.lean").write_bytes(b"def P : Prop := Foo \xff")
    for reference in ("", "1"):
        monkeypatch.setenv("TBX_KB_REFERENCE", reference)
        monkeypatch.setattr(query_kb, "_READ", {})
        with pytest.raises(ValueError):
            query_kb._catalogue_bodies(meta)
        with pytest.raises(ValueError):
            query_kb._catalogue_shapes(meta)


@pytest.mark.integration
def test_native_real_catalogue_shapes_are_the_references(monkeypatch) -> None:
    from topology_by_example import query_kb
    from topology_by_example.open_problems import DEFAULT_CATALOGUE_PATH

    pytest.importorskip("topology_by_example._query")
    assert len(_shapes_agree(monkeypatch, query_kb._catalogue_meta(DEFAULT_CATALOGUE_PATH))) > 5_000


def test_json_kernel_writes_what_json_writes() -> None:
    """``_query.json_dumps`` gives the text of ``json.dumps``, or declines."""
    from topology_by_example import _query
    from topology_by_example.site.build import json_script

    value = {
        "b": [1, -2, 0, 2**70, -(2**63), True, False, None, 1.5, -0.0, 1e22, 1e-7, 123456789.125, 0.1],
        "a": ("tuple", ["nested", {"z": {}, "y": [], "x": ()}]),
        "é": "caf\u00e9 \u2203 \U0001d520 \x7f \x00\x01\x1f \b\f\n\r\t \" \\ </script> <!-- & > é",
        "": "",
        "\u2203": {"k\n": "\u2028\u2029"},
    }
    for sort_keys in (False, True):
        for ensure_ascii in (False, True):
            for compact in (False, True):
                want = json.dumps(value, sort_keys=sort_keys, ensure_ascii=ensure_ascii,
                                  separators=(",", ":") if compact else None)
                assert _query.json_dumps(value, sort_keys=sort_keys, ensure_ascii=ensure_ascii,
                                         compact=compact) == want
    assert _query.json_dumps(value, sort_keys=True, ensure_ascii=False, script=True) == str(json_script(value))
    assert _query.json_dumps([]) == "[]" and _query.json_dumps("x") == '"x"' and _query.json_dumps(None) == "null"
    # what it leaves to json.dumps: keys that are not strings, numbers that are not finite,
    # strings that are not text, other types
    for other in ({1: 2}, [float("inf")], [float("nan")], ["\ud800"], [{1, 2}], [b"x"], [object()]):
        assert _query.json_dumps(other) is None


def test_module_listing_shared_directory_timestamp(tmp_path, monkeypatch) -> None:
    """Two edits during one clock tick must be visible even after the directory goes quiet."""
    import os
    import time

    from topology_by_example import content_lean

    directory = tmp_path / "TopologyByExample" / "Theorems"
    directory.mkdir(parents=True)
    first = directory / "First.lean"
    first.touch()
    stamp = directory.stat().st_mtime_ns
    monkeypatch.setattr(time, "time_ns", lambda: stamp)
    assert content_lean.hand_written_modules(tmp_path) == ["TopologyByExample.Theorems.First"]

    first.rename(directory / "Second.lean")
    os.utime(directory, ns=(stamp, stamp))
    monkeypatch.setattr(time, "time_ns", lambda: stamp + 2_000_000_000)
    assert content_lean.hand_written_modules(tmp_path) == ["TopologyByExample.Theorems.Second"]


def test_lean_index_kernel(tmp_path, monkeypatch) -> None:
    """The Rust-held index of a library tabulates what the scan of its files does, keeps each
    file's scan by its time and size, and finds the modules of an expression as the reference
    does."""
    import os

    from topology_by_example import _query, content_lean, query_kb

    lib = tmp_path / "lean"
    files = {
        "Spaces/Carrier.lean": "namespace TopologyByExample\n\ndef Carrier : Type := Nat\n"
                               "instance : TopologicalSpace Carrier := ⊥\n"
                               "theorem Carrier.compact (n : Nat)\n    (h : n = n) : True := trivial\nend TopologyByExample\n",
        "Spaces/CarrierExtra.lean": "import TopologyByExample.Spaces.Carrier\nnamespace TopologyByExample\n"
                                    "instance carrier_t2 [TopologicalSpace X] : T2Space Carrier := sorry\nend TopologyByExample\n",
        "Theorems/Sub/Deep.lean": "import TopologyByExample.Spaces.CarrierExtra\nnamespace Foo\n"
                                  "lemma bar' : 1 = 1 := rfl\ntheorem _root_.Top.level : True where\nend Foo\n",
    }
    for rel, text in files.items():
        path = lib / "TopologyByExample" / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")
        os.utime(path, (1_000_000_000, 1_000_000_000))
    modules = content_lean.hand_written_modules(lib)
    assert modules == ["TopologyByExample.Spaces.Carrier", "TopologyByExample.Spaces.CarrierExtra",
                       "TopologyByExample.Theorems.Sub.Deep"]
    # the tables, from the kernel's index and from the reference's scan
    native = content_lean._hand_written_index(lib)
    native_sigs = dict(content_lean._hand_written_decl_sigs(lib))
    with monkeypatch.context() as m:
        m.setenv("TBX_KB_REFERENCE", "1")
        m.setattr(content_lean, "_DECL_INDEX_CACHE", {})
        m.setattr(content_lean, "_DECL_SIGS_CACHE", {})
        assert content_lean.native_index(lib) is None
        reference = content_lean._hand_written_index(lib)
        assert content_lean._hand_written_decl_sigs(lib) == native_sigs
    assert native == reference
    decl_to_mods, _core, _imports, space_ext = reference
    assert space_ext == {"TopologyByExample.Spaces.Carrier": {"TopologyByExample.Spaces.CarrierExtra"}}
    assert native_sigs[("TopologyByExample.Theorems.Sub.Deep", "Top.level")] == ": True"
    assert native_sigs[("TopologyByExample.Spaces.Carrier", "TopologyByExample.Carrier.compact")] == "(n : Nat) (h : n = n) : True"
    # the modules of an expression
    index = content_lean.native_index(lib)
    resolve = query_kb._python_mod_resolver(decl_to_mods, space_ext)
    texts = ["", "TopologyByExample.Carrier.compact.trans x", "(Foo.bar' 1) ⟨Top.level, Foo.bar'⟩", "xFoo.bar'",
             "a.b Top.level.more TopologyByExample TopologyByExample.Nothing.here", "Foo.bar'x Foo.bar''",
             "TopologyByExample.carrier_t2", "x'Top.level", "Foo.bar'.Top.level", "_Top.level Top.levelx", "ℝTop.level",
             "²Top.level", "⁀Top.level", "αTop.level"]
    extras = [(), ("",), ("Mathlib.X", "TopologyByExample.Spaces.Carrier"), ("TopologyByExample.Theorems.Sub.Deep", "")]
    declined = 0
    for text in texts:
        for extra in extras:
            found = index.resolve(text, extra)
            declined += found is None
            assert found is None or found == resolve(text, extra), (text, extra)
    assert declined == 3 * len(extras)  # (a letter or digit of another script before a name)
    assert index.mods("Foo.bar'") == ["TopologyByExample.Theorems.Sub.Deep"] and index.mods("Foo") is None
    # the scans are kept by each file's time and size
    cache = tmp_path / "index.bin"
    names = list(modules)
    assert _query.LeanIndex(str(lib), names, str(cache)).scanned == 3
    assert _query.LeanIndex(str(lib), names, str(cache)).scanned == 0
    changed = lib / "TopologyByExample" / "Theorems" / "Sub" / "Deep.lean"
    changed.write_text("theorem New.one : True := trivial\n", encoding="utf-8")
    again = _query.LeanIndex(str(lib), names, str(cache))
    assert again.scanned == 1 and again.mods("New.one") == [names[2]] and again.mods("Foo.bar'") is None
    assert again.tables() == _query.LeanIndex(str(lib), names, None).tables()
    cache.write_bytes(cache.read_bytes()[:-3])  # (a file cut short is not read)
    assert _query.LeanIndex(str(lib), names, str(cache)).scanned == 3
    # the list of modules follows the directories
    (lib / "TopologyByExample" / "Theorems" / "Sub" / "More.lean").write_text("", encoding="utf-8")
    assert content_lean.hand_written_modules(lib)[-1] == "TopologyByExample.Theorems.Sub.More"
    (lib / "TopologyByExample" / "Axioms").mkdir()
    (lib / "TopologyByExample" / "Axioms" / "A.lean").write_text("", encoding="utf-8")
    assert content_lean.hand_written_modules(lib)[0] == "TopologyByExample.Axioms.A"
    changed.unlink()
    assert "TopologyByExample.Theorems.Sub.Deep" not in content_lean.hand_written_modules(lib)


def test_site_data_kernels_match_reference(tmp_path, monkeypatch) -> None:
    """The dynamic grid's data from the kernel's loop over the cells is the reference's, and its
    file's text is the reference's."""
    from topology_by_example import _query
    from topology_by_example.content import load_content
    from topology_by_example.site.build import Site, SiteConfig, Sources, json_script

    from pathlib import Path

    content = load_content(Path(__file__).parent / "fixtures" / "content")
    for drafts in (False, True):
        site = Site(content, tmp_path / f"out{drafts}", SiteConfig(drafts=drafts), Sources())
        native = site.grid_client_data()
        with monkeypatch.context() as m:
            m.setenv("TBX_KB_REFERENCE", "1")
            reference = site.grid_client_data()
        assert native == reference and all(s["c"] for s in native["spaces"])
        assert native["spaces"] or not drafts
        assert not drafts or any("e" in s for s in native["spaces"])  # (values not verified in Lean)
        for data in (native, site.search_index()):
            assert _query.json_dumps(data, sort_keys=True, ensure_ascii=False, script=True) == str(json_script(data))


@pytest.mark.integration
def test_query_data_kernels_match_reference(real_content, monkeypatch, _bg_kb_reference_check) -> None:
    """The query data of the real content, compiled with the Rust kernels (the index of the Lean
    library, the loop over each row, the writer of the JSON, the kept shapes of the catalogue's
    statements), is byte for byte what the Python reference compiles."""
    import hashlib
    import os
    from topology_by_example import content_lean, query_kb

    if _bg_kb_reference_check is not None:
        ref_msg, nat_msg = _bg_kb_reference_check()
        _, ref_digest, ref_len, _ = ref_msg.split(":")
        _, nat_digest, nat_len, nat_spaces = nat_msg.split(":")
        assert (int(ref_len), ref_digest) == (int(nat_len), nat_digest)
        assert int(nat_spaces) > 1000
        return

    if hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER") and (os.process_cpu_count() or 1) > 1:
        # Warm shared solution YAML cache once before fork so parent and child share it copy-on-write.
        from topology_by_example.open_problems import DEFAULT_SOLUTIONS_PATH, load_solutions
        if DEFAULT_SOLUTIONS_PATH.is_dir():
            load_solutions(DEFAULT_SOLUTIONS_PATH)
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            import gc
            gc.disable()
            os.close(r_fd)
            try:
                native = compile_kb_json(real_content, lean_only=False, use_cache=False)
                b = native.encode("utf-8")
                digest = hashlib.sha256(b).hexdigest()
                n_spaces = len(json.loads(native)["spaces"])
                os.write(w_fd, f"OK:{digest}:{len(b)}:{n_spaces}".encode("ascii"))
                os.close(w_fd)
                os._exit(0)
            except BaseException as exc:
                os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                os.close(w_fd)
                os._exit(1)
        os.close(w_fd)
        with monkeypatch.context() as m:
            m.setenv("TBX_KB_REFERENCE", "1")
            for module, name in ((content_lean, "_DECL_INDEX_CACHE"), (content_lean, "_DECL_SIGS_CACHE"),
                                 (query_kb, "_READ"), (query_kb, "_SIG_SCANS")):
                m.setattr(module, name, {})
            reference = compile_kb_json(real_content, lean_only=False, use_cache=False)
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        msg = b"".join(parts).decode("utf-8", errors="replace")
        assert status == 0 and msg.startswith("OK:"), msg
        _, nat_digest, nat_len, nat_spaces = msg.split(":")
        ref_b = reference.encode("utf-8")
        assert (len(ref_b), hashlib.sha256(ref_b).hexdigest()) == (int(nat_len), nat_digest)
        assert int(nat_spaces) > 1000
        return

    native = compile_kb_json(real_content, lean_only=False, use_cache=False)
    with monkeypatch.context() as m:
        m.setenv("TBX_KB_REFERENCE", "1")
        for module, name in ((content_lean, "_DECL_INDEX_CACHE"), (content_lean, "_DECL_SIGS_CACHE"),
                             (query_kb, "_READ"), (query_kb, "_SIG_SCANS")):
            m.setattr(module, name, {})
        reference = compile_kb_json(real_content, lean_only=False, use_cache=False)
    assert native.encode("utf-8") == reference.encode("utf-8")
    assert len(json.loads(native)["spaces"]) > 1000
