"""Produce one checked table of recipe data for a whole study."""

from recipe_library import lookup
from study_generated_lean import GENERATED_STYLE, scoped_heartbeats
from study_witness_certificate import (
    _study_row_defs,
    counting_declarations,
    _GENERATED_LINTERS,
    _PREAMBLE,
    _REQUIRED_IMPORTS,
)
from study_import_plan import SourceParts, ImportSpec


def dag(rows):
    """Share construction subtrees across all the roots of one axiom context."""
    nodes = {}

    def visit(t):
        if isinstance(t, int):
            node = (t,)
        else:
            op, left, *right, steps = t
            x = visit(left)
            y = visit(right[0]) if right else x
            node = (op, x, y, *steps)
        return nodes.setdefault(node, len(nodes))

    roots = [visit(t) for t, _ in rows]
    return [[w for _, w in rows], roots, *nodes]


def render(c, s, atoms, table, prefix):
    from study_data import encoded, digest
    from topology_by_example.construction_lean import _application, _binders

    rows, groups = table
    n, m = len(s.properties), len(rows)
    ordered = sorted(rows, key=lambda item: item[1])
    if not m or len({w for _, w in ordered}) != m:
        raise ValueError("recipe rows must be nonempty and distinct")
    data = encoded([dag(ordered), *(dag(values) for _, _, _, values in groups)])
    path = f"StudyData/{s.id}.json"
    lines = [
        f"-- {path} sha256 {digest(data)}",
        *_study_row_defs(c, s.properties, ambient=s.ambient),
    ]

    def recipes(group, count):
        doc = (
            "Conditional construction programs."
            if group
            else "Programs in the same order as the words."
        )
        return f"""/-- {doc} -/
def programs : Sparse.Projection.Table Term :=
  read_recipes% "{path}" {group} {count}
/-- The construction at each position in this table. -/
def recipe (i : Fin {count}) : Term := programs.get i.val"""

    lines.append(recipes(0, m))
    signs = [
        f"(if v then {atoms.index([p, True])} else {atoms.index([p, False])})"
        for p in s.properties
    ]
    ambient = [atoms.index([p, True]) for p in s.ambient]
    lines.append(
        f"/-- Map a column and truth value to a signed fact index. -/\ndef sign ({'i' if n > 1 else '_i'} : Fin {n}) (v : Bool) : Nat := {lookup(signs, 'i.val')}"
    )
    checks = [
        f"""/-- Interpret the study columns on small spaces. -/
def properties (i : Fin {n}) : SpaceProperty.{{0}} := ⟨fun X _ ↦ studyProperty X i⟩

theorem binding (x : TopCat.{{0}}) (i : Fin {n}) (b : Bool) :
    meaning x (sign i b) → ((properties i).Holds x ↔ b = true) := by
  fin_cases i <;> cases b <;> intro h
  all_goals first | exact iff_of_false h (by decide) | exact iff_of_true h rfl

/-- Check the ambient hypotheses and all signed columns for this row. -/
def ok (i : Fin {m}) : Bool :=
  check library.tables {ambient} sign (recipe i) (witnessRows i)

private theorem checked : ∀ i, ok i = true := by decide +kernel

theorem profile (i : Fin {m}) :
    library.model.Agrees ((recipe i).space library.model) {ambient} ∧
    Realises properties ((recipe i).space library.model) (witnessRows i) :=
  check_sound library.valid {ambient} sign properties binding (recipe i) (witnessRows i) (checked i)

theorem realises (i : Fin {m}) :
    studyRow ((recipe i).space library.model) = witnessRows i := by
  classical
  funext j
  exact Bool.eq_iff_iff.mpr (decide_eq_true_iff.trans ((profile i).2 j))

theorem witnessRows_realised (i : Fin {m}) : witnessRows i ∈ realisedRows :=
  ⟨(recipe i).space library.model, inferInstance,"""
    ]
    if ambient:
        fields = [f"(profile i).1 {i} (by decide)" for i in ambient]
        checks.append(
            "    "
            + (fields[0] if len(fields) == 1 else "⟨" + ", ".join(fields) + "⟩")
            + ","
        )
    checks.append("    realises i⟩")
    proof = "\n".join(checks)
    witnesses = [{"pattern": format(w, f"0{n}b")[::-1]} for _, w in ordered]
    lines.extend(
        counting_declarations(
            witnesses,
            n,
            ambient=s.ambient,
            table_proof=proof.splitlines(),
            table_source=f'read_words% "{path}" 0 {m}',
        )
    )
    for group, (idx, size, ax, values) in enumerate(groups, 1):
        # Forget the axiom proofs before kernel evaluation. Every projection
        # of Seed.facts reduces to closed data, even on a dependent carrier.
        reduce = ["Library.tables", f"Branch{idx}.models"]
        if size:
            reduce.extend(
                [
                    "apply_ite Seed.facts",
                    *(f"Branch{idx}.seed{i}" for i in range(size)),
                    "Seed.derive",
                ]
            )
        count = len(values)
        args = _binders(c, ax)
        lib = _application(f"Branch{idx}.models", ax)
        checked = _application("checked", ax)
        lines.append(f"""
namespace Conditional{group}
{recipes(group, count)}
/-- Signed rows in the order of the recipes under these assumptions. -/
def words : NatTable := read_words% "{path}" {group} {count}
/-- Interpret each word in the same property order as the unconditional witnesses. -/
def row (i : Fin {count}) (j : Fin {n}) := (words.get i.val).testBit j.val
private theorem checked{args} : ∀ i : Fin {count},
    check {lib}.tables {ambient} sign (recipe i) (row i) = true := by
  simp only [{", ".join(reduce)}]
  decide +kernel
theorem profile{args} (i : Fin {count}) :
    {lib}.model.Agrees ((recipe i).space {lib}.model) {ambient} ∧
    Realises properties ((recipe i).space {lib}.model) (row i) :=
  check_sound {lib}.valid {ambient} sign properties binding (recipe i) (row i) ({checked} i)
assert_standard_axioms profile
end Conditional{group}""")
    imports = [
        *_REQUIRED_IMPORTS,
        "TopologyByExample.Slices.ReadRecipes",
        "TopologyByExample.Generated.Recipes.Library",
    ]

    body = (
        """
/-!
# Certified recipe data and lower bound

Generated by tools/recipe_rows.py. Each row supplies only a construction and rule indices.
The generator was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
"""
        + GENERATED_STYLE
        + _GENERATED_LINTERS
        + f"""
open TopologyByExample.Slices TopologyByExample.Slices.Recipe TopologyByExample.Generated.Recipes
open Set Filter Topology Cardinal
set_option maxRecDepth 20000
@[expose] public section
noncomputable section
namespace {prefix}.Witnesses
"""
    )
    body += (
        scoped_heartbeats("\n".join(lines).replace(" := \n", " :=\n"))
        + f"\nend {prefix}.Witnesses\n"
    )
    return SourceParts(
        _PREAMBLE + "module\n",
        tuple(ImportSpec("public import", i) for i in imports),
        body,
    ).render(), data
