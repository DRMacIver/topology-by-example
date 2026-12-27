/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.JointProfiles.IteratedStrongPPoint
public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.JointProfiles.StrongPPointCollapse
public import TopologyByExample.Forcing.JointProfiles.TowerSteps
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.MillerModels.GroupingModels

/-!
# Models without strong P-points and without Souslin trees

Alternate an iterand which keeps towers of length `ω₁` with the poset destroying Souslin trees, in a
countable support iteration of length `ω₂` over a model of CH. The last model has no strong P-point,
and neither has the model after collapsing the power set of `ω₁` to `ω₂`. Mathias forcing and Cohen
forcing keep towers. So the profiles of the Mathias model and of the model which mixes Mathias and
Cohen forcing are realised, without Souslin trees, by models with `𝔠 = ℵ₂` and without strong
P-points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

variable {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The Mathias iterands keep towers. -/
theorem supplies_mathias_keepsTowers : Supplies (mathiasIterSpec M) KeepsTowers :=
  supplies_mathias.mono fun N _ h ↦ h ▸ keepsTowers_mathias N

/-- The Cohen iterands keep towers. -/
theorem supplies_cohen_keepsTowers {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (cohenSpec M hκ ho) KeepsTowers :=
  (cohenBounded M).supplies hκ ho fun _ hN ↦
    keepsTowers_of_countable (cohenBounded_P hN ▸ isCountableIn_rndBinSeqs)

/-- **Alternating iterations without strong P-points.** If an iterand keeps towers, then alternating
it with the poset destroying Souslin trees over a model of CH gives a model without strong
P-points. -/
theorem noStrongPPointIn_souslinFree (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAt : Supplies A KeepsTowers)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    NoStrongPPointIn (M.extend _ hG).carrier := by
  have hAll := allPic_souslinFree hA
  have hB : Supplies (TreePoset.iterSpec M A.κ_mem A.κ_ord) KeepsTowers :=
    (supplies_treePoset_totallyProper _ _).mono fun _ _ h ↦ h.keepsTowers
  refine noStrongPPointIn_of_freeIn hG hAll hCH fun α hα T hT h hf ↦
    freeIn_csIter hAll.proper (fun γ hγ K hK ↦ ?_) hG hα hT h hf
  have he := evens_mem A.κ_mem
  by_cases hs : γ ∈ evens (aleph2In M.carrier)
  exacts [mix_of_mem he hAt hγ hs hK, mix_of_notMem he hB hγ hs hK]

namespace UniverseProfile

/-- **The Mathias model without Souslin trees.** `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with
no Souslin tree and no strong P-point, and with bounded localisation, Miller grouping and
`𝔠 = ℵ₂`. -/
theorem exists_mathias_noTree_noStrongPPoint (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoStrongPPointIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_noTree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.noStrongPPointIn hc (noStrongPPointIn_souslinFree hM.ch mathias_pic
      supplies_mathias_keepsTowers hG),
    hN.boundedLocalizationIn (boundedLocalizationIn_alternate_treePoset _ _ hM.ch mathias_pic
      supplies_mathias_hasLaverProperty hG),
    (hN.millerGroupingIn_iff hc).mpr
      (souslinFree_millerGroupingIn hM.ch mathias_pic mathias_grouping hG)⟩

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with `2^ℵ₁ = 𝔠 = ℵ₂`, without Souslin trees and
without strong P-points, together with the other principles known in the model. -/
theorem realised_mathias_noTree_noStrongPPoint :
    ∃ N : CTM.{u}, (withoutTree false false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoStrongPPointIn N.carrier ∧
      BoundedLocalizationIn N.carrier ∧ MillerGroupingIn N.carrier :=
  exists_mathias_noTree_noStrongPPoint false

/-- **Mathias and Cohen forcing without Souslin trees.** All of `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)` are
larger than `ℵ₁`, with no Souslin tree and no strong P-point, and with Miller grouping and
`𝔠 = ℵ₂`. -/
theorem exists_mathias_cohen_noTree_noStrongPPoint (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoStrongPPointIn N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_cohen_noTree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.noStrongPPointIn hc (noStrongPPointIn_souslinFree hM.ch
      (supplies_limitMix mathias_pic (supplies_cohen_isPicIn M _ _))
      (supplies_limitMix supplies_mathias_keepsTowers (supplies_cohen_keepsTowers _ _)) hG),
    (hN.millerGroupingIn_iff hc).mpr (souslinFree_limitMix_millerGroupingIn hM.ch mathias_pic
      (supplies_cohen_isPicIn M _ _) mathias_grouping hG)⟩

/-- All of `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)` are larger than `ℵ₁`, with `2^ℵ₁ = 𝔠 = ℵ₂`, without Souslin
trees and without strong P-points, together with Miller grouping. -/
theorem realised_mathias_cohen_noTree_noStrongPPoint :
    ∃ N : CTM.{u}, (withoutTree false false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ NoStrongPPointIn N.carrier ∧ MillerGroupingIn N.carrier :=
  exists_mathias_cohen_noTree_noStrongPPoint false

assert_standard_axioms NoStrongPPointIn.collapseAleph2
assert_standard_axioms keepsTowers_of_countable
assert_standard_axioms noStrongPPointIn_souslinFree
assert_standard_axioms realised_mathias_noTree_noStrongPPoint
assert_standard_axioms realised_mathias_cohen_noTree_noStrongPPoint

end UniverseProfile

end TopologyByExample.Forcing
