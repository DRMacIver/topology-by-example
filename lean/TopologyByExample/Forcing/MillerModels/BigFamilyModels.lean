/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.GroupingModels
public import TopologyByExample.Forcing.MillerModels.UltraApproximation
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.JointProfiles.NoPartition
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.MillerModels.BigFamilyGrouping
import TopologyByExample.Forcing.MillerModels.CollapseModels

/-!
# All of Miller's principles in the models of the forcing with big families

The iteration of the forcing with big families over a model of CH, alone or alternating with the
poset destroying Souslin trees, gives models of `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`. We show that Miller
reaping, Miller grouping and Miller approximation hold in them, together with `𝔠 = ℵ₂`, with and
without a Souslin tree and for both sizes of the power set of `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel ProperIteration

/-- **Miller's principles with a Souslin tree.** `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with a Souslin tree,
`𝔠 = ℵ₂`, Miller reaping, Miller grouping and Miller approximation. The parameter says whether
`2^ℵ₁ > 𝔠`. -/
theorem exists_filterMiller_tree_principles (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_filterMiller_tree.{u} power
  have hAll : AllPic (FilterMiller.iterSpec M) := FilterMiller.supplies_isPicIn.stage
  have hg : Supplies (FilterMiller.iterSpec M) AddsGrouping :=
    FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ addsGrouping_fmPoset N
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.millerReapingIn_iff.mpr (FilterMiller.iter_reaping M hM.ch hG),
    (hN.millerGroupingIn_iff hc).mpr (hAll.millerGroupingIn hM.ch hg.atLimits hG),
    (hN.millerApproximationIn_iff hc).mpr (millerApproximationIn_filterMiller hM.ch hG)⟩

/-- **Miller's principles without Souslin trees.** `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with no Souslin tree,
`𝔠 = ℵ₂`, Miller reaping, Miller grouping and Miller approximation. The parameter says whether
`2^ℵ₁ > 𝔠`. -/
theorem exists_filterMiller_noTree_principles (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_filterMiller_noTree.{u} power
  have hg : Supplies (FilterMiller.iterSpec M) AddsGrouping :=
    FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ addsGrouping_fmPoset N
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.millerReapingIn_iff.mpr
    (souslinFree_reaping hM.ch FilterMiller.supplies_isPicIn
      FilterMiller.supplies_preservesPPoints hG),
    (hN.millerGroupingIn_iff hc).mpr
      (souslinFree_millerGroupingIn hM.ch FilterMiller.supplies_isPicIn hg hG),
    (hN.millerApproximationIn_iff hc).mpr
      (souslinFree_millerApproximationIn_of_pPoints hM.ch FilterMiller.supplies_isPicIn
        FilterMiller.supplies_preservesPPoints supplies_fmPoset_hasUltraLaverProperty
        supplies_fmPoset_addsUltraPredictor hG)⟩

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, a Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`, with all three of Miller's
principles. -/
theorem realised_filterMiller_principles :
    ∃ N : CTM.{u}, (withTree false false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := exists_filterMiller_tree_principles false

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, a Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`, with all three of Miller's
principles. -/
theorem realised_filterMiller_power_principles :
    ∃ N : CTM.{u}, (withTree true false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := exists_filterMiller_tree_principles true

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, no Souslin tree and `2^ℵ₁ = 𝔠 = ℵ₂`, with all three of Miller's
principles. -/
theorem realised_filterMiller_noTree_principles :
    ∃ N : CTM.{u}, (withoutTree false false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := exists_filterMiller_noTree_principles false

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, no Souslin tree and `2^ℵ₁ > 𝔠 = ℵ₂`, with all three of Miller's
principles. -/
theorem realised_filterMiller_noTree_power_principles :
    ∃ N : CTM.{u}, (withoutTree true false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier ∧
      MillerApproximationIn N.carrier := exists_filterMiller_noTree_principles true

end TopologyByExample.Forcing.UniverseProfile
