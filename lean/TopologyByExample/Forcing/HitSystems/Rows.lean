/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedLocalization.Models
public import TopologyByExample.Forcing.JointProfiles.Iterations
public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.HitSystems.Steps
import TopologyByExample.Forcing.JointProfiles.Localize
import TopologyByExample.Forcing.JointProfiles.IterationPower
import TopologyByExample.Forcing.LaverAlternation.Souslin
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.OstaszewskiFull.TreeRows
import TopologyByExample.Forcing.HitSystems.Laver
import TopologyByExample.Forcing.OstaszewskiFull.MoreRows
import TopologyByExample.Forcing.Laver.Splitting

/-!
# Models with `𝔟 > ℵ₁` and a countably compact dense system

Laver forcing keeps the systems of neighbourhoods on `ω₁` which are hit by single points. So the
Laver model, with or without Souslin trees, over a model of the diamond principle has a countably
compact dense system of neighbourhoods. We state this together with the profiles of these models,
with `𝔠 = ℵ₂` and with bounded localisation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile SubOstaszewski
open PartitionForcing PartitionForcing.Different PartitionPromise

/-- Iterands which keep systems hit by single points and preserve Souslin trees give models with a
Souslin tree and a countably compact dense system, with either value of `2^ℵ₁ > 𝔠`. The model `N` is
obtained by a last step from the iterated extension of a model `M`. -/
theorem exists_tree_hitSystem {s b d c n B P : Bool}
    (A : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier))
    (hA : ∀ M, Supplies (A M) fun N Q ↦ IsPicIn N.carrier Q) (hAr : ∀ M, Supplies (A M) AddsReal)
    (hAs : ∀ M, Supplies (A M) PreservesSouslin) (hAk : ∀ M, Supplies (A M) (KeepsHit 1))
    (h : ∀ M : CTM.{u}, CHIn M.carrier → AllPic (A M) → ∀ (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (A M) (ZFSet.mem_insert _ _)) G),
      InvariantValues (M.extend _ hG).carrier s b d c n B P) (power : Bool) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u})
      (hG : IsGeneric (csIterPoset M (A M) (ZFSet.mem_insert _ _)) G) (N : CTM.{u}),
      CHIn M.carrier ∧ LastStep (M.extend _ hG) N ∧
      (withTree power s b d c n B P).Holds N.carrier ∧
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
  exact ⟨M, G, hG, N, hCH, hN, h, hN.continuumEqAleph2In hc, (hWN.existsHitSystemIn le_rfl
    (existsHitSystemIn_iteration le_rfl hM.diamond hAll.proper
      (hAk M).stage hG)).existsCompactDenseSystemIn le_rfl⟩

/-- The iterands of the Laver iteration keep systems which are hit by single points. -/
theorem SubOstaszewski.supplies_laver_keepsHit {M : CTM.{u}} :
    Supplies (laverIterSpec M) (KeepsHit 1) :=
  supplies_laver.mono fun _ _ h ↦ h ▸ fun _ hT hd hf _ hH ↦ isHitIn_laver hT hd hf hH

/-- **The Laver model with a Souslin tree and a countably compact dense system.** The model has
`𝔰 = cov(ℳ) = ℵ₁ < 𝔟 = 𝔠 = ℵ₂`, Borel's conjecture, a Souslin tree and no uncountable `Q`-sets. It
has bounded localisation and a countably compact dense system of neighbourhoods on `ω₁`, with either
value of `2^ℵ₁ > 𝔠`. -/
theorem realised_laver_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hCH, hN, h, hc, hd⟩ := exists_tree_hitSystem (fun M ↦ laverIterSpec M)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _)
    (fun _ ↦ supplies_laver.mono fun _ _ h ↦ h ▸ LaverAlternation.preservesSouslin_laver _)
    (fun _ ↦ supplies_laver_keepsHit)
    (fun M hCH _ G hG ↦ .of_laver (smallHittingIn_laver M hCH hG).splittingNumberEqAleph1In
      (not_boundingNumberEqAleph1In_laver M hCH hG)
      (.of_sparseAgreement (sparseAgreementIn_laver M hCH hG))) power
  exact ⟨N, h, hc, hd, hN.boundedLocalizationIn (boundedLocalizationIn_laver hCH hG)⟩

/-- **The Laver model without Souslin trees and with a countably compact dense system.** The model
has `𝔰 = cov(ℳ) = ℵ₁ < 𝔟 = 𝔠 = ℵ₂`, Borel's conjecture, no Souslin trees and no uncountable
`Q`-sets. It has bounded localisation and a countably compact dense system of neighbourhoods on
`ω₁`, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_laver_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true true true false true true false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      BoundedLocalizationIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_laver_noTree.{u} power
  have hA : Supplies (laverIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA
    (supplies_laver.mono fun _ _ h ↦ h ▸ addsReal_laver _) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsHitSystemIn hS le_rfl
    (existsHitSystemIn_souslinFree le_rfl hM.diamond hA supplies_laver_keepsHit
      hG)).existsCompactDenseSystemIn le_rfl, hN.boundedLocalizationIn
    (boundedLocalizationIn_alternate_treePoset _ _ hM.ch hA supplies_laver_hasLaverProperty hG)⟩

end TopologyByExample.Forcing
