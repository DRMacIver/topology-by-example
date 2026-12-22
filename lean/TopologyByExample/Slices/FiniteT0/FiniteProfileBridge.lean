/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.FiniteT0FullUpperBoundRules

/-!
# Finite T₀ clauses for property profiles

The finite-space coordinates use a singleton bit. In the general catalogue this is the
conjunction of being a subsingleton and being nonempty. The clause test below checks each
disjunction against the finite-space exclusion rules before using it under the two
ambient hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FinitePoset

variable {X : Type} [TopologicalSpace X]

/-- Coordinate three is the joint test for a subsingleton and a nonempty carrier. -/
theorem coordinate_three_iff : (coordinate 3).holds X ↔ Subsingleton X ∧ ¬ IsEmpty X := by
  change Nat.card X = 1 ↔ _
  rw [Nat.card_eq_one_iff_unique, not_isEmpty_iff]

/-- At least one of the signed coordinate assertions in the clause holds on the space. -/
def HoldsClause (X : Type) [TopologicalSpace X] (c : List (Slices.Sparse.Literal 32)) : Prop :=
  ∃ l ∈ c, ((coordinate l.1).holds X ↔ l.2 = true)

/-- Any disjunction covered by a proved rule holds on every finite T₀ space. -/
theorem holdsClause_of_coveredBy [Finite X] [T0Space X] {c : List (Slices.Sparse.Literal 32)}
    (h : coveredBy provedClauses c = true) : HoldsClause X c := by
  classical
  let r : Slices.Row 32 := fun i ↦ decide ((coordinate i).holds X)
  have hv (i : Fin 32) : (coordinate i).holds X ↔ r i = true := decide_eq_true_iff.symm
  have hr : r ∈ realisedRows := ⟨X, inferInstance, inferInstance, inferInstance, hv⟩
  obtain ⟨l, hl, he⟩ := coveredBy_sound provedClauses_sound h r hr
  exact ⟨l, hl, (hv l.1).trans (by rw [he])⟩

end TopologyByExample.FinitePoset
