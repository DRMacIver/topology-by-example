/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProbeColumns
import Mathlib.Analysis.Normed.Lp.lpHolder
import Mathlib.Analysis.Normed.Operator.Mul
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
import Mathlib.Tactic.Ring

/-!
# An integer pairing with values in the probe group

Pair a lattice row against a finite central column using the integer
coefficients of the row. At any fixed probe the result is exactly the
usual continuous pairing of ℓ¹ against ℓ∞.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

/-- Integer evaluation of a column against a lattice row. -/
def pair (x : E) (y : F) : Z := y.sum fun n z ↦ coeff n x • z

theorem pair_add (x x' : E) (y : F) : pair (x + x') y = pair x y + pair x' y := by
  simp only [pair, Finsupp.sum, map_add, add_smul, Finset.sum_add_distrib]

theorem add_pair (x : E) (y y' : F) : pair x (y + y') = pair x y + pair x y' :=
  Finsupp.sum_add_index' (fun _ ↦ smul_zero _) (fun _ _ _ ↦ smul_add ..)

theorem pair_zero (x : E) : pair x 0 = 0 := by simp [pair]
theorem zero_pair (y : F) : pair 0 y = 0 := by simp [pair]

theorem pair_neg (x : E) (y : F) : pair (-x) y = -pair x y := by
  apply eq_neg_of_add_eq_zero_left
  rw [← pair_add, neg_add_cancel, zero_pair]

theorem neg_pair (x : E) (y : F) : pair x (-y) = -pair x y := by
  apply eq_neg_of_add_eq_zero_left
  rw [← add_pair, neg_add_cancel, pair_zero]

theorem pair_val (x : E) (y : F) (i : I) :
    (probe i (pair x y) : ℝ) = ∑' n, x.val n * scan y i n := by
  have hz (n : ℕ) (hn : n ∉ y.support) : x.val n * scan y i n = 0 := by
    simp [scan_apply, Finsupp.notMem_support_iff.mp hn]
  rw [pair, Finsupp.sum, map_sum, Rat.cast_sum, tsum_eq_sum hz]
  refine Finset.sum_congr rfl fun n _ ↦ ?_
  rw [map_zsmul, zsmul_eq_mul, Rat.cast_mul, Rat.cast_intCast, coeff_cast, scan_apply]
  ring

private def dual : L →L[ℝ] D →L[ℝ] ℝ :=
  lp.dualPairing 1 ⊤ (fun _ : ℕ ↦ ContinuousLinearMap.mul ℝ ℝ) (K := 1)
    (fun _ ↦ by simp)

theorem pair_cont : Continuous (fun p : E × F ↦ pair p.1 p.2) := by
  apply values_emb.continuous_iff.mpr
  apply continuous_pi
  intro i
  apply Rat.isEmbedding_coe_real.continuous_iff.mpr
  have hd : Continuous (fun p : E × F ↦ dual p.1.val (scan p.2 i)) :=
    (dual.continuous.comp (continuous_subtypeVal.comp continuous_fst)).clm_apply
      ((scan_cont i).comp continuous_snd)
  exact hd.congr fun p ↦ (pair_val p.1 p.2 i).symm

end TopologyByExample.OpenProblems.Resolved.Probe
