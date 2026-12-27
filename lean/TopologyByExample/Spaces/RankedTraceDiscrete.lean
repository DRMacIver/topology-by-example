/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceSamples
public import TopologyByExample.Spaces.RankedTraceCofinal

/-!
# Discrete analytic traces

Imposing the discrete topology on the trace gives a closed discrete set of full size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

open Cardinal

/-- The set of branches with the discrete topology. -/
structure Separated where
  /-- Underlying branch. -/
  val : Branch

instance : TopologicalSpace Separated := ⊥
instance : DiscreteTopology Separated := ⟨rfl⟩

/-- Forget the discrete topology. -/
def original : Separated ≃ Branch :=
  ⟨Separated.val, Separated.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

theorem uncountable {X : Type} (r : X ≃ Branch) : Uncountable X :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans_eq ((mk_congr r).trans branch_card).symm)

theorem discrete_copy [DiscreteTopology X] (hr : Continuous r) :
    ∃ A : Set (Space r), IsClosed A ∧ IsDiscrete A ∧ 𝔠 ≤ #A := by
  have he := closed_embedding hr Motion.unit
  refine ⟨range (embed r Motion.unit), he.isClosed_range,
    he.isEmbedding.isInducing.isDiscrete_range, ?_⟩
  rw [mk_range_eq _ he.injective, mk_congr r, branch_card]

theorem discrete_no_lindelof [DiscreteTopology X] (r : X ≃ Branch) :
    ¬ LindelofSpace X :=
  fun _ ↦ (uncountable r).not_countable countable_of_Lindelof_of_discrete

theorem discrete_no_separable [DiscreteTopology X] (r : X ≃ Branch) :
    ¬ SeparableSpace X :=
  fun h ↦ (uncountable r).not_countable (separableSpace_iff_countable.mp h)

end TopologyByExample.RankedTrace
