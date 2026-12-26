/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.Combine

/-!
# Extending a consistent family

A single scheme on a common level witnesses the consistency of the steps
it covers. Each finite family of instances reduces to a finite family of
requests in that scheme.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

namespace Scheme

variable {Γ E : ZFSet.{u} → ZFSet.{u} → Prop} {t : Set ZFSet.{u}}

/-- Positivity for finitely many consequences of a scheme. -/
theorem consequences (h : Capture.Trace.Scheme S B P Γ) (hp : Positive S B P)
    (ht : t.Finite) (he : ∀ z ∈ t, ∃ u ∈ S, ∀ l ∈ ZFSet.omega, Γ u l → E z l) :
    P (fun l ↦ ∀ z ∈ t, E z l) := by
  choose! f hf hh using he
  let d := ZFSet.sep (· ∈ f '' t) S
  have hd : Small S d :=
    ⟨(ht.image f).subset fun _ hz ↦ (ZFSet.mem_sep.mp hz).2, ZFSet.sep_subset⟩
  exact hp.mono (h.joint d hd) fun l hl ha z hz ↦
    hh z hz l hl (ha _ (ZFSet.mem_sep.mpr ⟨hf z hz, z, hz, rfl⟩))

end Scheme

/-- A scheme also covers itself. -/
theorem Covers.insert (h : Covers S π β b C) (T : Levels V Ω π) (hβ : β ∈ Ω) :
    Covers S π β b (insert (ZFSet.pair β b) C) := by
  intro α g hh
  rcases ZFSet.mem_insert_iff.mp hh with e | hx
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨fun _ h ↦ h, fun u hu ↦ ⟨u, hu, fun l hl h ↦ by simpa only [T.refl _ hβ _ hl] using h⟩⟩
  exact h _ _ hx

namespace Context

variable (K : Context V S X B Ω π P I)
include K

/-- One scheme covering a set of steps witnesses its consistency. -/
theorem consistent_of_covers (hs : C ⊆ ZFSet.prod Ω B) (hβ : β ∈ Ω)
    (hb : Scheme S B P (row b)) (hc : Covers S π β b C) :
    Consistent S B Ω π P C where
  sub := hs
  joint t ht ha γ hγ he := by
    have hh {z} (hz : z ∈ t) :
        level z ∈ Ω ∧ level z ⊆ β ∧ Requires S b (holds π β z) := by
      obtain ⟨x, hx, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ha z hz)
      obtain ⟨α, hα, g, -, rfl⟩ := ZFSet.mem_prod.mp (hs hx)
      obtain ⟨hαβ, hr⟩ := hc _ _ hx
      obtain ⟨v, hv, hr'⟩ := hr u hu
      refine ⟨by simpa only [level, unpack_pair] using hα,
        by simpa only [level, unpack_pair] using hαβ, v, hv, ?_⟩
      exact fun l hl h ↦ holds_inst.mpr (hr' l hl h)
    have hp : P (fun l ↦ ∀ z ∈ t, holds π β z l) :=
      Scheme.consequences hb K.positive ht (fun _ hz ↦ (hh hz).2.2)
    rcases K.levels.total hβ hγ with h | h
    · refine K.positive.mono ((K.stable γ hγ β hβ h _).mpr hp) ?_
      intro l hl ha' z hz
      unfold holds
      rw [← K.levels.comp γ hγ β hβ _ (hh hz).1 (hh hz).2.1 h _ hl]
      exact ha' z hz
    refine (K.stable β hβ γ hγ h _).mp (K.positive.mono hp ?_)
    intro l hl ha' z hz
    unfold holds
    rw [K.levels.comp β hβ γ hγ _ (hh hz).1 (he _ hz) h _ hl]
    exact ha' z hz

/-- Add a covering scheme. -/
theorem extend (hs : C ⊆ ZFSet.prod Ω B) (hβ : β ∈ Ω)
    (hb : b ∈ B) (hv : Scheme S B P (row b)) (hc : Covers S π β b C) :
    Consistent S B Ω π P (insert (ZFSet.pair β b) C) := by
  refine K.consistent_of_covers ?_ hβ hv (hc.insert K.levels hβ)
  intro x hx
  rcases ZFSet.mem_insert_iff.mp hx with rfl | h
  · exact ZFSet.pair_mem_prod.mpr ⟨hβ, hb⟩
  exact hs h

/-- Start with a prescribed scheme at any chosen level. -/
theorem singleton (hβ : β ∈ Ω) (hb : b ∈ B) (hv : Scheme S B P (row b)) :
    Consistent S B Ω π P {ZFSet.pair β b} :=
  K.extend (C := ∅) (by simp) hβ hb hv (by simp [Covers])

end Context

end TopologyByExample.Forcing.CaptureGuides
