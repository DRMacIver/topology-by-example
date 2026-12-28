/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointClosure
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Fan tightness tests for ideals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace System

variable {D : Type} (I : System D)

/-- Fan tightness at the extra point gives finite selections with positive union. -/
theorem finite_choices (hf : FanTightness .fin I.Domain) (A : ℕ → Set D)
    (ha : ∀ n, ¬ I.Small (A n)) :
    ∃ B : ℕ → Set D, (∀ n, B n ⊆ A n) ∧ (∀ n, (B n).Finite) ∧ ¬ I.Small (⋃ n, B n) := by
  obtain ⟨B, hb, hc, hd⟩ :=
    hf.out I.star (fun n ↦ I.point '' A n) fun n ↦ I.accumulates.mpr (ha n)
  refine ⟨fun n ↦ I.point ⁻¹' B n, fun n _ h ↦ I.injective.mem_set_image.mp (hb n h),
    fun n ↦ (show (B n).Finite from hc n).preimage I.injective.injOn,
    I.accumulates.mp (closure_mono ?_ hd)⟩
  intro y hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  obtain ⟨d, -, rfl⟩ := hb n hn
  exact ⟨d, mem_iUnion.mpr ⟨n, hn⟩, rfl⟩

/-- Strong fan tightness requires a positive transversal. -/
theorem single_choices (hf : FanTightness .one I.Domain) (A : ℕ → Set D)
    (ha : ∀ n, ¬ I.Small (A n)) :
    ∃ x : ℕ → D, (∀ n, x n ∈ A n) ∧ ¬ I.Small (range x) := by
  obtain ⟨B, hb, hc, hd⟩ :=
    hf.out I.star (fun n ↦ I.point '' A n) fun n ↦ I.accumulates.mpr (ha n)
  have he (n) : ∃ d ∈ A n, B n = {I.point d} := by
    obtain ⟨y, hy⟩ := hc n
    obtain ⟨d, h, rfl⟩ := hb n (hy ▸ mem_singleton y : y ∈ B n)
    exact ⟨d, h, hy⟩
  choose x hx he' using he
  refine ⟨x, hx, I.accumulates.mp (closure_mono ?_ hd)⟩
  intro y hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  rw [he'] at hn
  exact ⟨x n, mem_range_self n, (mem_singleton_iff.mp hn).symm⟩

end System

end TopologyByExample.IdealPoint
