/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.ThinSets.Rows
import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.ThinSets.Step

/-!
# Preserving the thin set principle under a collapse

If an extension has no new sequences of length `ω₁`, it has no new
relations on the fixed family of `ℵ₁` reals and no new countable
subsets of old sets. The admissibility tests therefore reflect to
the smaller model. Its uncountable thin sets remain witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ThinSets

namespace NoNewAleph1Sequences

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  (h : NoNewAleph1Sequences V W) {X R : ZFSet.{u}}

include h

theorem cntSubsetsIn_eq (hX : X ∈ V) : cntSubsetsIn W X = cntSubsetsIn V X := by
  ext a
  rw [mem_cntSubsetsIn hX, mem_cntSubsetsIn (h.subset hX)]
  constructor
  · rintro ⟨ha, hs, hc⟩
    obtain ⟨ha', hc'⟩ := h.countable_mem ha hX hs hc
    exact ⟨ha', hs, hc'⟩
  · exact fun ⟨ha, hs, hc⟩ ↦ ⟨h.subset ha, hs, h.up hc⟩

/-- Admissibility in the extension implies admissibility in the ground model. -/
theorem admits (hX : X ∈ V) (hR : R ∈ V) (ha : Admits W X R) : Admits V X R := by
  have hf := finSubsetsIn_eq_of_subset h.subset hX
  have hc := h.cntSubsetsIn_eq hX
  have hi : ideal W X R = ideal V X R := by rw [ideal, ideal, hf, hc]
  obtain ⟨h₁, h₂, h₃, h₄⟩ := ha
  rw [hi, hf, h.cntSubsetsIn_eq (ideal_mem hX hR)] at h₂
  rw [hi, hf, hc] at h₃
  rw [hc, hf] at h₄
  refine ⟨h₁, h₂, h₃, fun b hb hu ↦ ?_⟩
  obtain ⟨hb, hs⟩ := (mem_powersetIn hX).mp hb
  exact h₄ b ((mem_powersetIn (h.subset hX)).mpr ⟨h.subset hb, hs⟩)
    fun h' ↦ hu (h.countable_mem (h.subset hb) hX hs h').2

/-- Extensions without new `ω₁`-sequences keep the thin set principle. -/
theorem thinSetPrincipleIn (ht : ThinSetPrincipleIn V) : ThinSetPrincipleIn W := by
  obtain ⟨X, hX, hs, he, hh⟩ := ht
  obtain ⟨g, hg, hg', -⟩ := hasBijectionIn_symm aleph1In_mem hX he
  have hu : SmallIn V X := ⟨g, hg, hg'⟩
  have hXW := h.subset hX
  obtain ⟨f, hf, he⟩ := he
  refine ⟨X, hXW, by rwa [realsIn, h.powersetIn_omega_eq],
    ⟨f, h.subset hf, by rwa [h.aleph1In_eq]⟩, fun R hR hr ha ↦ ?_⟩
  have hRV : R ∈ V := by
    have hm := (mem_powersetIn (prod_mem hXW hXW)).mpr ⟨hR, hr⟩
    rw [h.powersetIn_eq (prod_mem hX hX) (h.small_up (smallIn_prod hX hX hu hu))] at hm
    exact ((mem_powersetIn (prod_mem hX hX)).mp hm).1
  exact (hh R hRV hr (h.admits hX hRV ha)).mono h.subset h.aleph1In_eq hX

end NoNewAleph1Sequences

/-- In a model without Souslin trees, the last profile step keeps the thin set principle. -/
theorem LastStep.thinSetPrincipleIn {W N : CTM.{u}} (h : LastStep W N)
    (hT : ¬ ExistsBinarySouslinTreeIn W.carrier) (ht : ThinSetPrincipleIn W.carrier) :
    ThinSetPrincipleIn N.carrier := by
  cases h with
  | refl => exact ht
  | souslinTree hS hS' _ => exact (hT ⟨_, hS, hS'⟩).elim
  | collapse hG => exact (collapseAleph2_noNewAleph1Sequences W _ hG).thinSetPrincipleIn ht

end TopologyByExample.Forcing
