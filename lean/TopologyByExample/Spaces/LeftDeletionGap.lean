/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionVanMill
import Mathlib.Tactic.Linarith

/-!
# Cost estimates for deletions away from the endpoint

A set separated from the distinguished point by the nth dyadic
radius contributes only to the first n terms. The total cost is
countably subadditive.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open MeasureTheory
open scoped ENNReal

namespace Dyadic

theorem geometric (n : ℕ) : ∑ i ∈ Finset.range n, (2 : ℝ≥0∞) ^ i ≤ 2 ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, pow_succ, mul_two]
    exact add_le_add_left ih _

theorem gap {F : Set ℝ} {x : ℝ} (n : ℕ) (hf : F ⊆ Iio (x - radius n)) :
    cost x F ≤ 2 ^ n * volume F := by
  have hz (i : ℕ) (hi : i ∉ Finset.range n) : F ∩ window x i = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro y hy
    have hni := radius_anti.antitone (not_lt.mp (mt Finset.mem_range.mpr hi))
    exact (hf hy.1).not_ge ((sub_le_sub_left hni x).trans hy.2.1)
  unfold cost
  rw [tsum_eq_sum (s := Finset.range n) (fun i hi ↦ by simp [hz i hi])]
  refine le_trans ?_ (mul_le_mul_left (geometric n) (volume F))
  rw [Finset.sum_mul]
  exact Finset.sum_le_sum fun i _ ↦ mul_le_mul_right (measure_mono inter_subset_left) _

theorem subadditive (x : ℝ) (U : ℕ → Set ℝ) :
    cost x (⋃ n, U n) ≤ ∑' n, cost x (U n) := by
  unfold cost
  rw [tsum_comm (f := fun n i ↦ (2 : ℝ≥0∞) ^ i * volume (U n ∩ window x i))]
  apply tsum_le_tsum
  intro i
  dsimp only
  rw [iUnion_inter, ENNReal.tsum_mul_left]
  exact mul_le_mul_right (measure_iUnion_le _) _

/-- A family of sets supported strictly below the next but one window
has total cost bounded by four times its weighted measure sum. -/
theorem pieces {x : ℝ} {U : ℕ → Set ℝ}
    (ho : ∀ n, U n ⊆ Iio (x - radius (n + 2))) :
    cost x (⋃ n, U n) ≤ 4 * ∑' n, 2 ^ n * volume (U n) := by
  refine (subadditive x U).trans ?_
  rw [← ENNReal.tsum_mul_left]
  refine tsum_le_tsum fun n ↦ (gap (n + 2) (ho n)).trans_eq ?_
  rw [pow_add]
  ring

end Dyadic

end TopologyByExample.LeftDeletion
