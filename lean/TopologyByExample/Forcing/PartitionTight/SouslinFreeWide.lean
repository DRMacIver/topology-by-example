/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.PartitionTight.SouslinFree
import TopologyByExample.Forcing.PartitionTight.Wide
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# A partition into `ℵ₁` closed sets with Souslin's hypothesis and large `non(ℳ)`

Alternate the forcing with wide trees with the poset which destroys all Souslin trees. Both have the
one-step preservation property for lines, so a partition of Cantor space into `ℵ₁` closed sets built
from the continuum hypothesis in the ground model gives such a partition in the last model. Hence
`𝔡 = ℵ₁`. The reals of cofinally many intermediate models are meagre in the last model, so
`non(ℳ) > ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionTight PartitionForcing.Different

/-- **Souslin's hypothesis with `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)`, where Cantor space is a union
of `ℵ₁` disjoint nonempty closed sets,** is realised, with `2^ℵ₁ > 𝔠` and with `2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_partition_uniformity (power : Bool) :
    (withoutTree power true false false false true false true).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_wide_isPicIn M hκ ho
  have hw := supplies_wide_makesMeagre M hκ ho
  refine ⟨wideSpec M hκ ho, hA, hw.mono fun _ _ ↦ PartitionPromise.addsReal_of_makesMeagre,
    fun G hG ↦ ?_⟩
  obtain ⟨C, B, A, e, X, h⟩ := PartitionQSet.exists_lines hCH
  obtain ⟨Y, hY, hYJ⟩ := h.withParam (nodeCode_mem M)
  have hP := souslinFree_closedPartitionIn hA hY (supplies_wide_preservesLines M hκ ho hYJ) hG
  have hn := (allPic_souslinFree hA).not_meagreUniformity hCH hG hw.cofinally_left
  have hd : DominatingNumberEqAleph1In (M.extend _ hG).carrier :=
    not_not.mp fun hd ↦ not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd hP
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hf := Bool.false_ne_true
  exact ⟨iff_of_true rfl hs, iff_of_false hf (not_not_intro hb), iff_of_false hf (not_not_intro hd),
    iff_of_false hf (not_not_intro hcov), iff_of_true rfl hn, iff_of_false hf hB,
    iff_of_true rfl hP⟩

end TopologyByExample.Forcing
