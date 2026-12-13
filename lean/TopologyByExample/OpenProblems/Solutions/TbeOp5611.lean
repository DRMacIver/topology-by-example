/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedDEF

/-!
# TBE-OP-5611: the complement of the fourteen-set example is not homogeneous

The complement in `ℝ` of the subset giving fourteen closure–complement sets contains the point
`3` as an isolated point (the open intervals `(2, 3)` and `(3, 4)` are removed), while every point
above `8` lies in a whole interval of the complement and so is not isolated. A homeomorphism
carries isolated points to isolated points, so no homeomorphism maps `3` to `10`. A short
argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5611

open TopologyByExample TopologyByExample.OpenProblems Set Filter Topology
open ClosureComplementSubsets ReciprocalSubsets

private theorem reciprocal_le_one (n : ℕ) : reciprocal n ≤ 1 := by
  unfold reciprocal
  rw [div_le_one (by positivity)]
  linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

private theorem not_mem_original_of_gt {x : ℝ} (hx : 8 < x) : x ∉ original := by
  rintro ((((⟨n, rfl⟩ | h) | ⟨_, h⟩) | ((h | h) | h)))
  · linarith [reciprocal_le_one n]
  · rw [mem_singleton_iff] at h; linarith
  · exact absurd h.2 (by linarith)
  · exact absurd h.2 (by linarith)
  · exact absurd h.2 (by linarith)
  · exact absurd h.2 (by linarith)

private theorem three_not_mem : (3 : ℝ) ∉ original := by
  rintro ((((⟨n, hn⟩ | h) | ⟨_, h⟩) | ((h | h) | h)))
  · linarith [reciprocal_le_one n]
  · rw [mem_singleton_iff] at h; norm_num at h
  · exact absurd h.1 (by norm_num)
  · exact absurd h.2 (by norm_num)
  · exact absurd h.1 (by norm_num)
  · exact absurd h.1 (by norm_num)

private def three : ComplementSpace := ⟨3, three_not_mem⟩

private def ten : ComplementSpace := ⟨10, not_mem_original_of_gt (by norm_num)⟩

private theorem isOpen_three : IsOpen ({three} : Set ComplementSpace) := by
  have heq : ({three} : Set ComplementSpace) = Subtype.val ⁻¹' Ioo 2 4 := by
    ext ⟨x, hx⟩
    simp only [mem_singleton_iff, mem_preimage, mem_Ioo, three, Subtype.mk.injEq]
    constructor
    · rintro rfl; norm_num
    · rintro ⟨h2, h4⟩
      by_contra hne
      rcases lt_or_gt_of_ne hne with h | h
      · exact hx (Or.inr (Or.inl (Or.inl ⟨h2, h⟩)))
      · exact hx (Or.inr (Or.inl (Or.inr ⟨h, h4⟩)))
  rw [heq]
  exact isOpen_Ioo.preimage continuous_subtypeVal

private theorem not_isOpen_ten : ¬IsOpen ({ten} : Set ComplementSpace) := by
  intro hopen
  let u : ℕ → ComplementSpace := fun n ↦
    ⟨10 + 1 / ((n : ℝ) + 1), not_mem_original_of_gt
      (by have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
          linarith)⟩
  have hu : Tendsto u atTop (𝓝 ten) := by
    rw [tendsto_subtype_rng]
    have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_add 10
    simpa [u, ten] using this
  obtain ⟨n, hn⟩ := (hu.eventually (hopen.mem_nhds rfl)).exists
  have h := congrArg Subtype.val (mem_singleton_iff.1 hn)
  simp only [u, ten] at h
  have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  linarith

/-- TBE-OP-5611: the complement of the fourteen-set example is not homogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchFourteenSetComplementHasHomogeneous := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out three ten
  apply not_isOpen_ten
  have := h.isOpenMap _ isOpen_three
  rwa [image_singleton, hh] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp5611
