/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanTrace.Single
public import TopologyByExample.Theorems.OmegaSelectionPowers
public import TopologyByExample.Theorems.LuzinBooleanCountablePower

/-!
# Consequences of single selection in powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanTrace

open CoverGames

variable {X : Type} [TopologicalSpace X]

/-- Every subspace is Rothberger. -/
theorem Single.subspace (h : Single X) (S : Set X) : Wins .point .one .sequence S :=
  Single.rothberger (h.of_isInducing (e := (Subtype.val : S → X)) .subtypeVal)

/-- In particular every subspace is Lindelöf. -/
theorem Single.hereditarilyLindelof (h : Single X) : HereditarilyLindelofSpace X :=
  ⟨fun S _ ↦ isLindelof_iff_lindelofSpace.mpr (menger_lindelof (h.subspace S).finite)⟩

/-- The countable power is hereditarily Lindelöf if single selection
holds for all common points in each finite power. -/
theorem Single.countablePower (h : ∀ n, Single (Fin n → X)) :
    HereditarilyLindelofSpace (ℕ → X) :=
  LuzinBoolean.hereditarilyLindelof_power fun n ↦ Single.hereditarilyLindelof (h n)

/-- The arity-one statement does not require the tuple indexing. -/
theorem Single.of_power (h : ∀ n, Single (Fin n → X)) : Single X :=
  Single.of_isInducing (h 1)
    (Homeomorph.funUnique (Fin 1) X).symm.isEmbedding.isInducing

/-- The finite-power statement implies ω-Rothberger selection. -/
theorem Single.omega (h : ∀ n, Single (Fin n → X)) : Wins .omega .one .sequence X :=
  omega_selection_of_fin fun n ↦ Single.rothberger (h n)

/-- Selection off slices and diagonals in the positive powers makes every
subspace of every finite power Rothberger. -/
theorem rothberger_power_subspace (h : ∀ n, 1 ≤ n → SingleAway X n) (n : ℕ)
    (T : Set (Fin n → X)) : Wins .point .one .sequence T := by
  refine Single.subspace (single_power (fun m ↦ ?_) n) T
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · intro I hi U _
    have aux (k) : ∃ i : I k,
        (∃ j, (default : Fin 0 → X) ∈ U k j) → default ∈ U k i := by
      by_cases hk : ∃ j, (default : Fin 0 → X) ∈ U k j
      · exact ⟨hk.choose, fun _ ↦ hk.choose_spec⟩
      · exact ⟨Classical.arbitrary _, fun hh ↦ (hk hh).elim⟩
    choose f hf using aux
    refine ⟨f, ∅, countable_empty, fun t _ _ hu ↦ ⟨0, ?_⟩⟩
    obtain rfl := Subsingleton.elim t default
    exact hf 0 (hu 0)
  · exact h m hm

end TopologyByExample.BooleanTrace
