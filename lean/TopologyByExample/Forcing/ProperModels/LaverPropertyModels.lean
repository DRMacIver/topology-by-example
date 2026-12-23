/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.SparseAgreement
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# The Miller and Mathias models with Souslin's hypothesis

Alternate Miller forcing or Mathias forcing with the poset of countable trees which destroys
Souslin trees. The iterands have the Laver property, so `cov(ℳ) = ℵ₁`.

With Miller forcing we get `𝔡 > ℵ₁`, and `non(ℳ) = ℵ₁` because the iterands are row preserving.
With Mathias forcing we get `𝔟, 𝔰 > ℵ₁`, and Borel's conjecture holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

/-- **Souslin's hypothesis with `non(ℳ) = cov(ℳ) = ℵ₁ < 𝔡`** is realised, with `2^ℵ₁ > 𝔠` and with
`2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_miller (power : Bool) :
    (withoutTree power true false true false false false false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  refine ⟨millerIterSpec M, hA, supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _,
    fun G hG ↦ ?_⟩
  have hn := souslinFree_meagreUniformityEqAleph1In hCH
    (supplies_miller.mono fun _ _ h ↦ h ▸ RowHitting.rowPreserving_miller) hG
  have hcov := meagreCoveringEqAleph1In_alternate_treePoset _ _ hCH hA
    supplies_miller_hasLaverProperty hG
  have hd := (allPic_souslinFree hA).not_dominating hCH hG
    supplies_miller_addsUnbounded.cofinally_left
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_true rfl hs, iff_of_false Bool.false_ne_true (not_not_intro hb),
    iff_of_true rfl hd, iff_of_false Bool.false_ne_true (not_not_intro hcov),
    iff_of_false Bool.false_ne_true (not_not_intro hn),
    iff_of_false Bool.false_ne_true hB, iff_of_false Bool.false_ne_true hP⟩

/-- **Souslin's hypothesis with Borel's conjecture and `cov(ℳ) = ℵ₁ < 𝔰, 𝔟`** is realised, with
`2^ℵ₁ > 𝔠` and with `2^ℵ₁ = 𝔠`. -/
theorem UniverseProfile.realised_noSouslin_mathias (power : Bool) :
    (withoutTree power false true true false true true false).Realised.{u} := by
  refine realised_souslinFree fun M hCH ↦ ?_
  have hA : Supplies (mathiasIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias
  refine ⟨mathiasIterSpec M, hA, supplies_mathias.mono fun _ _ h ↦ h ▸ addsReal_mathias _,
    fun G hG ↦ ?_⟩
  have hAll := allPic_souslinFree hA
  have hcov := meagreCoveringEqAleph1In_alternate_treePoset _ _ hCH hA
    supplies_mathias_hasLaverProperty hG
  have hB := borelIn_alternate_treePoset _ _ hCH hA supplies_mathias_hasLaverProperty
    supplies_mathias_addsAvoiding hG
  have hb := hAll.not_bounding hCH hG supplies_mathias_addsDominating.cofinally_left
  have hs := hAll.not_splitting hCH hG supplies_mathias_addsUnsplit.cofinally_left
  have hd := fun h ↦ hb (dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hn := fun h ↦ hb (meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In h)
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨iff_of_false Bool.false_ne_true hs, iff_of_true rfl hb, iff_of_true rfl hd,
    iff_of_false Bool.false_ne_true (not_not_intro hcov), iff_of_true rfl hn,
    iff_of_true rfl hB, iff_of_false Bool.false_ne_true hP⟩

end TopologyByExample.Forcing
