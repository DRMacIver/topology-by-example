/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAxisSegment
public import TopologyByExample.Theorems.FixedPointSquareFinite

/-!
# Avoiding the horizontal segment and a finite set

First avoid the segment in the unsplit coordinates. The complement
of the segment is open, so a finite succession of small perturbations
there still avoids it. Keep a prescribed closed part of the square
fixed throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ}

/-- Modify a square relative to Q so that on A it misses the segment
and a finite set. The only restriction is avoidance on A ∩ Q. -/
theorem square_axis_avoidance (hn : 2 ≤ n) {F : Set (Space n)} (hf : F.Finite)
    {A Q : Set (I × I)} (ha : IsClosed A) (hq : IsClosed Q)
    {u : I × I → Space n} (hu : Continuous u) (h : ∀ p ∈ A ∩ Q, u p ∉ axisSegment n ∪ F) :
    ∃ v : I × I → Space n, Continuous v ∧ EqOn v u Q ∧ ∀ p ∈ A, v p ∉ axisSegment n ∪ F := by
  let d := splitAxes n
  let L := d.symm '' axisSegment n
  have hl : IsCompact L := (axisSegment_compact n).image d.symm.continuous
  have hsub : ∀ y ∈ L, ∃ s : ℝ, y = s • horizontal n := by
    rintro _ ⟨_, ⟨s, -, rfl⟩, rfl⟩
    exact ⟨s, d.symm_apply_eq.mpr (horizontal_apply n s).symm⟩
  obtain ⟨i, hi⟩ := horizontal_zero n
  have hm : 4 ≤ 2 + n := by omega
  have hL : ∀ p ∈ A ∩ Q, d.symm (u p) ∉ L :=
    fun p hp h' ↦ h p hp (Or.inl (d.symm.injective.mem_set_image.mp h'))
  obtain ⟨q, hc, he, hm', -⟩ := relative_square_near hm hi hl hsub ha hq
    (d.symm.continuous.comp hu) hL one_pos
  have hF (p) (hp : p ∈ A ∩ Q) : q p ∉ d.symm '' F := by
    rw [he hp.2, Function.comp_apply]
    exact fun h' ↦ h p hp (Or.inr (d.symm.injective.mem_set_image.mp h'))
  obtain ⟨w, hw, hw', hs, hmiss⟩ := relative_square_finite hm ha hq hl.isClosed.isOpen_compl
    hc (fun p hp ↦ hm' p hp) (hf.image d.symm) hF
  refine ⟨d ∘ w, d.continuous.comp hw, fun p hp ↦ ?_, fun p hp h' ↦ ?_⟩
  · rw [Function.comp_apply, hw' hp, he hp, Function.comp_apply, d.apply_symm_apply]
  rcases h' with h' | h'
  · exact hs hp ⟨_, h', d.symm_apply_apply _⟩
  exact hmiss p hp ⟨_, h', d.symm_apply_apply _⟩

end TopologyByExample.FixedPointIndex.ChartStrip
