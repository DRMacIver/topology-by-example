/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Steps
public import TopologyByExample.Forcing.Miller.Spec
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
public import TopologyByExample.Forcing.PartitionPromise.Iterand
public import TopologyByExample.Forcing.CompactLSpaces.ApproximationMeets
import TopologyByExample.Forcing.OstaszewskiFull.Miller
import TopologyByExample.Forcing.OstaszewskiFull.SilverRows
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionPromise.Uniformity
import TopologyByExample.Forcing.ProperPreservation.Iterate
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.NoNewReals.Main
import TopologyByExample.Forcing.CompactLSpaces.ApproximationLimit
import TopologyByExample.Forcing.CompactLSpaces.ApproximationWide

/-!
# Iterations which keep approximation systems tight

A proper countable support iteration keeps a tight approximation system tight if each iterand does
so over the extension at its stage. The forcing with promises, Miller forcing and the forcing with
wide trees keep tight systems tight. Extensions without new sequences of length `ω₁` keep tight
systems with at most `ℵ₁` objects tight, so that the last step of the constructions of models does
so as well if there are no Souslin trees before it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PPointLimit PartitionForcing NoNewReals ProperIteration

namespace Approximation

variable {M : CTM.{u}} {κ J O C L R : ZFSet.{u}} {S : CSIterSpec M κ}

/-- Tightness depends only on the members of the model. -/
theorem IsTight.congr {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (h : IsTight N J O L R) (he : N' = N) : IsTight N' J O L R := by
  subst he
  exact h

/-- **Iterations.** A proper countable support iteration keeps a system tight if each iterand keeps
tight systems tight. -/
theorem isTight_iteration (hprop : CSIterAllProper M S) (h : IsApprox M.carrier J O C L R)
    (hf : IsTight M.carrier J O L R)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      KeepsTight (M.extend _ hK) ((csIterStageQ M S hγ).eval hK)) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsTight (M.extend _ hG).carrier J O L R := by
  refine stage_induction (fun h0 G hG ↦ ?_) (fun γ hγ hs ih G hG ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ ?_) S
  · have he := ProperPreservation.extend_zero h0 hG
    exact hf.congr he
  · obtain ⟨hK, H, hH, he⟩ := ProperPreservation.exists_split_restrict hγ hs hG
    exact (hS γ hγ _ hK _ _ _ _ _
      (h.mono (subset_genericExtension _ hK.one_mem) (aleph1_stage hprop _ hK))
        (ih _ hK) H hH).congr he
  · exact isTight_limit hprop h hne hl ih hG

/-- The iterands with promises keep tight systems tight. -/
theorem supplies_promise_keepsTight (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (PartitionPromise.promiseSpec M hκ ho) KeepsTight :=
  (PartitionPromise.supplies_promise_finitelyDecisive M hκ ho).mono
    fun _ _ ↦ keepsTight_of_finitelyDecisive

/-- The iterands of the Miller iteration keep tight systems tight. -/
theorem supplies_miller_keepsTight : Supplies (millerIterSpec M) KeepsTight :=
  supplies_miller.mono fun _ _ h ↦ h ▸
    keepsTight_of_meetsDense millerPoset_isProper SubOstaszewski.meetsDense_miller

/-- The iterands with wide trees keep tight systems tight. -/
theorem supplies_wide_keepsTight (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) :
    Supplies (Different.wideSpec M hκ ho) KeepsTight :=
  Different.supplies_niceSpec _ hκ ho fun N hN J O C L R h hf G hG ↦ by
    obtain ⟨e, he⟩ := Different.exists_copy (Different.isInjection_nodeCode M)
      (Different.nodeCode_mem M) hN
    obtain ⟨H, hH, heq⟩ := he.exists_extend hG
    have := isTight_of_wide h hf hH
      (proper_preserves_aleph1 N _ (Different.widePoset_isProper _) hH)
    revert this
    rw [heq]
    exact id

end Approximation

open Approximation

variable {J O C L R : ZFSet.{u}}

/-- Extensions without new sequences of length `ω₁` keep tight systems with at most `ℵ₁` objects
tight. -/
theorem NoNewAleph1Sequences.isTight {N N' : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel N'] (hN : NoNewAleph1Sequences N N') (h : IsApprox N J O C L R)
    (hO : HasInjectionIn N O (aleph1In N)) (hf : IsTight N J O L R) : IsTight N' J O L R := by
  have h1 := hN.aleph1In_eq
  have hOM := h.obj_mem
  intro E hE hEO
  rw [h1]
  exact hf E (hN.small_mem hE hOM hEO (by
    rw [h1]
    exact hasInjectionIn_trans hE (hN.subset hOM) (hN.subset aleph1In_mem)
      (hasInjectionIn_of_subset hE hEO) (hN.up hO))).1 hEO

/-- The last step keeps tight systems with at most `ℵ₁` objects tight if there are no Souslin trees
before it. -/
theorem LastStep.isTight {W N : CTM.{u}} (h : LastStep W N)
    (hS : ¬ ExistsBinarySouslinTreeIn W.carrier) (hs : IsApprox W.carrier J O C L R)
    (hO : HasInjectionIn W.carrier O (aleph1In W.carrier)) (hf : IsTight W.carrier J O L R) :
    IsTight N.carrier J O L R := by
  cases h with
  | refl => exact hf
  | souslinTree hS' hT hG => exact (hS ⟨_, hS', hT⟩).elim
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).isTight hs hO hf

end TopologyByExample.Forcing
