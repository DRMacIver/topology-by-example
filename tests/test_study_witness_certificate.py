"""Witness inventories cannot bypass canonical validation."""

import importlib.util
from pathlib import Path

import pytest
from topology_by_example.content import load_content

pytestmark = pytest.mark.integration

spec = importlib.util.spec_from_file_location(
    "study_witness_certificate",
    Path(__file__).parents[1] / "tools/study_witness_certificate.py",
)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


def inventory(pattern="1", recipe="one-point-space"):
    return {
        "properties": ["t0"],
        "rows": [{"pattern": pattern, "verified_witnesses": [recipe]}],
    }


def test_rejects_wrong_claim_and_invalid_recipe():
    with pytest.raises(ValueError, match="not verified"):
        module.render(load_content(), inventory("0"))
    with pytest.raises(ValueError):
        module.render(load_content(), inventory(recipe="sum(one-point-space)"))


def test_witness_is_reconstructed_and_audited():
    source, manifest = module.render(load_content(), inventory())
    assert len(manifest) == 1
    assert manifest[0]["pattern"] == "1"
    assert "assert_standard_axioms witness0" in source
    assert "theorem witness0" in source


def test_duplicate_patterns_rejected():
    data = inventory()
    data["rows"] *= 2
    with pytest.raises(ValueError, match="duplicate witness pattern"):
        module.render(load_content(), data)


def test_witness_selection_counts_new_proof_nodes():
    # Both recipes prove T0, but the product needs additional derived facts.
    content = load_content()
    data = inventory()
    data["rows"][0]["verified_witnesses"] = [
        "product(one-point-space, one-point-space)", "one-point-space",
    ]
    _, witnesses = module.render(content, data)
    assert witnesses[0]["recipe"] == "one-point-space"
    data["rows"][0]["verified_witnesses"].reverse()
    assert module.render(content, data)[1] == witnesses


def test_invalid_alternative_is_not_hidden_by_a_cheaper_valid_witness():
    data = inventory()
    data["rows"][0]["verified_witnesses"].append("indiscrete-pair")
    with pytest.raises(ValueError, match="not verified"):
        module.render(load_content(), data)


def test_compound_intermediate_fact_is_shared_across_shards():
    data = {
        "properties": ["t0", "connected"],
        "rows": [
            {"pattern": "10", "verified_witnesses": ["sum(one-point-space, one-point-space)"]},
            {"pattern": "00", "verified_witnesses": [
                "product(sum(one-point-space, one-point-space), indiscrete-pair)"]},
        ],
    }
    parts, _ = module.render_sharded_parts(load_content(), data, shard_count=2)
    shared = "\n".join(p.body for n, p in parts.items() if n.startswith("WitnessShared"))
    shards = [p.body for n, p in parts.items() if n.startswith("WitnessShard")]
    assert "¬(PreconnectedSpace ((Unit) ⊕ (Unit)))" in shared
    assert len(shards) == 2
    import re
    fact = re.search(r"theorem (fact[A-Z0-9]+) : ¬\(PreconnectedSpace \(\(Unit\) ⊕ \(Unit\)\)\)", shared)[1]
    assert all(f"Shared00.{fact}" in body for body in shards)


def test_contradictory_recipe_rejected(monkeypatch):
    from types import SimpleNamespace

    monkeypatch.setattr(
        module, "evaluate", lambda *args: SimpleNamespace(contradictions=["conflict"])
    )
    with pytest.raises(ValueError, match="contradictory witness"):
        module.render(load_content(), inventory())


def test_multiline_recipe_is_normalized():
    data = inventory(recipe="sum(\n one-point-space,\n one-point-space)")
    source, manifest = module.render(load_content(), data)
    assert manifest[0]["recipe"] == "sum(one-point-space, one-point-space)"
    assert "-- 1: sum(one-point-space, one-point-space)" in source


def test_row_mode_preserves_nonpalindromic_bit_order():
    data = {
        "properties": ["t0", "connected", "has-isolated-point"],
        "rows": [{"pattern": "110", "verified_witnesses": ["empty-space"]}],
    }
    source, _ = module.render(load_content(), data, include_rows=True)
    assert "fun i ↦ (3 : Nat).testBit i.val" in source
    assert "theorem existsRow0" in source
    assert "theorem lower_bound : 1 ≤ realisedRows.ncard" in source
    assert "def witnessWord (_i : Fin 1) : Nat := 3" in source
    assert "decide_eq_false_iff_not" in source


@pytest.mark.parametrize("duplicate", [False, True])
def test_recipe_rendering_leaves_canonical_content_unchanged(duplicate):
    content = load_content()
    spaces = dict(content.spaces)
    rows = dict(content._rows)
    data = inventory(recipe="sum(one-point-space, one-point-space)")
    if duplicate:
        data["rows"] *= 2
        with pytest.raises(ValueError, match="duplicate witness pattern"):
            module.render(content, data)
    else:
        module.render(content, data)
    assert content.spaces == spaces
    assert content._rows == rows


def test_witness_import_plan_survives_unrelated_catalogue_addition(monkeypatch):
    from study_import_plan import imports_from_plan, select_import_plan

    modules = ["Synthetic.A"]
    monkeypatch.setattr(module, "hand_written_modules", lambda: list(modules))
    content = load_content()
    spaces, rows = dict(content.spaces), dict(content._rows)
    parts, witnesses = module.render_parts(content, inventory(), include_rows=True)
    plan = select_import_plan(parts.non_import_source, parts.imports, module_prefix="Synthetic.Bundle")
    modules.append("Synthetic.UnrelatedConditionalSpace")
    current, current_witnesses = module.render_parts(content, inventory(), include_rows=True)
    retained = select_import_plan(current.non_import_source, current.imports,
                                 module_prefix="Synthetic.Bundle", previous_plan=plan)
    source, selected_witnesses = module.render(
        content, inventory(), include_rows=True, imports=imports_from_plan(retained))
    assert current.non_import_source == parts.non_import_source
    assert current.render() != parts.render()
    assert source == parts.render()
    assert witnesses == current_witnesses == selected_witnesses
    assert content.spaces == spaces
    assert content._rows == rows


@pytest.mark.parametrize("change_rows", [False, True])
def test_witness_body_change_refreshes_import_plan(monkeypatch, change_rows):
    from study_import_plan import imports_from_plan, select_import_plan

    modules = ["Synthetic.A"]
    monkeypatch.setattr(module, "hand_written_modules", lambda: list(modules))
    content = load_content()
    old, _ = module.render_parts(content, inventory())
    plan = select_import_plan(old.non_import_source, old.imports, module_prefix="Synthetic.Bundle")
    modules.append("Synthetic.New")
    # The row remains the same, but the selected carrier/proof or row interface changes.
    changed = inventory(recipe="one-point-space" if change_rows
                        else "sum(one-point-space, one-point-space)")
    current, _ = module.render_parts(content, changed, include_rows=change_rows)
    fresh = select_import_plan(current.non_import_source, current.imports,
                              module_prefix="Synthetic.Bundle", previous_plan=plan)
    assert fresh["body_sha256"] != plan["body_sha256"]
    assert imports_from_plan(fresh) == current.imports


def test_witness_explicit_imports_preserve_order_and_cannot_bypass_validation(monkeypatch):
    from study_import_plan import ImportSpec

    monkeypatch.setattr(module, "hand_written_modules", lambda: ["Synthetic.A"])
    imports = [ImportSpec("public meta import", "Synthetic.Provider"),
               ImportSpec("public import", "TopologyByExample.Prelude"),
               ImportSpec("import", "TopologyByExample.Crosswalk.AssertDecl"),
               ImportSpec("import all", "TopologyByExample.Slices.SparseBounds"),
               ImportSpec("import", "TopologyByExample.Slices.NatTable")]
    source, _ = module.render(load_content(), inventory(), imports=imports)
    assert "public meta import Synthetic.Provider\npublic import TopologyByExample.Prelude\n" in source
    assert "import all TopologyByExample.Slices.SparseBounds\n" in source
    assert "import Synthetic.A\n" not in source
    with pytest.raises(ValueError, match="missing required imports"):
        module.render(load_content(), inventory(), imports=[])
    with pytest.raises(ValueError, match="not verified"):
        module.render(load_content(), inventory("0"), imports=imports)


RULE_FACT = """theorem fact2 : ¬(T0Space (A)) := by
  have h5 : Nonempty (A) := inferInstance
  have h6 : (IndiscreteTopology (A)) → (T0Space (A)) → (Subsingleton (A)) := by
    clear * - h5
    let X : Type _ := A
    let : Nonempty (A) := h5
    intro h1 h2
    let : IndiscreteTopology (A) := h1
    let : T0Space (A) := h2
    exact («conditional_rule.r» (X := X) : Subsingleton (A))
  have h2 : ¬(T0Space (A)) := propLogic0 (IndiscreteTopology (A)) (Subsingleton (A)) (T0Space (A)) h6 fact0 fact1
  exact h2"""


@pytest.mark.parametrize("named", [False, True])
def test_shared_facts_become_terms(named):
    """A recognised rule step is inlined into its schema; carriers and conditions are substituted."""
    source = RULE_FACT
    if named:
        source = source.replace("(X := X)", "(X := X) (h2 := h2)")
    term = module._term_mode(source)
    binders = "_ h2" if named else "_ _"
    proof = "«conditional_rule.r» (X := (A))" + (" (h2 := h2)" if named else "")
    assert term == (
        "theorem fact2 : ¬(T0Space (A)) :=\n"
        "  have _h5 : Nonempty (A) := inferInstance\n"
        "  propLogic0 (IndiscreteTopology (A)) (Subsingleton (A)) (T0Space (A)) "
        f"(fun {binders} ↦ {proof}) fact0 fact1"
    )


def test_rule_without_binders_leaves_schema_propositions_to_unification():
    source = """theorem fact3 : ¬(P (A ⊕ B)) := by
  have h7 : ((P (A ⊕ B)) ↔ (P A) ∧ (P B)) := by
    clear * - 
    let X : Type _ := A
    let Y : Type _ := B
    exact («conditional_rule.sum» (X := X) (Y := Y) : (P (A ⊕ B)) ↔ (P A) ∧ (P B))
  have h1 : ¬(P (A ⊕ B)) := propLogic2 (P (A ⊕ B)) (P A) (P B) h7 fact2
  exact h1"""
    assert module._term_mode(source) == (
        "theorem fact3 : ¬(P (A ⊕ B)) :=\n"
        "  propLogic2 _ _ _ («conditional_rule.sum» (X := (A)) (Y := (B))) fact2"
    )


def test_premises_before_rule_leaves_binder_schema_propositions_to_unification():
    source = """theorem fact2 : ¬(T0Space (A)) := by
  have h5 : Nonempty (A) := inferInstance
  have h6 : (IndiscreteTopology (A)) → (T0Space (A)) → (Subsingleton (A)) := by
    clear * - h5
    let X : Type _ := A
    let : Nonempty (A) := h5
    intro h1 h2
    let : IndiscreteTopology (A) := h1
    let : T0Space (A) := h2
    exact («conditional_rule.r» (X := X) : Subsingleton (A))
  have h2 : ¬(T0Space (A)) := propLogic0 (IndiscreteTopology (A)) (Subsingleton (A)) (T0Space (A)) fact0 fact1 h6
  exact h2"""
    assert module._term_mode(source) == (
        "theorem fact2 : ¬(T0Space (A)) :=\n"
        "  have _h5 : Nonempty (A) := inferInstance\n"
        "  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.r» (X := (A)))"
    )


@pytest.mark.parametrize("source", [
    # An unrecognised tactic keeps the tactic proof.
    "theorem fact4 : T2Space (A) := by\n  first\n  | infer_instance\n  |\n    exact fact3",
    # An axiom bound to anything but an axiom hypothesis or a named step is not recognised.
    RULE_FACT.replace("    let X : Type _ := A\n", "    let X : Type _ := A\n    let a1 : CH := ch_proof\n"),
    # Declarations with binders other than the expected axiom context are left alone.
    RULE_FACT.replace("theorem fact2 :", "theorem fact2 (branchAxiom1 : CH) :"),
])
def test_unrecognised_facts_keep_their_tactic_proofs(source):
    assert module._term_mode(source) == source


def test_conditional_facts_become_terms_with_their_axiom_context():
    """The engine's conditional facts: axioms are substituted, `tauto` steps are kept."""
    from topology_by_example.construction_lean import term_mode_declaration

    source = """theorem fact2 (branchAxiom1 : CH) : P (A) := by
  have h3 : ¬SH := by
    classical
    tauto
  have h4 : (Q (A)) → (P (A)) := by
    clear * - branchAxiom1 h3
    let a1 : CH := branchAxiom1
    let a2 : ¬SH := h3
    let X : Type _ := A
    intro h1
    exact («conditional_rule.r» (a1 := a1) (a2 := a2) (X := X) (h1 := h1) : P (A))
  have h2 : P (A) := propLogic0 (P (A)) (Q (A)) h4 (fact1 branchAxiom1)
  exact h2"""
    assert term_mode_declaration(source, " (branchAxiom1 : CH)") == (
        "theorem fact2 (branchAxiom1 : CH) : P (A) :=\n"
        "  have h3 : ¬SH := by\n"
        "    classical\n"
        "    tauto\n"
        "  propLogic0 (P (A)) (Q (A)) (fun h1 ↦ «conditional_rule.r» (a1 := branchAxiom1) "
        "(a2 := h3) (X := (A)) (h1 := h1)) (fact1 branchAxiom1)"
    )
    # Without the matching axiom context the declaration is left alone.
    assert term_mode_declaration(source) == source


def test_family_values_keep_their_tactic_blocks_as_terms():
    source = """theorem fact1 : ¬(Subsingleton (A)) := by
  have h5 : Nontrivial (A) := inferInstance
  let : Nontrivial (A) := h5
  have h4 : ¬(Subsingleton (A)) := (by
    let X := A
    let h_nontrivial := h5
    exact (not_subsingleton X))
  exact h4"""
    assert module._term_mode(source) == """theorem fact1 : ¬(Subsingleton (A)) :=
  have h5 : Nontrivial (A) := inferInstance
  let : Nontrivial (A) := h5
  (by
    let X := A
    let h_nontrivial := h5
    exact (not_subsingleton X))"""


@pytest.mark.parametrize("m", [1, 2, 5])
def test_realised_rows_split_on_the_index_without_fin_cases(m):
    witnesses = [{"pattern": format(i, "03b")[::-1]} for i in range(m)]
    text = "\n".join(module.counting_declarations(witnesses, 3))
    assert "fin_cases" not in text
    assert text.count("Eq.subst (motive := fun j ↦ witnessRows j ∈ realisedRows)") == m
    for i in range(m):
        assert f"i = ⟨{i}, of_decide_eq_true rfl⟩).symm existsRow{i}" in text


def test_appending_rows_preserves_shard_placement():
    rows = [(str(i), recipe) for i, recipe in enumerate(
        ["a", "b", "c", "d", "d", "sum(c, d)", "b", "a", "d"]
    )]
    placement = module.partition_witness_shards(rows, 4)
    assert placement["3"] == placement["4"]
    for end in range(1, len(rows)):
        assert module.partition_witness_shards(rows[:end], 4) == {
            p: placement[p] for p, _ in rows[:end]
        }
    manifest = [{"pattern": p, "recipe": r, "proof_index": i} for i, (p, r) in enumerate(rows)]
    assert module.partition_witness_shards(manifest[::-1], 4) == placement


def test_fact_name_independent_of_proof_order():
    content = load_content()
    first = module.SharedProof(content, stable_names=True)
    second = module.SharedProof(content, stable_names=True)
    second.prove("one-point-space", "connected")
    assert first.prove("one-point-space", "t0") == second.prove("one-point-space", "t0")
