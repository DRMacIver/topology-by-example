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

end TopologyByExample.BooleanTrace
