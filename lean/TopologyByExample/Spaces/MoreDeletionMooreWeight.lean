/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionWeight
public import TopologyByExample.Spaces.DeletionMooreProfile
import TopologyByExample.Theorems.SparseTwin007

/-!
# Weight of Moore's space and its countable-deletion refinement

The ambient product of circles is separable because it has at most
continuum many separable factors. Pull back a small basis before
forming the countable-deletion refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.CountableDeletion

namespace Moore

open OpenProblemFrontierSpaces OpenProblems.Solutions.MooreLSpace

/-- The original L-space has a basis of size at most the continuum. -/
theorem original_weight : WeightAtMostContinuum MooreZfcLSpace := by
  have h : #OmegaOne ≤ #(ℕ → Bool) := by
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]
    exact OrdinalCardinalities.omegaOne.le.trans aleph_one_le_continuum
  obtain ⟨e⟩ := (le_def _ _).mp h
  have : SeparableSpace (OmegaOne → UnitAddCircle) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨B, hb, hc⟩ := (CompactHausdorff.separable_regular_weightAtMostContinuum
    (X := OmegaOne → UnitAddCircle)).out
  let f := embed mooreZ (osc OmegaOne.coherentSeq lowerTrace)
  have hf : IsInducing f := isInducing_embed _ _
  exact ⟨_, hf.isTopologicalBasis hb, mk_image_le.trans hc⟩

/-- Deleting countable sets preserves the upper bound. -/
theorem refined_weight : WeightAtMostContinuum (CountableDeletion MooreZfcLSpace) :=
  weight original_weight (cardinality.le.trans aleph_one_le_continuum)

end Moore

end TopologyByExample.CountableDeletion
