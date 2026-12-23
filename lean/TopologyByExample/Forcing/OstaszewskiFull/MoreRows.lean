/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.ConvergenceModels.Internal
public import TopologyByExample.Forcing.JointProfiles.NoPartition
public import TopologyByExample.Forcing.JointProfiles.SmallInvariants
public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.OstaszewskiFull.Steps
import TopologyByExample.Forcing.ConvergenceModels.MoreIterationModels
import TopologyByExample.Forcing.OstaszewskiFull.Ground
import TopologyByExample.Forcing.OstaszewskiFull.Iterate
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.PartitionPromise.Iterand
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.OstaszewskiFull.Decisive
import TopologyByExample.Forcing.OstaszewskiFull.Narrow
import all TopologyByExample.Forcing.JointProfiles.Profiles
import all TopologyByExample.Forcing.Universe.Realised

/-!
# More models with a countably compact dense system

The forcing with promises and the forcing with narrow sets keep full systems of neighbourhoods. So
the models without Souslin trees which alternate them with the poset destroying Souslin trees have
a countably compact dense system of neighbourhoods on `ω₁`. The same holds for the iteration of the
forcing with promises alone, which keeps the Souslin trees of the ground model. We state this
together with the profiles of these models and the other principles which are known there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SubOstaszewski ProperIteration PartitionForcing PartitionPromise
  UniverseProfile

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- Finitely decisive posets keep full systems. -/
theorem SubOstaszewski.keepsFull_of_finitelyDecisive {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : FinitelyDecisive N.carrier Q) : KeepsFull N Q :=
  fun _ hT h hf _ hH ↦ isFullIn_of_finitelyDecisive hQ hT h hf hH
    (proper_preserves_aleph1 N Q hQ.isProper hH)

/-- The iterands of the forcing with promises keep full systems. -/
theorem SubOstaszewski.supplies_promise_keepsFull (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (promiseSpec M hκ ho) KeepsFull :=
  (supplies_promise_finitelyDecisive M hκ ho).mono fun _ _ ↦ keepsFull_of_finitelyDecisive

/-- **Iterations with full systems.** If all iterands of a proper iteration over a model of the
diamond principle keep full systems, then the last model has a full system. -/
theorem SubOstaszewski.existsFullSystemIn_iteration (hD : DiamondIn M.carrier)
    {S : CSIterSpec M (aleph2In M.carrier)}
    (hprop : CSIterAllProper M S) (hS : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hγ)) K),
      KeepsFull (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    ExistsFullSystemIn (M.extend _ hG).carrier := by
  obtain ⟨T, hT, h, hf⟩ := exists_fullSystem_of_diamondIn hD
  have hsub {γ : ZFSet.{u}} {hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
      {K : Set ZFSet.{u}}
      (hK : IsGeneric (csIterPoset M S hγ) K) :=
    subset_genericExtension (csIterPoset M S hγ) hK.one_mem
  have h1 {γ : ZFSet.{u}} (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {K : Set ZFSet.{u}}
      (hK : IsGeneric (csIterPoset M S hγ) K) := ProperIteration.iter_aleph1 hprop hγ hK
  have hW := isFullIn_iteration hprop hT h hf (fun γ hγ K hK hfK H hH ↦
    hS γ hγ K hK T (hsub hK hT) (h.mono_full (hsub hK) (h1 _ hK) hfK) hfK H hH) _
      (ZFSet.mem_insert _ _) G hG
  exact ⟨T, hsub hG hT, h.mono_full (hsub hG) (h1 _ hG) hW, hW⟩

/-- A model of `𝔠 = ℵ₂` with a Souslin tree and `2^ℵ₁ > 𝔠` has the profile of its cell, with either
value of `2^ℵ₁ > 𝔠`, after a last step which adds no sequences of length `ω₁`. -/
private theorem exists_withTree_noNewAleph1Sequences {s b d c n B P : Bool} (power : Bool)
    (W : CTM.{u}) (h : (withTree true s b d c n B P).Cell W.carrier)
    (hT : ExistsBinarySouslinTreeIn W.carrier) (hc : ContinuumEqAleph2In W.carrier) :
    ∃ N, LastStep W N ∧ NoNewAleph1Sequences W.carrier N.carrier ∧
      (withTree power s b d c n B P).Holds N.carrier := by
  have h := holds_of_power h hT
  cases power
  swap
  · exact ⟨W, .refl, ⟨subset_rfl, fun _ _ _ hf _ ↦ hf⟩, h⟩
  have hA : powersetIn W.carrier (aleph1In W.carrier) ∈ W.carrier := powersetIn_mem aleph1In_mem
  obtain ⟨G, hG, -⟩ := exists_generic W (collapseAleph2Poset W.carrier _ hA)
    (ForcingPoset.one_mem_P _)
  have hN := collapseAleph2_noNewAleph1Sequences W hA hG
  have hp : PowerAleph1EqContinuumIn (W.extend _ hG).carrier := by
    unfold PowerAleph1EqContinuumIn
    rw [hN.powersetIn_aleph1In_eq]
    exact hasInjectionIn_trans (hN.subset hA) aleph2In_mem (powersetIn_mem omega_mem)
      (collapseAleph2_hasInjectionIn W hA hG) (hN.continuumEqAleph2In hc).1
  have hQ : ¬ ExistsQSetIn (W.extend _ hG).carrier := fun hQ ↦
    h.largePower.mp rfl (hN.existsQSetIn hQ).powerAleph1EqContinuumIn
  exact ⟨W.extend _ hG, .collapse hG, hN, UniverseProfile.Cell.holds {
    ch := h.ch.trans hN.chIn_iff.symm
    largePower := by simp [withTree, hp]
    smallSplitting := h.smallSplitting.trans hN.splittingNumberEqAleph1In_iff.symm
    largeBounding := h.largeBounding.trans (not_congr hN.boundingNumberEqAleph1In_iff.symm)
    largeDominating := h.largeDominating.trans (not_congr hN.dominatingNumberEqAleph1In_iff.symm)
    largeCovering := h.largeCovering.trans (not_congr hN.meagreCoveringEqAleph1In_iff.symm)
    largeUniformity := h.largeUniformity.trans (not_congr hN.meagreUniformityEqAleph1In_iff.symm)
    borel := h.borel.trans hN.borelIn_iff.symm
    closedPartition := h.closedPartition.trans hN.closedPartitionIn_iff.symm }
      (hN.existsBinarySouslinTreeIn_iff.mpr hT) hQ (not_not.mp fun ht ↦
        hQ (existsQSetIn_of_not_towerNumberEqAleph1In ht)) rfl rfl rfl rfl⟩

/-- **`𝔡 = non(ℳ) = ℵ₁` without partitions and with a Souslin tree, with a countably compact dense
system.** The model has no partition of the Cantor space into `ℵ₁` closed sets, a Souslin tree and
no uncountable `Q`-sets. The slalom property, bounded localisation and a countably compact dense
system of neighbourhoods on `ω₁` hold, with either value of `2^ℵ₁ > 𝔠`. If `2^ℵ₁ = 𝔠` the model
satisfies the splitting columns condition. -/
theorem realised_noPartition_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      SlalomPropertyIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      (power = false → SplittingColumns.SplittingColumnsIn N.carrier) := by
  obtain ⟨M, G, hG, -, hM, hs, hc, -, -⟩ := exists_noPartition_tree.{u} power
  have hA := supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hAll : AllPic (promiseSpec M aleph2In_mem isOrdinal_aleph2In) := hA.stage
  have hFD := (supplies_promise_finitelyDecisive M aleph2In_mem isOrdinal_aleph2In).stage
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have hv : InvariantValues (M.extend _ hG).carrier true false false false false false false :=
    .of_dominating (hs.dominatingNumberEqAleph1In hsub hM.ch h1)
      (iff_of_false Bool.false_ne_true
        (not_not_intro (hs.meagreUniformityEqAleph1In hsub hM.ch h1)))
      (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding
        ((promiseStages_promiseSpec aleph2In_mem isOrdinal_aleph2In).avoiding hM.ch hAll hG)))
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  obtain ⟨N, hN, hWN, h⟩ := exists_withTree_noNewAleph1Sequences power _
    (hv.cell_withTree true hc
      (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hM.ch hG (hM.large rfl))))
    ⟨T, hsub hTM, souslin_iteration hFD hTM hTS _ (ZFSet.mem_insert _ _) G hG⟩ hc
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom hAll hM.ch hG hs
  refine ⟨N, h, hN.continuumEqAleph2In hc, (hWN.existsFullSystemIn (existsFullSystemIn_iteration
    hM.diamond hAll.proper (supplies_promise_keepsFull _ _).stage hG)).existsCompactDenseSystemIn,
    hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL, ?_⟩
  rintro rfl
  exact hN.splittingColumnsIn hc (SplittingColumns.smallTestsIn_iteration hAll
    (SplittingColumns.supplies_promise_rowPreserving _ _).stage hM.ch hG)
      (not_not.mp fun h' ↦ Bool.false_ne_true (h.largePower.mpr h'))

/-- **`𝔡 = non(ℳ) = ℵ₁` without partitions and without Souslin trees, with a countably compact dense
system.** The model has no partition of the Cantor space into `ℵ₁` closed sets, no Souslin trees and
no uncountable `Q`-sets. The slalom property, bounded localisation and a countably compact dense
system of neighbourhoods on `ω₁` hold, with either value of `2^ℵ₁ > 𝔠`. If `2^ℵ₁ = 𝔠` the model
satisfies the splitting columns condition. -/
theorem realised_noPartition_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      SlalomPropertyIn N.carrier ∧ BoundedLocalizationIn N.carrier ∧
      (power = false → SplittingColumns.SplittingColumnsIn N.carrier) := by
  obtain ⟨M, G, hG, N, hM, hs, hc, hN, h⟩ := exists_noPartition_noTree.{u} power
  have hA := supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA (supplies_promise_addsReal M _ _) hG).2.2.1
  obtain ⟨hSP, hBL⟩ := AllPic.principles_of_slalom (allPic_souslinFree hA) hM.ch hG hs
  refine ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsFullSystemIn hS
    (existsFullSystemIn_souslinFree hM.diamond hA (supplies_promise_keepsFull _ _)
      hG)).existsCompactDenseSystemIn, hN.slalomPropertyIn hSP, hN.boundedLocalizationIn hBL, ?_⟩
  rintro rfl
  exact hN.splittingColumnsIn hc (SplittingColumns.smallTestsIn_souslinFree hA
    (SplittingColumns.supplies_promise_rowPreserving _ _) hM.ch hG)
      (not_not.mp fun h' ↦ Bool.false_ne_true (h.largePower.mpr h'))

/-- **`𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)` without Souslin trees, with a countably compact dense
system.** The model has no Souslin trees and no uncountable `Q`-sets, and it has a countably compact
dense system of neighbourhoods on `ω₁`, with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_narrow_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_narrow_noTree.{u} power
  have hA := supplies_narrow_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA (supplies_narrow_addsReal M _ _) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsFullSystemIn hS
    (existsFullSystemIn_souslinFree hM.diamond hA (supplies_narrow_keepsFull M _ _)
      hG)).existsCompactDenseSystemIn⟩

end TopologyByExample.Forcing
