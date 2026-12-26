/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Spec
public import TopologyByExample.Forcing.HitSystems.Steps
public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.OstaszewskiTrees.Model
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FilterMiller.Model
import TopologyByExample.Forcing.FilterMiller.SouslinFree.Iterand
import TopologyByExample.Forcing.HitSystems.Rows
import TopologyByExample.Forcing.HitSystems.MathiasRows
import TopologyByExample.Forcing.ProperModels.BigFamilyRows
import TopologyByExample.Forcing.ProperModels.Subgraphs
import TopologyByExample.Forcing.JointProfiles.NoPartition
import TopologyByExample.Forcing.JointProfiles.SouslinFree
import TopologyByExample.Forcing.MillerModels.CollapseModels
import TopologyByExample.Forcing.Miller.CardinalsReaping
import TopologyByExample.Forcing.Miller.Category
import TopologyByExample.Forcing.OstaszewskiFull.Steps
import TopologyByExample.Forcing.OstaszewskiFull.TreeRows
import TopologyByExample.Forcing.OstaszewskiFull.MoreRows
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.HitSystems.BigFull
import TopologyByExample.Forcing.OstaszewskiFull.Linked

/-!
# Large splitting number, small bounding number and compact dense systems

The iteration of the forcing with big families, alone or mixed with Cohen forcing, keeps a full
system of neighbourhoods of the ground model, and it may alternate with the poset destroying Souslin
trees. So there are models of `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` and of `𝔟 = ℵ₁ < 𝔰, cov(ℳ)` with a countably
compact dense system of neighbourhoods on `ω₁`, with and without a Souslin tree and for both sizes
of the power set of `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile SubOstaszewski
open PartitionForcing PartitionForcing.Different

/-- Iterands which keep full systems and preserve Souslin trees give models with a Souslin tree and
a countably compact dense system, with either value of `2^ℵ₁ > 𝔠`. -/
private theorem exists_tree_fullSystem {s b d c n B P : Bool}
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (hAs : ∀ M, Supplies (A M) PreservesSouslin) (hAk : ∀ M, Supplies (A M) (KeepsHit ⊤))
    (h : ∀ M : CTM.{u}, CHIn M.carrier → AllPic (A M) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (A M) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ N : CTM.{u}, (withTree power s b d c n B P).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hAll : AllPic (A M) := (hA M).stage
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (A M) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (hAr M).cofinally
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    (hAs M).stage γ hγ K hK H hH T (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _
      (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, hWN, h⟩ := exists_withTree_noNewAleph1Sequences power _
    ((h M hCH hAll G hG).cell_withTree true hc
      (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hWN.existsHitSystemIn le_top
    (existsHitSystemIn_iteration le_top hM.diamond hAll.proper
      (hAk M).stage hG)).existsCompactDenseSystemIn le_top⟩

/-! ### The forcing with big families -/

variable {M : CTM.{u}}

/-- The iterands of the iteration of the forcing with big families keep full systems. -/
theorem supplies_fmPoset_keepsHit : Supplies (FilterMiller.iterSpec M) (KeepsHit ⊤) :=
  FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸ fun _ hT hd hf _ hH ↦
    isHitIn_top.mpr (FilterMiller.isFullIn_fmPoset hT hd (isHitIn_top.mp hf) hH)

private theorem supplies_fmPoset_addsReal : Supplies (FilterMiller.iterSpec M) AddsReal :=
  FilterMiller.supplies_addsUnsplit.mono fun _ _ h ↦ h.addsReal

private theorem supplies_fmPoset_preservesSouslin :
    Supplies (FilterMiller.iterSpec M) PreservesSouslin :=
  FilterMiller.supplies_fmPoset.mono fun N _ h ↦ h ▸ fun _ hH _ hT hTS ↦
    FilterMiller.fmPoset_souslin N hT hTS hH

/-- The invariants of a model with `𝔟 = ℵ₁ < 𝔰`. -/
private theorem invariantValues_of_bounding {N : Set ZFSet.{u}} [TransitiveModel N] {c : Bool}
    (hs : ¬ SplittingNumberEqAleph1In N) (hb : BoundingNumberEqAleph1In N)
    (hc : c ↔ ¬ MeagreCoveringEqAleph1In N) :
    InvariantValues N false false true c true false false :=
  .of_large (iff_of_false Bool.false_ne_true hs)
    (iff_of_false Bool.false_ne_true (not_not_intro hb)) hc
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hs))
    (mt dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hs)
    (not_borelIn_of_boundingNumberEqAleph1In hb)

/-- **`𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with a Souslin tree and a countably compact dense system.** The model
has `𝔠 = ℵ₂` and no uncountable `Q`-sets, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_filterMiller_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier :=
  exists_tree_fullSystem FilterMiller.iterSpec (fun _ ↦ FilterMiller.supplies_isPicIn)
    (fun _ ↦ supplies_fmPoset_addsReal) (fun _ ↦ supplies_fmPoset_preservesSouslin)
    (fun _ ↦ supplies_fmPoset_keepsHit) (fun M hCH _ G hG ↦ by
      have hr : MillerReapingIn (M.extend _ hG).carrier := FilterMiller.iter_reaping M hCH hG
      exact invariantValues_of_bounding (FilterMiller.not_splittingNumberEqAleph1In M hG hCH)
        hr.boundingNumberEqAleph1In
        (iff_of_false Bool.false_ne_true (not_not_intro hr.meagreCoveringEqAleph1In))) power

/-- **`𝔟 = cov(ℳ) = ℵ₁ < 𝔰` without Souslin trees and with a countably compact dense system.** The
model has `𝔠 = ℵ₂` and no uncountable `Q`-sets, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_filterMiller_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_filterMiller_noTree.{u} power
  have hA := FilterMiller.supplies_isPicIn (M := M)
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA supplies_fmPoset_addsReal hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_top
    (existsHitSystemIn_souslinFree le_top hM.diamond hA supplies_fmPoset_keepsHit
      hG)).existsCompactDenseSystemIn le_top⟩

/-! ### Big families and Cohen forcing -/

private theorem bigFamiliesCohen_pic :
    Supplies (bigFamiliesCohenSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
  supplies_limitMix FilterMiller.supplies_isPicIn (supplies_cohen_isPicIn M _ _)

private theorem bigFamiliesCohen_addsReal : Supplies (bigFamiliesCohenSpec M) AddsReal :=
  supplies_limitMix supplies_fmPoset_addsReal (supplies_cohen_addsReal M _ _)

private theorem bigFamiliesCohen_keepsHit : Supplies (bigFamiliesCohenSpec M) (KeepsHit ⊤) :=
  supplies_limitMix supplies_fmPoset_keepsHit (supplies_cohen_keepsHit _ _)

/-- **`𝔟 = ℵ₁ < 𝔰, cov(ℳ)` with a Souslin tree and a countably compact dense system.** The model
has `𝔠 = ℵ₂` and no uncountable `Q`-sets, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_bigFamilies_cohen_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier :=
  exists_tree_fullSystem bigFamiliesCohenSpec (fun _ ↦ bigFamiliesCohen_pic)
    (fun _ ↦ bigFamiliesCohen_addsReal)
    (fun M ↦ supplies_limitMix supplies_fmPoset_preservesSouslin
      (supplies_cohen_preservesSouslin M _ _))
    (fun _ ↦ bigFamiliesCohen_keepsHit) (fun M hCH hAll G hG ↦ by
      have hs := hAll.not_splitting hCH hG (cofinally_mix_limit FilterMiller.supplies_addsUnsplit)
      have hcov := hAll.not_meagreCovering hCH hG
        (cofinally_mix_succ (supplies_cohen_addsCohen M _ _))
      have hAr : Supplies (bigFamiliesCohenSpec M) fun N Q ↦
          RowPreservingOn N.carrier Q columnRows lowerRight :=
        supplies_limitMix (FilterMiller.supplies_fmPoset.mono fun _ _ h ↦ h ▸
            FilterMiller.fmPoset_rowPreservingOn directedRows lowerRight_mem)
          ((supplies_cohen_rowPreserving M _ _).mono
            fun _ _ h ↦ RowHitting.RowPreservingFor.on (h _))
      exact invariantValues_of_bounding hs (csIter_bounding hCH hAll.proper
        isLimitOrdinal_aleph2In.2.2 hAr.stage (ZFSet.mem_insert _ _) hG)
          (iff_of_true rfl hcov)) power

/-- **`𝔟 = ℵ₁ < 𝔰, cov(ℳ)` without Souslin trees and with a countably compact dense system.** The
model has `𝔠 = ℵ₂` and no uncountable `Q`-sets, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_bigFamilies_cohen_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power false false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_bigFamilies_cohen_noTree.{u} power
  have hS := (souslinFree_spec hM.ch (hM.large rfl) bigFamiliesCohen_pic bigFamiliesCohen_addsReal
    hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_top
    (existsHitSystemIn_souslinFree le_top hM.diamond bigFamiliesCohen_pic
      bigFamiliesCohen_keepsHit hG)).existsCompactDenseSystemIn le_top⟩

end TopologyByExample.Forcing

assert_standard_axioms TopologyByExample.Forcing.realised_filterMiller_tree_compactDenseSystem
assert_standard_axioms TopologyByExample.Forcing.realised_filterMiller_noTree_compactDenseSystem
assert_standard_axioms
  TopologyByExample.Forcing.realised_bigFamilies_cohen_tree_compactDenseSystem
assert_standard_axioms
  TopologyByExample.Forcing.realised_bigFamilies_cohen_noTree_compactDenseSystem
