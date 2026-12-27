/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiagonalFamilies
public import TopologyByExample.Cardinals.MapMonotonicity
import Mathlib.Tactic.TypeStar

/-!
# Point and diagonal invariants of powers

On a nonempty index set the constant functions exhibit a copy of the
factor. Coordinatewise intersections give the upper bounds. In particular,
countable powers preserve all four cardinal functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {κ : Cardinal.{u}}

/-- The coordinate estimate for diagonal degree. -/
theorem diagonalDegree_power_le (I : Type) (X : Type u) [TopologicalSpace X] [T1Space X]
    (hi : lift.{u} #I ≤ κ) (hx : diagonalDegree X ≤ κ) :
    diagonalDegree (I → X) ≤ κ :=
  diagonalDegree_pi_le.{u, 0} (A := fun _ : I ↦ X)
    ((aleph0_le_diagonalDegree X).trans hx) hi fun _ ↦ hx

/-- The constant functions recover the diagonal degree of the factor as a lower bound. -/
theorem diagonalDegree_le_power (X : Type u) [TopologicalSpace X] [T1Space X]
    (I : Type) [Nonempty I] : diagonalDegree X ≤ diagonalDegree (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact diagonalDegree_le_of_injective (f := fun x _ ↦ x)
    (continuous_pi fun _ ↦ continuous_id) fun _ _ h ↦ congrFun h i

/-- Countable powers preserve diagonal degree. -/
theorem diagonalDegree_countablePower (X : Type u) [TopologicalSpace X] [T1Space X] :
    diagonalDegree (ℕ → X) = diagonalDegree X := by
  refine le_antisymm (diagonalDegree_power_le _ _ ?_ le_rfl) (diagonalDegree_le_power X ℕ)
  simpa using aleph0_le_diagonalDegree X

/-- The coordinate estimate for regular diagonal degree. -/
theorem regularDiagonalDegree_power_le (I : Type) (X : Type u) [TopologicalSpace X] [T25Space X]
    (hi : lift.{u} #I ≤ κ) (hx : regularDiagonalDegree X ≤ κ) :
    regularDiagonalDegree (I → X) ≤ κ :=
  regularDiagonalDegree_pi_le.{u, 0} (A := fun _ : I ↦ X)
    ((aleph0_le_regularDiagonalDegree X).trans hx) hi fun _ ↦ hx

/-- The constant functions give a lower bound on regular diagonal degree. -/
theorem regularDiagonalDegree_le_power (X : Type u) [TopologicalSpace X] [T25Space X]
    (I : Type) [Nonempty I] : regularDiagonalDegree X ≤ regularDiagonalDegree (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact regularDiagonalDegree_le_of_injective (f := fun x _ ↦ x)
    (continuous_pi fun _ ↦ continuous_id) fun _ _ h ↦ congrFun h i

/-- Countable powers preserve regular diagonal degree. -/
theorem regularDiagonalDegree_countablePower (X : Type u) [TopologicalSpace X] [T25Space X] :
    regularDiagonalDegree (ℕ → X) = regularDiagonalDegree X := by
  refine le_antisymm (regularDiagonalDegree_power_le _ _ ?_ le_rfl)
    (regularDiagonalDegree_le_power X ℕ)
  simpa using aleph0_le_regularDiagonalDegree X

/-- An upper bound on both closed pseudocharacter and the number of coordinates suffices. -/
theorem closedPseudocharacter_power_le (I : Type) (X : Type u) [TopologicalSpace X] [T2Space X]
    (hi : lift.{u} #I ≤ κ) (hx : closedPseudocharacter X ≤ κ) :
    closedPseudocharacter (I → X) ≤ κ :=
  closedPseudocharacter_pi_le.{u, 0} (A := fun _ : I ↦ X)
    ((aleph0_le_closedPseudocharacter X).trans hx) hi fun _ ↦ hx

/-- Closed pseudocharacter cannot decrease in a nonzero power. -/
theorem closedPseudocharacter_le_power (X : Type u) [TopologicalSpace X] [T2Space X]
    (I : Type) [Nonempty I] : closedPseudocharacter X ≤ closedPseudocharacter (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact closedPseudocharacter_le_of_injective (f := fun x _ ↦ x)
    (continuous_pi fun _ ↦ continuous_id) fun _ _ h ↦ congrFun h i

/-- Countable powers preserve closed pseudocharacter. -/
theorem closedPseudocharacter_countablePower (X : Type u) [TopologicalSpace X] [T2Space X] :
    closedPseudocharacter (ℕ → X) = closedPseudocharacter X := by
  refine le_antisymm (closedPseudocharacter_power_le _ _ ?_ le_rfl)
    (closedPseudocharacter_le_power X ℕ)
  simpa using aleph0_le_closedPseudocharacter X

/-- The coordinate estimate for ordinary pseudocharacter. -/
theorem pseudocharacter_power_le (I : Type) (X : Type u) [TopologicalSpace X] [T1Space X]
    (hi : lift.{u} #I ≤ κ) (hx : pseudocharacter X ≤ κ) :
    pseudocharacter (I → X) ≤ κ :=
  pseudocharacter_pi_le.{u, 0} (A := fun _ : I ↦ X)
    ((aleph0_le_pseudocharacter X).trans hx) hi fun _ ↦ hx

/-- The diagonal embedding gives the ordinary pseudocharacter lower bound. -/
theorem pseudocharacter_le_power (X : Type u) [TopologicalSpace X] [T1Space X]
    (I : Type) [Nonempty I] : pseudocharacter X ≤ pseudocharacter (I → X) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  exact pseudocharacter_le_of_isEmbedding (f := fun x _ ↦ x)
    (IsEmbedding.of_comp (continuous_pi fun _ ↦ continuous_id) (continuous_apply i) IsEmbedding.id)

/-- Countable powers preserve ordinary pseudocharacter. -/
theorem pseudocharacter_countablePower (X : Type u) [TopologicalSpace X] [T1Space X] :
    pseudocharacter (ℕ → X) = pseudocharacter X := by
  refine le_antisymm (pseudocharacter_power_le _ _ ?_ le_rfl) (pseudocharacter_le_power X ℕ)
  simpa using aleph0_le_pseudocharacter X

end TopologyByExample.Cardinals
