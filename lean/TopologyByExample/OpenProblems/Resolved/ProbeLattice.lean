/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# A complete integer lattice in ℓ¹

At coordinate n allow multiples of 1/(n+1). The subgroup is closed,
hence complete. Single positive steps become arbitrarily small while
increasing the sum of all coordinates by exactly the distance moved.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

/-- The ambient Banach space. -/
abbrev L := lp (fun _ : ℕ ↦ ℝ) 1

/-- The reciprocal of the step size. -/
def weight (n : ℕ) : ℝ := n + 1

theorem weight_pos (n : ℕ) : 0 < weight n := by unfold weight; positivity

/-- The integer lattice at scale 1/(n+1). -/
def lattice : AddSubgroup L where
  carrier := {x | ∀ n, weight n * x n ∈ range ((↑) : ℤ → ℝ)}
  zero_mem' n := ⟨0, by simp⟩
  add_mem' {x y} hx hy n := by
    obtain ⟨i, hi⟩ := hx n
    obtain ⟨j, hj⟩ := hy n
    refine ⟨i + j, ?_⟩
    change (↑(i + j) : ℝ) = weight n * (x n + y n)
    rw [Int.cast_add, hi, hj, mul_add]
  neg_mem' {x} hx n := by
    obtain ⟨i, hi⟩ := hx n
    refine ⟨-i, ?_⟩
    change (↑(-i) : ℝ) = weight n * -(x n)
    rw [Int.cast_neg, hi, mul_neg]

/-- Rows of the Heisenberg group. -/
abbrev E := ↥lattice

theorem eval_cont (n : ℕ) : Continuous (fun x : L ↦ x n) :=
  (lp.lipschitzWith_one_eval 1 n).continuous

theorem closed_lattice : IsClosed (lattice : Set L) := by
  change IsClosed {x : L | ∀ n, weight n * x n ∈ range ((↑) : ℤ → ℝ)}
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ Real.isClosed_range_intCast.preimage
    (continuous_const.mul (eval_cont n))

instance : CompleteSpace E := closed_lattice.isComplete.completeSpace_coe

/-- The integer in the indicated coordinate of a row. -/
def coeff (n : ℕ) : E →+ ℤ :=
  AddMonoidHom.mk' (fun x : E ↦ (x.property n).choose) fun x y ↦ by
    apply Int.cast_injective (α := ℝ)
    rw [Int.cast_add, (x.property n).choose_spec, (y.property n).choose_spec,
      ((x + y).property n).choose_spec, ← mul_add]
    rfl

theorem coeff_cast (n : ℕ) (x : E) : (coeff n x : ℝ) = weight n * x.val n :=
  (x.property n).choose_spec

theorem coeff_cont (n : ℕ) : Continuous (coeff n) := by
  apply Int.isClosedEmbedding_coe_real.isEmbedding.continuous_iff.mpr
  simp only [comp_def, coeff_cast]
  exact continuous_const.mul ((eval_cont n).comp continuous_subtypeVal)

theorem coeff_zero {x : E} (h : ∀ n, coeff n x = 0) : x = 0 := by
  apply Subtype.ext
  apply lp.ext
  funext n
  apply mul_left_cancel₀ (weight_pos n).ne'
  change weight n * x.val n = weight n * 0
  rw [← coeff_cast, h n, Int.cast_zero, mul_zero]

/-- One positive step at coordinate n. -/
def step (n : ℕ) : E :=
  ⟨lp.single 1 n (1 / weight n), by
    intro i
    by_cases h : i = n
    · subst i
      refine ⟨1, ?_⟩
      rw [lp.single_apply_self, mul_one_div_cancel (weight_pos n).ne', Int.cast_one]
    · exact ⟨0, by rw [lp.single_apply_ne _ _ _ h, mul_zero, Int.cast_zero]⟩⟩

theorem norm_step (n : ℕ) : ‖step n‖ = 1 / weight n := by
  change ‖(lp.single 1 n (1 / weight n) : L)‖ = _
  rw [lp.norm_single zero_lt_one, Real.norm_eq_abs, abs_of_pos (one_div_pos.mpr (weight_pos n))]

theorem step_pos (n : ℕ) : 0 < ‖step n‖ := by
  rw [norm_step]
  exact one_div_pos.mpr (weight_pos n)

theorem step_tendsto : Tendsto step atTop (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  simp only [norm_step, weight]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- The continuous additive sum of all coordinates. -/
def height (x : E) : ℝ := lp.tsumCLM ℝ ℕ ℝ x.val

theorem height_le (x : E) : height x ≤ ‖x‖ :=
  le_trans (le_abs_self _) (lp.norm_tsum_le x.val)

theorem height_step (x : E) (n : ℕ) : height (x + step n) = height x + ‖step n‖ := by
  change (lp.tsumCLM ℝ ℕ ℝ) (x.val + (step n).val) = _
  rw [map_add, norm_step]
  apply congrArg ((height x) + ·)
  change ∑' i, (lp.single 1 n (1 / weight n) : L) i = _
  rw [tsum_eq_single n (fun i h ↦ lp.single_apply_ne _ _ _ h), lp.single_apply_self]

theorem hasSum_norm (x : E) : HasSum (fun n ↦ |x.val n|) ‖x‖ := by
  simpa using lp.hasSum_norm (p := 1) (by simp) x.val

end TopologyByExample.OpenProblems.Resolved.Probe
