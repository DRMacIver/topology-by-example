/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.ProperModels.Cohen
public import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.ProperModels.TreeIterand
import TopologyByExample.Forcing.OstaszewskiFull.Countable
import TopologyByExample.Forcing.OstaszewskiFull.Ground
import TopologyByExample.Forcing.OstaszewskiFull.Iterate
import TopologyByExample.Forcing.OstaszewskiFull.Tree

/-!
# Full systems of neighbourhoods in models without Souslin trees

Let an iterand be proper and keep full systems of neighbourhoods on `ω₁`. The countable support
iteration of length `ω₂` which alternates it with the poset destroying Souslin trees, over a model
of the diamond principle, gives a model with a full system. The collapse of the power set of `ω₁`
to `ω₂` adds no families of finite sets of countable ordinals, so that the system stays full.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration SubOstaszewski

namespace SubOstaszewski

/-- The poset `Q` keeps full systems of neighbourhoods. -/
@[expose] def KeepsFull (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ T ∈ N.carrier, IsDenseSystemIn N.carrier T → IsFullIn N.carrier T →
    ∀ H (hH : IsGeneric Q H), IsFullIn (N.extend Q hH).carrier T

/-- The model has a full system of neighbourhoods on `ω₁`. -/
@[expose] def ExistsFullSystemIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ T ∈ N, IsDenseSystemIn N T ∧ IsFullIn N T

/-- A full system is a countably compact dense system. -/
theorem ExistsFullSystemIn.existsCompactDenseSystemIn {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : ExistsFullSystemIn N) : ExistsCompactDenseSystemIn N :=
  h.imp fun _ h ↦ ⟨h.1, h.2.1, h.2.1.isCompactIn h.2.2⟩

/-- Countable proper posets keep full systems. -/
theorem keepsFull_of_countable {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hp : IsProperIn N.carrier Q) (hc : IsCountableIn N.carrier Q.P) : KeepsFull N Q :=
  fun _ hT _ hf _ hH ↦ isFullIn_of_countable hT hf hc hH (proper_preserves_aleph1 N Q hp hH)

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- The iterands which destroy all Souslin trees keep full systems. -/
theorem supplies_treePoset_keepsFull (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (TreePoset.iterSpec M hκ ho) KeepsFull := by
  refine ((supplies_treePoset hκ ho).and (supplies_treePoset_isPicIn hκ ho)).mono fun N _ h ↦ ?_
  obtain ⟨rfl, h⟩ := h
  by_cases hw : aleph1In M.carrier = aleph1In N.carrier
  · rw [hw, TreePoset.orderPoset_aleph1]
    exact fun T hT hd hf H hH ↦ isFullIn_treePoset hT hd hf hH
  · have hs : (TreePoset.orderPoset N.carrier (aleph1In M.carrier)).P ⊆ {ZFSet.pair ∅ ∅} :=
      fun p hp ↦ ZFSet.mem_singleton.mpr (by
        rcases TreePoset.orderPoset_le_iff.mp (ForcingPoset.le_refl _ _ hp) with h | h
        exacts [(hw h.1).elim, h.2.1])
    have h0 := pair_mem (empty_mem N.carrier) (empty_mem N.carrier)
    exact keepsFull_of_countable h.proper (isCountableIn_of_subset (ForcingPoset.P_mem _)
      (singleton_mem h0) hs (isCountableIn_singleton h0))

/-- The Cohen iterands keep full systems. -/
theorem supplies_cohen_keepsFull (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (cohenSpec M hκ ho) KeepsFull :=
  ((supplies_cohen_isPicIn M hκ ho).and ((cohenBounded M).supplies hκ ho
    (Φ := fun N Q ↦ IsCountableIn N.carrier Q.P)
    fun _ hN ↦ cohenBounded_P hN ▸ isCountableIn_rndBinSeqs)).mono
      fun _ _ h ↦ keepsFull_of_countable h.1.proper h.2

/-- **Alternating iterations with full systems.** If an iterand keeps full systems, then alternating
it with the poset destroying Souslin trees over a model of the diamond principle gives a model with
a full system. -/
theorem existsFullSystemIn_souslinFree {A : CSIterSpec M (aleph2In M.carrier)}
    (hD : DiamondIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAf : Supplies A KeepsFull) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    ExistsFullSystemIn (M.extend _ hG).carrier := by
  obtain ⟨T, hT, h, hf⟩ := exists_fullSystem_of_diamondIn hD
  have hprop := (allPic_souslinFree hA).proper
  have hsub {γ : ZFSet.{u}} {hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
      {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M (souslinFree A) hγ) K) :=
    subset_genericExtension (csIterPoset M (souslinFree A) hγ) hK.one_mem
  have h1 {γ : ZFSet.{u}} (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M (souslinFree A) hγ) K) :=
    NoNewReals.aleph1_stage hprop hγ hK
  have hW := isFullIn_iteration hprop hT h hf (fun γ hγ K hK hfK H hH ↦
    PartitionPromise.alternate_stage hAf (supplies_treePoset_keepsFull _ _) hγ hK T
      (hsub hK hT) (h.mono_full (hsub hK) (h1 _ hK) hfK) hfK H hH) _ (ZFSet.mem_insert _ _) G hG
  exact ⟨T, hsub hG hT, h.mono_full (hsub hG) (h1 _ hG) hW, hW⟩

end SubOstaszewski

/-- Extensions without new sequences of length `ω₁` keep full systems. -/
theorem NoNewAleph1Sequences.existsFullSystemIn {N N' : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel N'] (hN : NoNewAleph1Sequences N N') (h : ExistsFullSystemIn N) :
    ExistsFullSystemIn N' := by
  obtain ⟨T, hT, h, hf⟩ := h
  have h1 := hN.aleph1In_eq
  have hW := aleph1In_mem (M := N)
  have hf' : IsFullIn N' T := fun Y hY hYs hYm hYu ↦ by
    rw [finSets_congr h1] at hYs
    have hi : HasInjectionIn N (finSets N) (aleph1In N) :=
      b3_hasInjectionIn_finSubsetsIn hW hW isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (hasInjectionIn_refl hW)
    have hYN : Y ∈ N := (hN.small_mem hY finSets_mem hYs (by
      rw [h1]
      exact hasInjectionIn_trans hY (hN.subset finSets_mem) (hN.subset hW)
        (hasInjectionIn_of_subset hY hYs) (hN.up hi))).1
    exact (hasLimits_congr h1).mpr (hf Y hYN hYs ((small_congr h1).mp hYm)
      ((unbdd_congr h1).mp hYu))
  exact ⟨T, hN.subset hT, h.mono_full hN.subset h1 hf', hf'⟩

/-- The last step keeps full systems if there are no Souslin trees before it. -/
theorem LastStep.existsFullSystemIn {W N : CTM.{u}} (h : LastStep W N)
    (hS : ¬ ExistsBinarySouslinTreeIn W.carrier) (hW : ExistsFullSystemIn W.carrier) :
    ExistsFullSystemIn N.carrier := by
  cases h with
  | refl => exact hW
  | souslinTree hS' hT hG => exact (hS ⟨_, hS', hT⟩).elim
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).existsFullSystemIn hW

end TopologyByExample.Forcing
