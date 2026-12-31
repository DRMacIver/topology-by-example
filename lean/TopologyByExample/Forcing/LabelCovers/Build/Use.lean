/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Marks

/-!
# Using the avoidance property

Any definable choice of sufficiently small errors gives a request.
Above its bound, those errors disappear on each distinguished set after
a finite number of terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}

theorem Marks.avoid (h : Marks V H) (hd : Definable2 V P)
    (ht : ∀ k ∈ ZFSet.omega, ∃ T ∈ codes V, Tiny (fine k) T ∧ P k T) :
    ∃ b ∈ aleph1In V, ∀ d ∈ aleph1In V, d ∉ b →
      ∃ L : ℕ, ∀ n ≥ L, ∃ T ∈ codes V, P (zfNat n) T ∧
        ∀ U ∈ label V T, U ∉ apply H d := by
  obtain ⟨f, hm, hf, he⟩ := exists_selector_of_definable (M := V) omega_mem codes_mem
    (P := fun k T ↦ Tiny (fine k) T ∧ P k T) (by unfold fine; zfdef [def_tiny, hd]) ht
  obtain ⟨b, hb, hh⟩ := h.late f (mem_jobs.mpr ⟨hm, hf, fun k hk ↦ (he k hk).1⟩)
  refine ⟨b, hb, fun d ha hn ↦ ?_⟩
  obtain ⟨k, hk, hu⟩ := hh d ha hn
  obtain ⟨L, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨L, fun n hle ↦ ⟨_, apply_mem_codomain hf (zfNat_mem_omega n),
    (he _ (zfNat_mem_omega n)).2, hu _ (zfNat_mem_omega n) fun h' ↦
      hle.not_gt (zfNat_mem_iff.mp h')⟩⟩

end TopologyByExample.Forcing.LabelCovers.Build
