/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Separation

/-!
# Moore's L-space in a product of circles

Realize Moore's ZFC example as the range of its defining map into a power of the circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace Topology Set

namespace TopologyByExample.OpenProblemFrontierSpaces

open OpenProblems.Solutions.MooreLSpace

/-- A nonseparable hereditarily Lindelöf subspace of a power of the circle. -/
theorem exists_lSpace_in_circle_power :
    ∃ S : Set (OmegaOne → UnitAddCircle), RegularSpace S ∧ HereditarilyLindelofSpace S ∧
      ¬ SeparableSpace S ∧
      ∀ A : Set (Set S), (∀ U ∈ A, IsOpen U ∧ U.Nonempty) →
        A.PairwiseDisjoint id → A.Countable := by
  have : T2Space MooreZfcLSpace := BasicSeparation.mooreZfcLSpace_t2
  let f : MooreZfcLSpace → OmegaOne → UnitAddCircle := embed mooreZ _
  have hf : IsEmbedding f := (isInducing_embed _ _).isEmbedding
  let e := hf.toHomeomorph
  have : HereditarilyLindelofSpace (range f) :=
    (Homeomorph.hereditarilyLindelofSpace_iff e).mp mooreZfcLSpace_hereditarilyLindelof
  exact ⟨range f, inferInstance, this, fun h ↦
    mooreZfcLSpace_not_separable ((Homeomorph.separableSpace_iff e).mpr h),
    countableChainCondition_of_hereditarilyLindelofSpace⟩

end TopologyByExample.OpenProblemFrontierSpaces
