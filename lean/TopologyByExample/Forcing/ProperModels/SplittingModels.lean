/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.ProperModels.HechlerPoset
import TopologyByExample.Forcing.ProperModels.NarrowPoset
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.ProperPreservation.SplittingSteps
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Models with a small splitting number and Souslin's hypothesis

Alternate Laver forcing, Hechler forcing or the forcing with narrow sets with the poset which
destroys all Souslin trees. In each case a family of `ℵ₁` sets of natural numbers remains
splitting, so `𝔰 = ℵ₁`. For narrow sets the bounding number is also `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

/-- **Souslin's hypothesis with Borel's conjecture and `𝔰 = cov(ℳ) = ℵ₁ < 𝔟`** is realised, with
`2^ℵ₁ > 𝔠` and with `2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_laver (power : Bool) :
    (withoutTree power true true true false true true false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hA : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  refine ⟨laverIterSpec M, hA, supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _,
    fun G hG ↦ ?_⟩
  have hcov := meagreCoveringEqAleph1In_alternate_treePoset _ _ hCH hA
    supplies_laver_hasLaverProperty hG
  have hB := borelIn_alternate_treePoset _ _ hCH hA supplies_laver_hasLaverProperty
    supplies_laver_addsAvoiding hG
  have hb := (allPic_souslinFree hA).not_bounding hCH hG
    supplies_laver_addsDominating.cofinally_left
  have hs := laver_treePoset_splittingNumberEqAleph1In _ _ hCH hG
  have hd := fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hn := fun h ↦ hb (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_true rfl hs, iff_of_true rfl hb, iff_of_true rfl hd,
    iff_of_false Bool.false_ne_true (not_not_intro hcov), iff_of_true rfl hn,
    iff_of_true rfl hB, iff_of_false Bool.false_ne_true hP⟩

/-- **Souslin's hypothesis with `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`** is realised, with `2^ℵ₁ > 𝔠` and with
`2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_hechler (power : Bool) :
    (withoutTree power true true true true true false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_hechler_isPicIn M hκ ho
  refine ⟨hechlerSpec M hκ ho, hA, supplies_hechler_addsReal M hκ ho, fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hcov := hAll.not_meagreCovering hCH hG (supplies_hechler_addsCohen M hκ ho).cofinally_left
  have hb := hAll.not_bounding hCH hG (supplies_hechler_addsDominating M hκ ho).cofinally_left
  have hs := hechler_treePoset_splittingNumberEqAleph1In hκ ho hCH hG
  have hd := fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hn := fun h ↦ hb (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hcov
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_true rfl hs, iff_of_true rfl hb, iff_of_true rfl hd, iff_of_true rfl hcov,
    iff_of_true rfl hn, iff_of_false Bool.false_ne_true hB, iff_of_false Bool.false_ne_true hP⟩

/-- **Souslin's hypothesis with `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`** is realised, with `2^ℵ₁ > 𝔠` and
with `2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_narrowSets (power : Bool) :
    (withoutTree power true false true true true false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hκ : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hA := supplies_narrow_isPicIn M hκ ho
  refine ⟨narrowSpec M hκ ho, hA, supplies_narrow_addsReal M hκ ho, fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hcov := hAll.not_meagreCovering hCH hG (supplies_narrow_addsCohen M hκ ho).cofinally_left
  have hn := hAll.not_meagreUniformity hCH hG
    (supplies_narrow_makesMeagre M hκ ho).cofinally_left
  obtain ⟨hb, hs⟩ := narrow_treePoset_bounding_splitting M hκ ho hCH hG
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_true rfl hs, iff_of_false Bool.false_ne_true (not_not_intro hb),
    iff_of_true rfl hd, iff_of_true rfl hcov, iff_of_true rfl hn,
    iff_of_false Bool.false_ne_true hB, iff_of_false Bool.false_ne_true hP⟩

end TopologyByExample.Forcing
