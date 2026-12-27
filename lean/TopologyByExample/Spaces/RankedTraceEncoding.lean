/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceWords
public import TopologyByExample.Spaces.RankedTraceScale
public import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Tactic.Linarith

/-!
# The real encoding of the binary tree

The value of a branch is a uniformly convergent sum of
weighted indicators. Equal initial digits give a small difference.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

/-- Weighted indicator of a prefix. -/
noncomputable def piece (n : ℕ) (b : Branch) : ℝ := if bits b n then scale n else 0

theorem piece_bounds (n : ℕ) (b : Branch) : 0 ≤ piece n b ∧ piece n b ≤ scale n := by
  unfold piece
  split <;> simp [(scale_pos n).le]

theorem piece_continuous (n : ℕ) : Continuous (piece n) := by
  have hc := (continuous_apply n).comp continuous_bits
  exact (continuous_of_discreteTopology (f := fun b : Bool ↦
    if b then scale n else 0)).comp hc

/-- The real with a digit at each prefix of the branch. -/
noncomputable def code (b : Branch) : ℝ := ∑' n, piece n b

theorem code_continuous : Continuous code := by
  refine continuous_tsum piece_continuous scale_summable (fun n b ↦ ?_)
  simpa only [Real.norm_eq_abs, abs_of_nonneg (piece_bounds n b).1] using (piece_bounds n b).2

theorem difference (a b : Branch) (n : ℕ) :
    |code a - code b - ∑ i ∈ Finset.range n, (piece i a - piece i b)| ≤ 2 * scale n := by
  have hs (a : Branch) : Summable (fun i ↦ piece i a) :=
    Summable.of_nonneg_of_le (fun i ↦ (piece_bounds i a).1)
      (fun i ↦ (piece_bounds i a).2) scale_summable
  let f (i : ℕ) := piece i a - piece i b
  have h : ∑' i, f i = code a - code b := (hs a).tsum_sub (hs b)
  have hn (i : ℕ) : ‖f (i + n)‖ ≤ (1 / 2 : ℝ) ^ i * scale n := by
    rw [Real.norm_eq_abs]
    refine le_trans ?_ (scale_decay n i)
    dsimp [f]
    rw [abs_le]
    constructor <;> linarith [(piece_bounds (i + n) a).1, (piece_bounds (i + n) b).1,
      (piece_bounds (i + n) a).2, (piece_bounds (i + n) b).2]
  have ht := tsum_of_norm_bounded (summable_geometric_two.mul_right (scale n)).hasSum hn
  rw [Real.norm_eq_abs, tsum_mul_right, tsum_geometric_two] at ht
  have hsum : Summable f := (hs a).sub (hs b)
  rw [← h, ← hsum.sum_add_tsum_nat_add n, add_sub_cancel_left]
  exact ht

end TopologyByExample.RankedTrace
