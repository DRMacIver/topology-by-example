/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Envelopes

/-!
# Simultaneous avoidance modulo null sets

To meet a countable family of requests choose one small envelope per request.
The envelopes themselves form a rapid sequence. The complement of their
clipped union answers every request.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f F : ZFSet.{u}}

/-- Every sufficiently late term misses the distinguished set modulo null sets. -/
def Escapes (f T : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, i ∉ k → Null (apply f i ∩ T)

theorem def_escapes : Definable2 V Escapes := by unfold Escapes; zfdef [def_null]

/-- The requests to be listed under CH. -/
def jobs (V : Set ZFSet.{u}) [TransitiveModel V] :=
  ZFSet.sep (fun f ↦ ∀ k ∈ ZFSet.omega, Tiny (fine k) (apply f k))
    (funsIn V ZFSet.omega (codes V))

theorem jobs_mem : jobs V ∈ V :=
  sep_mem_of_definable (by unfold fine; zfdef [def_tiny]) (funsIn_mem omega_mem codes_mem)

theorem mem_jobs : f ∈ jobs V ↔ Rapid V f := by
  rw [jobs, ZFSet.mem_sep, mem_funsIn omega_mem codes_mem]
  exact ⟨fun h ↦ ⟨h.1.1, h.1.2, h.2⟩, fun h ↦ ⟨⟨h.mem, h.func⟩, h.small⟩⟩

theorem simultaneous (hm : F ∈ V) (hc : IsCountableIn V F) (hs : F ⊆ jobs V) :
    ∃ T ∈ codes V, ¬ Null T ∧ ∀ f ∈ F, Escapes f T := by
  obtain ⟨r, hr, hi⟩ := hc
  obtain ⟨g, hg, hf, he⟩ := exists_selector_of_definable (M := V) omega_mem codes_mem
    (P := fun k S ↦ Tiny (fine k) S ∧ ∀ f ∈ F, apply r f = k →
      ∀ i ∈ ZFSet.omega, i ∉ fine k → Null (apply f i \ S))
    (by simp only [fine, diff_eq]; zfdef [def_tiny, def_null]) (by
      intro k hk
      by_cases h : ∃ f ∈ F, apply r f = k
      · obtain ⟨f, hf, hfk⟩ := h
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
        have hff := mem_jobs.mp (hs hf)
        refine ⟨_, mem_codes.mpr (hff.envelope_code (m + 2)), hff.envelope_tiny (m + 2),
          fun f' hf' h' i hi' hn ↦ ?_⟩
        obtain rfl := hi.apply_inj hf' hf (h'.trans hfk.symm)
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hi'
        exact hff.covers_late (le_of_not_gt fun h ↦ hn (zfNat_mem_iff.mpr h))
      exact ⟨∅, mem_codes.mpr code_bot, null_empty _ (fine_mem hk), fun f hf he ↦
        (h ⟨f, hf, he⟩).elim⟩)
  have hg' : Rapid V g := ⟨hg, hf, fun k hk ↦ (he k hk).1⟩
  refine ⟨_, mem_codes.mpr (code_top.diff (hg'.envelope_code 0)), hg'.survives, fun f h ↦ ?_⟩
  obtain ⟨m, hv⟩ := mem_omega_iff.mp (apply_mem_codomain hi.1 h)
  refine ⟨_, fine_mem (zfNat_mem_omega m), fun i hi' hn ↦ ?_⟩
  have h₁ := (he _ (zfNat_mem_omega m)).2 f h hv i hi' hn
  have h₂ := hg'.covers_late (Nat.zero_le m)
  refine (h₁.union h₂).mono fun s hx ↦ ?_
  simp only [ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_inter] at hx ⊢
  tauto

end TopologyByExample.Forcing.LabelCovers.Build
