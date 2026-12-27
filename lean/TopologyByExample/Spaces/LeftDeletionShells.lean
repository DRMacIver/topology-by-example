/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionGap
import Mathlib.Tactic.Linarith

/-!
# The annular and nested versions of van Mill's test

The weighted sum on closed dyadic shells gives the same ideal as
the sum on nested windows. The comparison also applies to small
open enlargements of the individual shell traces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open MeasureTheory
open scoped ENNReal

namespace Dyadic

noncomputable section

/-- The closed dyadic shell of index n below x. -/
def shell (x : ℝ) (n : ℕ) := Icc (x - radius n) (x - radius (n + 1))

theorem shell_window (x : ℝ) (n : ℕ) : shell x n ⊆ window x n :=
  fun _ h ↦ ⟨h.1, h.2.trans_lt (sub_lt_self _ (radius_pos _))⟩

theorem shell_gap (x : ℝ) (n : ℕ) : shell x n ⊆ Iio (x - radius (n + 2)) :=
  fun _ h ↦ h.2.trans_lt (sub_lt_sub_left (radius_anti (Nat.lt_succ_self (n + 1))) _)

theorem shell_cover {x y : ℝ} (hy : y ∈ window x 0) : ∃ n, y ∈ shell x n := by
  have h₁ : x - 1 ≤ y := by simpa [radius] using hy.1
  obtain ⟨n, ha, hb⟩ := exists_nat_pow_near_of_lt_one (sub_pos.mpr hy.2)
    (by linarith) (by norm_num : (0 : ℝ) < 1 / 2) (by norm_num)
  refine ⟨n, ?_⟩
  unfold shell radius
  constructor <;> linarith

/-- Only the part of a set in the first window affects the cost. -/
theorem near {x : ℝ} {F G : Set ℝ} (h : F ∩ window x 0 ⊆ G) : cost x F ≤ cost x G := by
  apply tsum_le_tsum
  intro n
  apply mul_le_mul_right
  apply measure_mono
  intro y hy
  have hn : x - radius 0 ≤ y :=
    (sub_le_sub_left (radius_anti.antitone (Nat.zero_le n)) x).trans hy.2.1
  exact ⟨h ⟨hy.1, hn, hy.2.2⟩, hy.2⟩

theorem shells (x : ℝ) (F : Set ℝ) :
    cost x F < ∞ ↔ (∑' n : ℕ, 2 ^ n * volume (F ∩ shell x n)) < ∞ := by
  constructor
  · intro hf
    exact lt_of_le_of_lt (tsum_le_tsum fun n ↦
      mul_le_mul_right (measure_mono (inter_subset_inter_right _ (shell_window x n))) _) hf
  · intro hs
    let U (n) := F ∩ shell x n
    have hu : F ∩ window x 0 ⊆ ⋃ n, U n := by
      intro y hy
      obtain ⟨n, hn⟩ := shell_cover hy.2
      exact mem_iUnion.mpr ⟨n, hy.1, hn⟩
    have hg (n) : U n ⊆ Iio (x - radius (n + 2)) :=
      inter_subset_right.trans (shell_gap _ _)
    exact (near hu).trans_lt ((pieces hg).trans_lt (ENNReal.mul_lt_top (by norm_num) hs))

end

end Dyadic

end TopologyByExample.LeftDeletion
