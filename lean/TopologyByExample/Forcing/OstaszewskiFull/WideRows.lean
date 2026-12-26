/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.NoPartition
public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.OstaszewskiFull.Steps
import TopologyByExample.Forcing.OstaszewskiFull.Iterate
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.PartitionForcing.SouslinLimit
import TopologyByExample.Forcing.PartitionPromise.Iterand
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.OstaszewskiFull.Wide
import all TopologyByExample.Forcing.OstaszewskiFull.MoreRows

/-!
# Models of `𝔡 = ℵ₁ < non(ℳ)` with a countably compact dense system

Forcing with wide trees keeps full systems of neighbourhoods, as does the forcing with promises.
Hence the models of `𝔡 = ℵ₁ < non(ℳ)` obtained by iterating them have a countably compact dense
system of neighbourhoods on `ω₁`. There are models with a Souslin tree and models without Souslin
trees, and the latter may have a partition of the Cantor space into `ℵ₁` closed sets or not. We
state this together with the profiles of these models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration ProperPreservation UniverseProfile SubOstaszewski
open PartitionForcing PartitionForcing.Different PartitionPromise

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- The iterands with wide trees keep full systems. -/
theorem SubOstaszewski.supplies_wide_keepsFull (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (wideSpec M hκ ho) KeepsFull :=
  supplies_niceSpec _ hκ ho fun N hN T hT h hf G hG ↦ by
    obtain ⟨e, he⟩ := exists_copy (isInjection_nodeCode M) (nodeCode_mem M) hN
    obtain ⟨H, hH, heq⟩ := he.exists_extend hG
    have := isFullIn_of_wide hT h hf hH
      (proper_preserves_aleph1 N _ (widePoset_isProper _) hH)
    revert this
    rw [heq]
    exact id

/-- **`𝔡 = ℵ₁ < non(ℳ)` without partitions and with a Souslin tree, with a countably compact dense
system.** The model has no partition of the Cantor space into `ℵ₁` closed sets, a Souslin tree and
no uncountable `Q`-sets, and it has a countably compact dense system of neighbourhoods on `ω₁`, with
either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noPartition_uniformity_tree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  have hCH := hM.ch
  have hκ := aleph2In_mem (M := M.carrier)
  have ho := isOrdinal_aleph2In (M := M.carrier)
  have hAll : AllPic (alternate (promiseSpec M hκ ho) (wideSpec M hκ ho)) :=
    allPic_alternate (supplies_promise_isPicIn M hκ ho) (supplies_wide_isPicIn M hκ ho)
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (alternate (promiseSpec M hκ ho)
    (wideSpec M hκ ho)) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hc := hAll.continuumEqAleph2In hCH hG (supplies_promise_addsReal M hκ ho).cofinally_left
  have hv : InvariantValues (M.extend _ hG).carrier true false false false true false false :=
    .of_dominating (alternate_dominatingNumberEqAleph1In hCH hAll
        (supplies_promise_givesBounding M hκ ho) (supplies_wide_givesBounding M hκ ho) hG)
      (iff_of_true rfl (hAll.not_meagreUniformity hCH hG
        (supplies_wide_makesMeagre M hκ ho).cofinally_right))
      (iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_avoiding
        ((promiseStages_alternate hκ ho _).avoiding hCH hAll hG)))
  obtain ⟨T, hTM, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hM.diamond
  have hT := souslin_iteration_of_step hAll.proper (fun γ hγ K hK H hH ↦
    alternate_stage ((supplies_promise_finitelyDecisive M hκ ho).mono
        fun _ _ ↦ preservesSouslin_of_finitelyDecisive)
      (supplies_wide_preservesSouslin M hκ ho) hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hTM)) hTM hTS _ (ZFSet.mem_insert _ _) G hG
  obtain ⟨N, hN, hWN, h⟩ := exists_withTree_noNewAleph1Sequences power _ (hv.cell_withTree true hc
    (iff_of_true rfl (hAll.not_powerAleph1EqContinuumIn hCH hG (hM.large rfl))))
    ⟨T, subset_genericExtension _ hG.one_mem hTM, hT⟩ hc
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hWN.existsFullSystemIn (existsFullSystemIn_iteration
    hM.diamond hAll.proper (fun _ hγ _ hK ↦ alternate_stage (supplies_promise_keepsFull hκ ho)
      (supplies_wide_keepsFull hκ ho) hγ hK) hG)).existsCompactDenseSystemIn⟩

/-- **`𝔡 = ℵ₁ < non(ℳ)` without partitions and without Souslin trees, with a countably compact dense
system.** The model has no partition of the Cantor space into `ℵ₁` closed sets, no Souslin trees and
no uncountable `Q`-sets, and it has a countably compact dense system of neighbourhoods on `ω₁`, with
either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noPartition_uniformity_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_noPartition_uniformity_noTree.{u} power
  have hA := supplies_limitMix (supplies_promise_isPicIn M aleph2In_mem isOrdinal_aleph2In)
    (supplies_wide_isPicIn M aleph2In_mem isOrdinal_aleph2In)
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA
    (supplies_limitMix (supplies_promise_addsReal M _ _)
      ((supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre)) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsFullSystemIn hS
    (existsFullSystemIn_souslinFree hM.diamond hA (supplies_limitMix
      (supplies_promise_keepsFull _ _) (supplies_wide_keepsFull _ _))
        hG)).existsCompactDenseSystemIn⟩

/-- **`𝔡 = ℵ₁ < non(ℳ)` with a partition and without Souslin trees, with a countably compact dense
system.** The model has a partition of the Cantor space into `ℵ₁` closed sets, no Souslin trees and
no uncountable `Q`-sets, and it has a countably compact dense system of neighbourhoods on `ω₁`, with
either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_partition_uniformity_noTree_compactDenseSystem (power : Bool) :
    ∃ N : CTM.{u}, (withoutTree power true false false false true false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ ExistsCompactDenseSystemIn N.carrier := by
  obtain ⟨M, G, hG, N, hM, hc, hN, h⟩ := exists_partition_uniformity_noTree.{u} power
  have hA := supplies_wide_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have hS := (souslinFree_spec hM.ch (hM.large rfl) hA
    ((supplies_wide_makesMeagre M _ _).mono fun _ _ ↦ addsReal_of_makesMeagre) hG).2.2.1
  exact ⟨N, h, hN.continuumEqAleph2In hc, (hN.existsFullSystemIn hS
    (existsFullSystemIn_souslinFree hM.diamond hA (supplies_wide_keepsFull _ _)
      hG)).existsCompactDenseSystemIn⟩

end TopologyByExample.Forcing
