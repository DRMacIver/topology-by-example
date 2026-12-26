/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# A model of Souslin's hypothesis with `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`

Iterate the forcing with big families, Cohen forcing and the poset of countable trees which destroys
Souslin trees, each at cofinally many stages. The first forcing adds a set which no set of the
preceding model splits, so `𝔰 > ℵ₁` in the last model, and Cohen reals give `cov(ℳ) > ℵ₁`. All
three posets preserve the regions below functions, so the functions of the ground model remain
unbounded and `𝔟 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation PartitionForcing

open FilterMiller

/-- **Souslin's hypothesis with `𝔟 = ℵ₁ < 𝔰, cov(ℳ)`** is realised, with `2^ℵ₁ > 𝔠` and with
`2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_bigFamilies_cohen (power : Bool) :
    (withoutTree power false false true true true false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hκ := (FilterMiller.iterSpec M).κ_mem
  have ho := (FilterMiller.iterSpec M).κ_ord
  let C := cohenSpec M hκ ho
  have hA : Supplies (limitMix (FilterMiller.iterSpec M) C) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_limitMix supplies_isPicIn (supplies_cohen_isPicIn M _ _)
  have hAr : Supplies (limitMix (FilterMiller.iterSpec M) C) fun N Q ↦
      RowPreservingOn N.carrier Q columnRows lowerRight :=
    supplies_limitMix (supplies_fmPoset.mono fun _ _ h ↦ h ▸
        fmPoset_rowPreservingOn directedRows lowerRight_mem)
      ((supplies_cohen_rowPreserving M _ _).mono fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _))
  have hu : Supplies (FilterMiller.iterSpec M) AddsUnsplit := supplies_addsUnsplit
  refine ⟨limitMix (FilterMiller.iterSpec M) C, hA, supplies_limitMix (hu.mono fun _ _ h ↦
    h.addsReal) (supplies_cohen_addsReal M _ _), fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hs := hAll.not_splitting hCH hG hu.cofinally_limit
  have hcov := hAll.not_meagreCovering hCH hG (supplies_cohen_addsCohen M _ _).cofinally_nonlimit
  have hb : BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
    refine csIter_bounding hCH hAll.proper isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ ?_)
      (ZFSet.mem_insert _ _) hG
    by_cases he : γ ∈ evens (aleph2In M.carrier)
    · exact mix_of_mem (evens_mem hκ) hAr hγ he hK
    · exact mix_of_notMem (evens_mem hκ) ((supplies_treePoset_rowPreserving _ _).mono
        fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _)) hγ he hK
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hn := mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_false Bool.false_ne_true hs, iff_of_false Bool.false_ne_true (not_not_intro hb),
    iff_of_true rfl hd, iff_of_true rfl hcov, iff_of_true rfl hn,
    iff_of_false Bool.false_ne_true hB, iff_of_false Bool.false_ne_true hP⟩

end TopologyByExample.Forcing
