/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.GroupingModels
public import TopologyByExample.Forcing.MillerModels.IterationApproximation
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.Miller.PPoint
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# All of Miller's principles without Souslin trees

Let Miller forcing alternate with the poset destroying Souslin trees in a countable support
iteration of length `ω₂` over a model of CH. Both posets have the Laver property, and Miller
forcing is used at the limit stages, so simultaneous approximation holds in the last model. Miller
reaping and Miller grouping hold there too, and the last step, which may collapse the power set of
`ω₁`, keeps all three principles. So the profile of the Miller model without Souslin trees is
realised together with `𝔠 = ℵ₂`, bounded localisation and all three principles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

/-- An iteration which alternates a poset adding a predictor, with the Laver property, and the
poset destroying Souslin trees gives simultaneous approximation. -/
theorem souslinFree_millerApproximationIn {M : CTM.{u}} {A : CSIterSpec M (aleph2In M.carrier)}
    {G : Set ZFSet.{u}} (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hL : Supplies A fun _ Q ↦ HasLaverProperty Q)
    (hp : Supplies A AddsPredictor)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    MillerApproximationIn (M.extend _ hG).carrier :=
  (allPic_souslinFree hA).millerApproximationIn
    (allLaver_alternate hL (supplies_treePoset_hasLaverProperty _ _)) hCH hp.atLimits_alternate hG

namespace UniverseProfile

/-- **Miller's principles without Souslin trees.** The profile of the Miller model without Souslin
trees (`𝔟 = 𝔰 = cov(ℳ) = ℵ₁ < 𝔡`) is realised with `𝔠 = ℵ₂`, bounded localisation, Miller reaping,
Miller grouping and Miller approximation. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_miller_noTree_principles (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_miller_noTree.{u} power
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  have hP : Supplies (millerIterSpec M) PreservesPPoints :=
    supplies_miller.mono fun _ _ h ↦ h ▸ fun _ hu _ hH ↦
      PPointLimit.generates_of_decisions hu (fun _ _ h _ ht ↦ MillerPPoint.decisions hu h ht) hH
  have hg : Supplies (millerIterSpec M) AddsGrouping :=
    supplies_miller.mono fun N _ h ↦ h ▸ addsGrouping_miller N
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
    (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_miller_hasLaverProperty hG),
    hN.millerReapingIn_iff.mpr (souslinFree_reaping hM.ch hA hP hG),
    (hN.millerGroupingIn_iff hc).mpr (souslinFree_millerGroupingIn hM.ch hA hg hG),
    (hN.millerApproximationIn_iff hc).mpr (souslinFree_millerApproximationIn hM.ch hA
      supplies_miller_hasLaverProperty supplies_miller_addsPredictor hG)⟩

/-- `𝔟 = 𝔰 = cov(ℳ) = ℵ₁ < 𝔡`, no Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`, with bounded localisation and
all three of Miller's principles. -/
theorem realised_miller_noTree_principles :
    ∃ N : CTM.{u}, (withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧ MillerApproximationIn N.carrier :=
  exists_miller_noTree_principles false

/-- `𝔟 = 𝔰 = cov(ℳ) = ℵ₁ < 𝔡`, no Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`, with bounded localisation and
all three of Miller's principles. -/
theorem realised_miller_noTree_power_principles :
    ∃ N : CTM.{u}, (withoutTree true true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧ MillerApproximationIn N.carrier :=
  exists_miller_noTree_principles true

end UniverseProfile

end TopologyByExample.Forcing
