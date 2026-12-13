/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Sparse
public import TopologyByExample.Slices.FiniteT0.WitnessCode

/-!
# Valid clauses over the projected finite T₀ coordinates

A clause over the 23 projected coordinates (`projected`) is *valid* when every finite T₀ space
satisfies one of its literals (`ClauseValid`). Every realised row satisfies every valid clause
(`ClauseValid.satisfies`), so a certificate covering the models of a list of valid clauses bounds
the number of realised rows.

A finite T₀ space carries the topology of upper sets of its specialization order, so a clause
holding for every finite partial order with the topology of upper sets is valid
(`ClauseValid.of_poset`). The lemmas `projected_*` evaluate the coordinates, so that `simp`
turns the clause into a disjunction of named properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Topology Slices.Sparse

/-- The literal `l` agrees with the space `X`: coordinate `l.1` holds exactly when `l.2` is
true. -/
def LitHolds (X : Type*) [TopologicalSpace X] (l : Literal 23) : Prop :=
  (projected l.1).holds X ↔ l.2 = true

/-- A clause over the projected coordinates holds in every finite T₀ space. -/
def ClauseValid (cl : List (Literal 23)) : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [Finite X] [T0Space X], ∃ l ∈ cl, LitHolds X l

/-- A valid clause is satisfied by every realised row. -/
theorem ClauseValid.satisfies {cl : List (Literal 23)} (h : ClauseValid cl) {r : Slices.Row 23}
    (hr : r ∈ realisedProjections) : Satisfies cl r := by
  obtain ⟨X, _, _, _, hX⟩ := hr
  obtain ⟨l, hl, hlX⟩ := h X
  refine ⟨l, hl, ?_⟩
  have := (hX l.1).symm.trans hlX
  cases h1 : r l.1 <;> cases h2 : l.2 <;> simp_all

/-- A clause holding for every finite partial order with the topology of upper sets is valid. -/
theorem ClauseValid.of_poset {cl : List (Literal 23)}
    (h : ∀ (α : Type) [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α] [Finite α],
      ∃ l ∈ cl, LitHolds α l) : ClauseValid cl := by
  intro X _ _ _
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  exact h X

/-! ### Evaluating the coordinates -/

@[simp] theorem projected_0 : projected 0 = .discrete := rfl
@[simp] theorem projected_1 : projected 1 = .indiscrete := rfl
@[simp] theorem projected_2 : projected 2 = .empty := rfl
@[simp] theorem projected_3 : projected 3 = .sizeOne := rfl
@[simp] theorem projected_4 : projected 4 = .almostDiscrete := rfl
@[simp] theorem projected_5 : projected 5 = .uniquelyHomogeneous := rfl
@[simp] theorem projected_6 : projected 6 = .rigid := rfl
@[simp] theorem projected_7 : projected 7 = .abelianHomeomorphismGroup := rfl
@[simp] theorem projected_8 : projected 8 = .normal := rfl
@[simp] theorem projected_9 : projected 9 = .completelyNormal := rfl
@[simp] theorem projected_10 : projected 10 = .semiregular := rfl
@[simp] theorem projected_11 : projected 11 = .extremallyDisconnected := rfl
@[simp] theorem projected_12 : projected 12 = .dimAtMostOne := rfl
@[simp] theorem projected_13 : projected 13 = .connected := rfl
@[simp] theorem projected_14 : projected 14 = .hereditarilyConnected := rfl
@[simp] theorem projected_15 : projected 15 = .hyperconnected := rfl
@[simp] theorem projected_16 : projected 16 = .ultraconnected := rfl
@[simp] theorem projected_17 : projected 17 = .biconnected := rfl
@[simp] theorem projected_18 : projected 18 = .hasDispersionPoint := rfl
@[simp] theorem projected_19 : projected 19 = .fixedPointProperty := rfl
@[simp] theorem projected_20 : projected 20 = .homeomorphismFixedPointProperty := rfl
@[simp] theorem projected_21 : projected 21 = .hSpace := rfl
@[simp] theorem projected_22 : projected 22 = .eulerCharacteristicZero := rfl

/-- `simp` lemmas turning a clause into a disjunction of named properties. -/
theorem exists_mem_clause_cons {X : Type*} [TopologicalSpace X] (l : Literal 23)
    (cl : List (Literal 23)) :
    (∃ m ∈ l :: cl, LitHolds X m) ↔ LitHolds X l ∨ ∃ m ∈ cl, LitHolds X m := by
  simp

theorem litHolds_true {X : Type*} [TopologicalSpace X] (i : Fin 23) :
    LitHolds X (i, true) ↔ (projected i).holds X := by
  simp [LitHolds]

theorem litHolds_false {X : Type*} [TopologicalSpace X] (i : Fin 23) :
    LitHolds X (i, false) ↔ ¬(projected i).holds X := by
  simp [LitHolds]

/-- Turn the goal `∃ l ∈ cl, LitHolds α l` for an explicit clause `cl` into the disjunction of
the named properties of its literals. -/
syntax (name := clauseSimp) "clause_simp" : tactic

macro_rules
  | `(tactic| clause_simp) => `(tactic| simp only [exists_mem_clause_cons, List.not_mem_nil,
  false_and, exists_false, or_false, litHolds_true, litHolds_false, projected_0, projected_1,
  projected_2, projected_3, projected_4, projected_5, projected_6, projected_7, projected_8,
  projected_9, projected_10, projected_11, projected_12, projected_13, projected_14, projected_15,
  projected_16, projected_17, projected_18, projected_19, projected_20, projected_21,
  projected_22, Property.holds])

end TopologyByExample.FinitePoset
