/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.Bridge.MillerPrinciples
public import TopologyByExample.Forcing.JointProfiles.Localization
public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.JointProfiles.NoPartition
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.Miller.PPoint
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.MillerModels.Models
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.MillerModels.BigFamilyGrouping

/-!
# Miller grouping with full profiles

If an iteration over a model of CH uses a grouping poset at all limit stages, then Miller grouping
holds in the last model. Laver, Mathias and Miller forcing and the forcing with big families are
grouping, and in the models of the profiles they are used at the limit stages. The last step of each
construction, which forces with a Souslin tree or collapses the power set of `ω₁`, keeps Miller
grouping, since `𝔠 = ℵ₂`. So each of these profiles is realised together with `𝔠 = ℵ₂`, Miller
grouping, and the other principles known for the model: bounded localisation, Miller reaping, and
small `ω`-hitting subfamilies in the Laver model with a Souslin tree.

In all theorems the parameter says whether `2^ℵ₁ > 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation

section Transfer

variable {M : CTM.{u}} {A B : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}} {N : CTM.{u}}

/-- An iteration which uses a grouping poset alternately with the poset destroying Souslin trees
gives Miller grouping. -/
theorem souslinFree_millerGroupingIn (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hg : Supplies A AddsGrouping)
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    MillerGroupingIn (M.extend _ hG).carrier :=
  (allPic_souslinFree hA).millerGroupingIn hCH hg.atLimits_alternate hG

/-- An iteration which uses a grouping poset at the limit stages, another poset at the other even
stages and the poset destroying Souslin trees at odd stages gives Miller grouping. -/
theorem souslinFree_limitMix_millerGroupingIn (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hg : Supplies A AddsGrouping)
    (hG : IsGeneric (csIterPoset M (souslinFree (limitMix A B)) (ZFSet.mem_insert _ _)) G) :
    MillerGroupingIn (M.extend _ hG).carrier :=
  (allPic_souslinFree (supplies_limitMix hA hB)).millerGroupingIn hCH hg.atLimits_limitMix hG

end Transfer

variable {M : CTM.{u}}

private theorem laver_grouping : Supplies (laverIterSpec M) AddsGrouping :=
  supplies_laver.mono fun N _ h ↦ h ▸ addsGrouping_laver N

private theorem mathias_grouping : Supplies (mathiasIterSpec M) AddsGrouping :=
  supplies_mathias.mono fun N _ h ↦ h ▸ addsGrouping_mathias N

private theorem miller_grouping : Supplies (millerIterSpec M) AddsGrouping :=
  supplies_miller.mono fun N _ h ↦ h ▸ addsGrouping_miller N

private theorem bigFamilies_grouping : Supplies (FilterMiller.iterSpec M) AddsGrouping :=
  FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ addsGrouping_fmPoset N

private theorem mathias_pic : Supplies (mathiasIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_mathias.mono fun _ _ h ↦ h ▸ isPicIn_mathias

private theorem miller_preservesPPoints :
    Supplies (millerIterSpec M) PreservesPPoints :=
  supplies_miller.mono fun _ _ h ↦ h ▸ fun _ hu _ hH ↦
    PPointLimit.generates_of_decisions hu (fun _ _ h _ ht ↦ MillerPPoint.decisions hu h ht) hH

namespace UniverseProfile

/-! ### Laver forcing -/

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with a Souslin tree, `𝔠 = ℵ₂`, bounded
localisation, Miller grouping and small `ω`-hitting subfamilies. -/
theorem exists_laver_tree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier ∧ SmallHittingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_laver_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_laver hM.ch hG),
    (hN.millerGroupingIn_iff hc).mpr
      (allPic_laver.millerGroupingIn hM.ch laver_grouping.atLimits hG),
    (hN.smallHittingIn_iff hc).mpr (smallHittingIn_laver M hM.ch hG)⟩

/-- `𝔰 = cov(ℳ) = ℵ₁ < 𝔟` and Borel's conjecture, with no Souslin tree, `𝔠 = ℵ₂`, bounded
localisation and Miller grouping. -/
theorem exists_laver_noTree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_laver_noTree.{u} power
  have hA : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
    (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_laver_hasLaverProperty hG),
    (hN.millerGroupingIn_iff hc).mpr (souslinFree_millerGroupingIn hM.ch hA laver_grouping hG)⟩

/-! ### Mathias forcing -/

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with a Souslin tree, `𝔠 = ℵ₂`, bounded
localisation and Miller grouping. -/
theorem exists_mathias_tree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_tree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.boundedLocalizationIn (boundedLocalizationIn_mathias hM.ch hG),
    (hN.millerGroupingIn_iff hc).mpr
      (allPic_mathias.millerGroupingIn hM.ch mathias_grouping.atLimits hG)⟩

/-- `cov(ℳ) = ℵ₁ < 𝔰, 𝔟` and Borel's conjecture, with no Souslin tree, `𝔠 = ℵ₂`, bounded
localisation and Miller grouping. -/
theorem exists_mathias_noTree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_noTree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
    (boundedLocalizationIn_alternate_treePoset _ _ hM.ch mathias_pic
      supplies_mathias_hasLaverProperty hG), (hN.millerGroupingIn_iff hc).mpr
        (souslinFree_millerGroupingIn hM.ch mathias_pic mathias_grouping hG)⟩

/-- All of `𝔰`, `𝔟`, `cov(ℳ)`, `non(ℳ)` are larger than `ℵ₁`, with no Souslin tree, `𝔠 = ℵ₂` and
Miller grouping. -/
theorem exists_mathias_cohen_noTree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false true true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_mathias_cohen_noTree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.millerGroupingIn_iff hc).mpr
    (souslinFree_limitMix_millerGroupingIn hM.ch mathias_pic (supplies_cohen_isPicIn M _ _)
      mathias_grouping hG)⟩

/-! ### Miller forcing -/

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with no Souslin tree, `𝔠 = ℵ₂`, bounded localisation,
Miller reaping and Miller grouping. -/
theorem exists_miller_noTree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_miller_noTree.{u} power
  have hA : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
    (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_miller_hasLaverProperty hG),
    hN.millerReapingIn_iff.mpr
      (souslinFree_reaping hM.ch hA miller_preservesPPoints hG),
    (hN.millerGroupingIn_iff hc).mpr (souslinFree_millerGroupingIn hM.ch hA miller_grouping hG)⟩

/-! ### Forcing with big families -/

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with a Souslin tree, `𝔠 = ℵ₂`, Miller reaping and Miller grouping. -/
theorem exists_filterMiller_tree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_filterMiller_tree.{u} power
  have hAll : AllPic (FilterMiller.iterSpec M) := FilterMiller.supplies_isPicIn.stage
  exact ⟨N, h, hN.continuumEqAleph2In hc,
    hN.millerReapingIn_iff.mpr (FilterMiller.iter_reaping M hM.ch hG),
    (hN.millerGroupingIn_iff hc).mpr
      (hAll.millerGroupingIn hM.ch bigFamilies_grouping.atLimits hG)⟩

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with no Souslin tree, `𝔠 = ℵ₂`, Miller reaping and Miller grouping. -/
theorem exists_filterMiller_noTree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_filterMiller_noTree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.millerReapingIn_iff.mpr
    (souslinFree_reaping hM.ch FilterMiller.supplies_isPicIn
      FilterMiller.supplies_preservesPPoints hG), (hN.millerGroupingIn_iff hc).mpr
        (souslinFree_millerGroupingIn hM.ch FilterMiller.supplies_isPicIn
          bigFamilies_grouping hG)⟩

/-- `𝔟 = ℵ₁ < 𝔰, cov(ℳ), non(ℳ)`, with no Souslin tree, `𝔠 = ℵ₂` and Miller grouping. -/
theorem exists_bigFamilies_cohen_noTree_grouping (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerGroupingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_bigFamilies_cohen_noTree.{u} power
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.millerGroupingIn_iff hc).mpr
    (souslinFree_limitMix_millerGroupingIn hM.ch FilterMiller.supplies_isPicIn
      (supplies_cohen_isPicIn M _ _) bigFamilies_grouping hG)⟩

end UniverseProfile

end TopologyByExample.Forcing
