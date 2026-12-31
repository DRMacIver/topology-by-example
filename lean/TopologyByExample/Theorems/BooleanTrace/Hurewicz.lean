/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanTrace.Eventually
public import TopologyByExample.Theorems.HurewiczPowers
public import TopologyByExample.Theorems.LuzinBooleanCountablePower

/-!
# Consequences of eventual finite selection in powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanTrace

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

/-- Every subspace is Hurewicz. -/
theorem EventuallyFinite.subspace (h : EventuallyFinite X) (S : Set X) : Hurewicz S :=
  EventuallyFinite.hurewicz (h.of_isInducing (e := (Subtype.val : S → X)) .subtypeVal)

/-- In particular every subspace is Lindelöf. -/
theorem EventuallyFinite.hereditarilyLindelof (h : EventuallyFinite X) :
    HereditarilyLindelofSpace X :=
  ⟨fun S _ ↦ isLindelof_iff_lindelofSpace.mpr (h.subspace S).lindelof⟩

/-- The countable power is hereditarily Lindelöf if eventual finite
selection holds for all common points in each finite power. -/
theorem EventuallyFinite.countablePower (h : ∀ n, EventuallyFinite (Fin n → X)) :
    HereditarilyLindelofSpace (ℕ → X) :=
  LuzinBoolean.hereditarilyLindelof_power fun n ↦ EventuallyFinite.hereditarilyLindelof (h n)

/-- The arity-one statement does not require the tuple indexing. -/
theorem EventuallyFinite.of_power (h : ∀ n, EventuallyFinite (Fin n → X)) :
    EventuallyFinite X :=
  EventuallyFinite.of_isInducing (h 1)
    (Homeomorph.funUnique (Fin 1) X).symm.isEmbedding.isInducing

/-- Eventual finite selection in every finite power implies ω-Hurewicz. -/
theorem EventuallyFinite.omega (h : ∀ n, EventuallyFinite (Fin n → X)) : OmegaHurewicz X :=
  fun n ↦ EventuallyFinite.hurewicz (h n)

/-- Finite selection off slices and diagonals in the positive powers gives
eventual finite selection in every finite power and makes all its subspaces
Hurewicz. -/
theorem hurewicz_power_subspace (h : ∀ n, 1 ≤ n → EventuallyFiniteAway X n) (n : ℕ) :
    EventuallyFinite (Fin n → X) ∧ ∀ T : Set (Fin n → X), Hurewicz T := by
  classical
  have he : EventuallyFinite (Fin n → X) := by
    refine eventuallyFinite_power (fun m ↦ ?_) n
    rcases Nat.eq_zero_or_pos m with rfl | hm
    · intro I U _
      have aux (k) : ∃ F : Finset (I k),
          (∃ j, (default : Fin 0 → X) ∈ U k j) → ∃ i ∈ F, default ∈ U k i := by
        by_cases hk : ∃ j, (default : Fin 0 → X) ∈ U k j
        · obtain ⟨j, hj⟩ := hk
          exact ⟨{j}, fun _ ↦ ⟨j, Finset.mem_singleton_self j, hj⟩⟩
        · exact ⟨∅, fun hh ↦ (hk hh).elim⟩
      choose F hF using aux
      refine ⟨F, ∅, countable_empty, fun t _ _ hu ↦ Eventually.of_forall fun k ↦ ?_⟩
      obtain rfl := Subsingleton.elim t default
      exact hF k (hu k)
    · exact h m hm
  exact ⟨he, EventuallyFinite.subspace he⟩

end TopologyByExample.BooleanTrace
