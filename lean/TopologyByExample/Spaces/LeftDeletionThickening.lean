/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionShells
public import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Open enlargement of a small left set

Enlarge each closed-shell trace by outer regularity and keep the
enlargement disjoint from all sufficiently deep windows. The gap
estimate then controls the total cost.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open MeasureTheory
open scoped ENNReal

namespace Dyadic

private theorem summable_error {f g : ℕ → ℝ≥0∞} (hf : ∑' n, 2 ^ n * f n < ∞)
    (hg : ∀ n, g n ≤ f n + ((2 : ℝ≥0∞)⁻¹ * 2⁻¹) ^ n) :
    ∑' n, 2 ^ n * g n < ∞ := by
  have he (n : ℕ) : (2 : ℝ≥0∞) ^ n * g n ≤ 2 ^ n * f n + (2⁻¹) ^ n := by
    refine (mul_le_mul_right (hg n) _).trans_eq ?_
    have hh : (2 : ℝ≥0∞) * 2⁻¹ = 1 := ENNReal.mul_inv_cancel (by norm_num) (by norm_num)
    rw [mul_add, ← mul_pow, ← mul_assoc, hh, one_mul]
  refine lt_of_le_of_lt (tsum_le_tsum he) ?_
  rw [tsum_add, ENNReal.tsum_geometric_two]
  exact ENNReal.add_lt_top.mpr ⟨hf, by norm_num⟩

theorem enlarge {x : ℝ} {F : Set ℝ} (hf : cost x F < ∞) (hl : F ⊆ Iio x) :
    ∃ O : Set ℝ, F ⊆ O ∧ IsOpen O ∧ O ⊆ Iio x ∧ cost x O < ∞ := by
  have hW (n : ℕ) := (F ∩ shell x n).exists_isOpen_le_add volume
    (ε := ((2 : ℝ≥0∞)⁻¹ * 2⁻¹) ^ n)
    (pow_ne_zero _ (mul_ne_zero (ENNReal.inv_ne_zero.mpr (by norm_num))
      (ENNReal.inv_ne_zero.mpr (by norm_num))))
  choose W hw ho hm using hW
  let U (n) := W n ∩ Iio (x - radius (n + 2))
  have hg (n) : U n ⊆ Iio (x - radius (n + 2)) := inter_subset_right
  have hs (n) : F ∩ shell x n ⊆ U n :=
    subset_inter (hw n) (inter_subset_right.trans (shell_gap x n))
  have hu : cost x (⋃ n, U n) < ∞ := by
    apply (pieces hg).trans_lt
    apply ENNReal.mul_lt_top (by norm_num)
    exact summable_error ((shells x F).mp hf) fun n ↦
      (measure_mono (show U n ⊆ W n from inter_subset_left)).trans (hm n)
  let O := Iio (x - radius 0) ∪ ⋃ n, U n
  refine ⟨O, ?_, isOpen_Iio.union (isOpen_iUnion fun n ↦ (ho n).inter isOpen_Iio), ?_, ?_⟩
  · intro y hy
    rcases lt_or_ge y (x - radius 0) with ht | ht
    · exact Or.inl ht
    obtain ⟨n, hn⟩ := shell_cover (show y ∈ window x 0 from ⟨ht, hl hy⟩)
    exact Or.inr (mem_iUnion.mpr ⟨n, hs n ⟨hy, hn⟩⟩)
  · rintro y (hy | hy)
    · exact hy.trans (sub_lt_self _ (radius_pos 0))
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact (hg n hn).trans (sub_lt_self _ (radius_pos _))
  · apply lt_of_le_of_lt _ hu
    apply near
    rintro y ⟨h | h, ht⟩
    · exact (h.not_ge ht.1).elim
    exact h

end Dyadic

end TopologyByExample.LeftDeletion
