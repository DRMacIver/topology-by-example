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

end TopologyByExample.BooleanTrace
