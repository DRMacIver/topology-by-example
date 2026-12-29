/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.LindelofCones.Sentences

/-!
# Ladder uniformisation and diamond without new sequences of length `ω₁`

If a model `N ⊇ M` has no new functions from `ω₁` into sets of `M`, then ladder uniformisation in
`M` implies ladder uniformisation in `N`. Every subset of `ω₁` and every club in the extension
belongs to the ground, so diamond also persists.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile

/-- Diamond persists when no new sequences of length `ω₁` are added. -/
theorem NoNewAleph1Sequences.diamondIn {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (h : NoNewAleph1Sequences M N) (hd : DiamondIn M) : DiamondIn N := by
  obtain ⟨D, hm, hf, hb, hg⟩ := hd
  refine ⟨D, h.subset hm, ?_⟩
  rw [h.powersetIn_aleph1In_eq, h.aleph1In_eq]
  refine ⟨hf, hb, ?_⟩
  intro A ha
  unfold IsStationaryIn
  rw [h.aleph1In_eq]
  refine ⟨(hg A ha).1, fun C hc hC ↦ (hg A ha).2 C ?_ hC⟩
  exact (h.small_mem hc aleph1In_mem hC.1
    (h.aleph1In_eq ▸ hasInjectionIn_of_subset hc hC.1)).1

/-- Ladder uniformisation goes up to models without new sequences of length `ω₁`. -/
theorem NoNewAleph1Sequences.ladderUniformisationIn {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (h : NoNewAleph1Sequences M N) (hU : LadderUniformisationIn M) :
    LadderUniformisationIn N := by
  obtain ⟨E, hE, l, hl, hS, hL, hU⟩ := hU
  have h1 := h.aleph1In_eq
  have hw : aleph1In M ∈ M := aleph1In_mem
  have hEN := h.subset hE
  have hsm {Y : ZFSet.{u}} (hY : Y ∈ N) (hs : Y ⊆ aleph1In M) :
      HasInjectionIn N Y (aleph1In N) := h1 ▸ hasInjectionIn_of_subset hY hs
  refine ⟨E, hEN, l, h.subset hl, ⟨h1 ▸ hS.1, fun C hC hCc ↦ ?_⟩, hL, fun F hF hFf ↦ ?_⟩
  · have hCs : C ⊆ aleph1In M := h1 ▸ hCc.1
    refine hS.2 C (h.small_mem hC hw hCs (hsm hC hCs)).1 ?_
    rwa [h1] at hCc
  · have hP : Definable2 N fun d g ↦ g = apply F d := by
      have hp : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦ ρ 2 = apply (ρ 0) (ρ 1) := .isApply 0 1 2
      exact (hp.toDefinablePred.spec hF).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨F', hF', hFf', hv⟩ := exists_selector_of_definable hEN (h.subset
      (omegaFunsIn_mem (M := M))) hP fun d hd ↦
        ⟨_, h.omegaFunsIn_eq ▸ mem_omegaFunsIn.mpr ⟨apply_mem hF (trans hEN hd), hFf d hd⟩, rfl⟩
    have hFM := h.func_mem hE (hsm hEN hS.1) (omegaFunsIn_mem (M := M)) hF' hFf'
    obtain ⟨u, hu, huf, ha⟩ := hU F' hFM fun d hd ↦ hv d hd ▸ hFf d hd
    exact ⟨u, h.subset hu, h1 ▸ huf, fun d hd ↦ hv d hd ▸ ha d hd⟩

/-- After a last step from a model without Souslin trees there are no new sequences of length
`ω₁`. -/
theorem LastStep.noNewAleph1Sequences {W N : CTM.{u}} (h : LastStep W N)
    (hT : ¬ ExistsBinarySouslinTreeIn W.carrier) :
    NoNewAleph1Sequences W.carrier N.carrier := by
  cases h with
  | refl => exact ⟨subset_rfl, fun _ _ _ hf _ ↦ hf⟩
  | souslinTree hS hT' _ => exact (hT ⟨_, hS, hT'⟩).elim
  | collapse hG => exact collapseAleph2_noNewAleph1Sequences W _ hG

end TopologyByExample.Forcing
