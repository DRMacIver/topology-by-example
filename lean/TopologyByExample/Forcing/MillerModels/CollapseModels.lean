/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.MillerModels.Collapse
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.Bridge.BorelIn
import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.FilterMiller.SouslinFree.PPoints
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.PPoint
import TopologyByExample.Forcing.MillerModels.Souslin
import TopologyByExample.Forcing.MillerModels.SouslinHitting
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Miller reaping with full profiles, after a collapse

The last step of the constructions of universes forces with a Souslin tree or collapses the power
set of `ω₁` to `ω₂`. When `𝔠 = ℵ₂` it changes none of Miller's three principles, nor the existence
of small `ω`-hitting subfamilies. So Miller reaping holds with the full profile in the models given
by the forcing with big families, with a Souslin tree and without one, for both values of
`2^ℵ₁ = 𝔠`. It also holds in the Miller models without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile

namespace LastStep

variable {W N : CTM.{u}}

/-- The last step does not change Miller reaping. -/
theorem millerReapingIn_iff (h : LastStep W N) :
    MillerReapingIn N.carrier ↔ MillerReapingIn W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_millerReapingIn_iff W hS hT hG
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).millerReapingIn_iff

/-- If `𝔠 = ℵ₂`, the last step does not change Miller grouping. -/
theorem millerGroupingIn_iff (h : LastStep W N) (hc : ContinuumEqAleph2In W.carrier) :
    MillerGroupingIn N.carrier ↔ MillerGroupingIn W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_millerGroupingIn_iff W hS hT hG
  | collapse hG => exact collapseAleph2_millerGroupingIn_iff W _ hG hc

/-- If `𝔠 = ℵ₂`, the last step does not change Miller approximation. -/
theorem millerApproximationIn_iff (h : LastStep W N) (hc : ContinuumEqAleph2In W.carrier) :
    MillerApproximationIn N.carrier ↔ MillerApproximationIn W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_millerApproximationIn_iff W hS hT hG
  | collapse hG => exact collapseAleph2_millerApproximationIn_iff W _ hG hc

/-- If `𝔠 = ℵ₂`, the last step does not change whether every `ω`-hitting family has a small
`ω`-hitting subfamily. -/
theorem smallHittingIn_iff (h : LastStep W N) (hc : ContinuumEqAleph2In W.carrier) :
    SmallHittingIn N.carrier ↔ SmallHittingIn W.carrier := by
  cases h with
  | refl => rfl
  | souslinTree hS hT hG => exact souslinTree_smallHittingIn_iff W hS hT hG
  | collapse hG => exact collapseAleph2_smallHittingIn_iff W _ hG hc

end LastStep

/-- The invariants of a model with `𝔰 > ℵ₁` in which Miller reaping holds. -/
private theorem InvariantValues.of_reaping {N : Set ZFSet.{u}} [TransitiveModel N]
    (hs : ¬ SplittingNumberEqAleph1In N) (hr : MillerReapingIn N) :
    InvariantValues N false false true false true false false := by
  have hb := hr.boundingNumberEqAleph1In
  have hd := mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs
  have hf := Bool.false_ne_true
  exact ⟨iff_of_false hf hs, iff_of_false hf (not_not_intro hb), iff_of_true rfl hd,
    iff_of_false hf (not_not_intro hr.meagreCoveringEqAleph1In),
    iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs),
    iff_of_false hf (not_borelIn_of_boundingNumberEqAleph1In hb),
    iff_of_false hf (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩

namespace UniverseProfile

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with a Souslin tree, `𝔠 = ℵ₂` and Miller reaping. The parameter says
whether `2^ℵ₁ > 𝔠`. -/
theorem exists_filterMiller_tree_reaping (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier := by
  obtain ⟨W, hc, hp, hs, hr, -, -, hT⟩ := exists_ctm_filterMiller_large_power.{u}
  obtain ⟨N, hN, h⟩ := exists_withTree_of_power power W
    ((InvariantValues.of_reaping hs hr).cell_withTree true hc (by simp [hp])) hT hc
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.millerReapingIn_iff.mpr hr⟩

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with a Souslin tree, `2^ℵ₁ = 𝔠 = ℵ₂` and Miller reaping. -/
theorem realised_filterMiller_reaping :
    ∃ N : CTM.{u}, (withTree false false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier :=
  exists_filterMiller_tree_reaping false

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with a Souslin tree, `2^ℵ₁ > 𝔠 = ℵ₂` and Miller reaping. -/
theorem realised_filterMiller_power_reaping :
    ∃ N : CTM.{u}, (withTree true false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier :=
  exists_filterMiller_tree_reaping true

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with no Souslin tree, `𝔠 = ℵ₂` and Miller reaping. The parameter says
whether `2^ℵ₁ > 𝔠`. -/
theorem exists_filterMiller_noTree_reaping (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree (FilterMiller.iterSpec M))
    (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hs := (allPic_souslinFree FilterMiller.supplies_isPicIn).not_splitting hM.ch hG
    FilterMiller.supplies_addsUnsplit.cofinally_left
  have hr := souslinFree_reaping hM.ch FilterMiller.supplies_isPicIn
    FilterMiller.supplies_preservesPPoints hG
  obtain ⟨hc, N, hN, h⟩ := exists_withoutTree_of_iteration power hM FilterMiller.supplies_isPicIn
    (FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal) hG (.of_reaping hs hr)
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.millerReapingIn_iff.mpr hr⟩

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with no Souslin tree, `2^ℵ₁ = 𝔠 = ℵ₂` and Miller reaping. -/
theorem realised_filterMiller_noTree_reaping :
    ∃ N : CTM.{u}, (withoutTree false false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier :=
  exists_filterMiller_noTree_reaping false

/-- `𝔟 = cov(ℳ) = ℵ₁ < 𝔰`, with no Souslin tree, `2^ℵ₁ > 𝔠 = ℵ₂` and Miller reaping. -/
theorem realised_filterMiller_noTree_power_reaping :
    ∃ N : CTM.{u}, (withoutTree true false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ MillerReapingIn N.carrier :=
  exists_filterMiller_noTree_reaping true

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with no Souslin tree, `𝔠 = ℵ₂`, bounded localisation and
Miller reaping. The parameter says whether `2^ℵ₁ > 𝔠`. -/
theorem exists_miller_noTree_reaping (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_miller_noTree.{u} power
  have hP : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  exact ⟨N, h, hN.continuumEqAleph2In hc, hN.boundedLocalizationIn
    (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hP
      supplies_miller_hasLaverProperty hG), hN.millerReapingIn_iff.mpr
      (souslinFree_reaping hM.ch hP (supplies_miller.mono fun _ _ h ↦ h ▸ fun _ hu _ hH ↦
        PPointLimit.generates_of_decisions hu (fun _ _ h _ ht ↦ MillerPPoint.decisions hu h ht) hH)
        hG)⟩

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with no Souslin tree, `2^ℵ₁ = 𝔠 = ℵ₂`, bounded
localisation and Miller reaping. -/
theorem realised_miller_noTree_reaping :
    ∃ N : CTM.{u}, (withoutTree false true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier :=
  exists_miller_noTree_reaping false

/-- `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁ < 𝔡`, with no Souslin tree, `2^ℵ₁ > 𝔠 = ℵ₂`, bounded
localisation and Miller reaping. -/
theorem realised_miller_noTree_power_reaping :
    ∃ N : CTM.{u}, (withoutTree true true false true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      MillerReapingIn N.carrier :=
  exists_miller_noTree_reaping true

end UniverseProfile

end TopologyByExample.Forcing
