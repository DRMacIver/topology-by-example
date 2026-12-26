/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeShift
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Pushing boxes into a hyperplane of the Hilbert cube

Let `M` be a sequence of numbers. There is a homeomorphism of the Hilbert cube onto the product of
an interval and a Hilbert cube, such that for every point whose coordinates are translations of the
middle by numbers `r k` with `|r k| ≤ M k`, the first coordinate of the image is the middle of the
interval and the other coordinates are not end points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

/-- The Hilbert cube. -/
abbrev Cube : Type := ℕ → Seg

section Push

variable (M : ℕ → ℝ)

private noncomputable def bd (k : ℕ) : ℝ := |M k| + 1
private noncomputable def wt (k : ℕ) : ℝ := 2 ^ (k + 1) * bd M (k + 1)
/-- Bounds for the remainders. -/
private noncomputable def eps : ℕ → ℝ
  | 0 => bd M 0
  | k + 1 => (1 / 2) ^ (k + 1)

private theorem bd_pos (k : ℕ) : 0 < bd M k := by unfold bd; positivity
private theorem wt_pos (k : ℕ) : 0 < wt M k := mul_pos (by positivity) (bd_pos M _)
private theorem eps_pos (k : ℕ) : 0 < eps M k := by
  cases k with
  | zero => exact bd_pos M 0
  | succ k => unfold eps; positivity

private noncomputable def lim (k : ℕ) : ℝ := bd M (k + 1) + wt M k * eps M k

private theorem lim_pos (k : ℕ) : 0 < lim M k :=
  _root_.add_pos (bd_pos M _) (mul_pos (wt_pos M k) (eps_pos M k))

private noncomputable def beta (k : ℕ) (y : Seg) : ℝ := (wt M k)⁻¹ * cl (lim M k) y

private theorem continuous_beta (k : ℕ) : Continuous (beta M k) :=
  continuous_const.mul (continuous_cl (lim_pos M k).le)

private theorem bound_eq (k : ℕ) : (wt M k)⁻¹ * lim M k = (1 / 2) ^ (k + 1) + eps M k := by
  have h1 := (bd_pos M (k + 1)).ne'
  have h2 := (wt_pos M k).ne'
  rw [lim, mul_add, inv_mul_cancel_left₀ h2, wt, mul_inv, mul_assoc, inv_mul_cancel₀ h1, mul_one,
    one_div, inv_pow]

private theorem norm_beta_le (k : ℕ) (y : Seg) : ‖beta M k y‖ ≤ (1 / 2) ^ (k + 1) + eps M k := by
  rw [Real.norm_eq_abs, beta, abs_mul, abs_of_pos (inv_pos.2 (wt_pos M k)), ← bound_eq]
  exact mul_le_mul_of_nonneg_left (abs_cl_le (lim_pos M k).le y) (inv_pos.2 (wt_pos M k)).le

private theorem summable_bound : Summable fun k ↦ (1 / 2 : ℝ) ^ (k + 1) + eps M k := by
  have h1 : Summable fun k : ℕ ↦ (1 / 2 : ℝ) ^ (k + 1) :=
    (summable_nat_add_iff 1).2 summable_geometric_two
  exact h1.add ((summable_nat_add_iff 1).1 h1)

private theorem summable_beta (y : Cube) : Summable fun k ↦ beta M k (y k) :=
  .of_norm_bounded (summable_bound M) fun k ↦ norm_beta_le M k _

private noncomputable def zee (x : Cube) : ℕ → Seg
  | 0 => x 0
  | k + 1 => add (-beta M k (add (wt M k * cl (eps M k) (zee x k)) (x (k + 1)))) (zee x k)

private noncomputable def shift (x : Cube) (k : ℕ) : Seg :=
  add (wt M k * cl (eps M k) (zee M x k)) (x (k + 1))

private theorem zee_succ (x : Cube) (k : ℕ) :
    zee M x (k + 1) = add (-beta M k (shift M x k)) (zee M x k) := rfl

private noncomputable def tail (y : Cube) (k : ℕ) : ℝ := ∑' j, beta M (j + k) (y (j + k))

private theorem tail_succ (y : Cube) (k : ℕ) :
    tail M y k = beta M k (y k) + tail M y (k + 1) := by
  have := ((summable_nat_add_iff k).2 (summable_beta M y)).tsum_eq_zero_add
  simp only [zero_add] at this
  rw [tail, this, tail]
  congr 2
  funext j
  rw [show j + 1 + k = j + (k + 1) by ring]

private theorem continuous_tail (k : ℕ) : Continuous fun y ↦ tail M y k :=
  continuous_tsum (fun j ↦ (continuous_beta M (j + k)).comp (continuous_apply (j + k)))
    ((summable_nat_add_iff k).2 (summable_bound M)) fun _ _ ↦ norm_beta_le M _ _

private noncomputable def back (p : Seg × Cube) : Cube
  | 0 => add (tail M p.2 0) p.1
  | k + 1 => add (-(wt M k * cl (eps M k) (add (tail M p.2 k) p.1))) (p.2 k)

private theorem continuous_back : Continuous (back M) := by
  have h (k : ℕ) : Continuous fun p : Seg × Cube ↦ add (tail M p.2 k) p.1 :=
    continuous_add.comp (((continuous_tail M k).comp continuous_snd).prodMk continuous_fst)
  refine continuous_pi fun k ↦ ?_
  cases k with
  | zero => exact h 0
  | succ k =>
    exact continuous_add.comp ((continuous_const.mul
      ((continuous_cl (eps_pos M k).le).comp (h k))).neg.prodMk
        ((continuous_apply k).comp continuous_snd))

private theorem zee_back (p : Seg × Cube) (k : ℕ) :
    zee M (back M p) k = add (tail M p.2 k) p.1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have h : shift M (back M p) k = p.2 k := by
      rw [shift, ih, back, add_add, add_neg_cancel, add_zero]
    rw [zee_succ, h, ih, tail_succ M p.2 k, add_add, neg_add_cancel_left]

private theorem shift_back (p : Seg × Cube) : shift M (back M p) = p.2 := by
  funext k
  rw [shift, zee_back, back, add_add, add_neg_cancel, add_zero]

private theorem add_tail_zee (x : Cube) (k : ℕ) :
    add (tail M (shift M x) k) (add (-tail M (shift M x) 0) (x 0)) = zee M x k := by
  induction k with
  | zero => rw [add_add, add_neg_cancel, add_zero]; rfl
  | succ k ih =>
    rw [zee_succ, ← ih, tail_succ M _ k, add_add (-beta M k _), neg_add_cancel_left]

/-- The homeomorphism which pushes a box into a hyperplane. -/
private noncomputable def push : Cube ≃ₜ Seg × Cube :=
  (Continuous.homeoOfEquivCompactToT2 (f :=
    { toFun := back M
      invFun := fun x ↦ (add (-tail M (shift M x) 0) (x 0), shift M x)
      left_inv := fun p ↦ by
        refine Prod.ext ?_ (shift_back M p)
        change add (-tail M (shift M (back M p)) 0) (add (tail M p.2 0) p.1) = p.1
        rw [shift_back, add_add, neg_add_cancel, add_zero]
      right_inv := fun x ↦ by
        funext k
        cases k with
        | zero =>
          change add (tail M (shift M x) 0) (add (-tail M (shift M x) 0) (x 0)) = x 0
          rw [add_add, add_neg_cancel, add_zero]
        | succ k =>
          change add (-(wt M k * cl (eps M k) (add (tail M (shift M x) k)
            (add (-tail M (shift M x) 0) (x 0))))) (shift M x k) = x (k + 1)
          rw [add_tail_zee, shift, add_add, neg_add_cancel, add_zero] })
    (continuous_back M)).symm

private theorem push_apply (x : Cube) :
    push M x = (add (-tail M (shift M x) 0) (x 0), shift M x) := rfl

variable {M}

private theorem exists_zee {x : Cube} {r : ℕ → ℝ} (hr : ∀ k, |r k| ≤ M k)
    (hx : ∀ k, x k = add (r k) mid) (k : ℕ) : ∃ ζ, |ζ| ≤ eps M k ∧ zee M x k = add ζ mid := by
  induction k with
  | zero => exact ⟨r 0, (hr 0).trans ((le_abs_self _).trans (by simp [eps, bd])), hx 0⟩
  | succ k ih =>
    obtain ⟨ζ, hζ, h⟩ := ih
    have hw := wt_pos M k
    have h1 : |r (k + 1)| ≤ bd M (k + 1) := (hr _).trans ((le_abs_self _).trans (by simp [bd]))
    have h2 : shift M x k = add (wt M k * ζ + r (k + 1)) mid := by
      rw [shift, h, cl_add hζ, hx, add_add]
    have h3 : |wt M k * ζ + r (k + 1)| ≤ lim M k := by
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul, abs_of_pos hw, lim, _root_.add_comm]
      exact add_le_add h1 (mul_le_mul_of_nonneg_left hζ hw.le)
    refine ⟨-((wt M k)⁻¹ * r (k + 1)), ?_, ?_⟩
    · rw [abs_neg, abs_mul, abs_of_pos (inv_pos.2 hw), inv_mul_le_iff₀ hw]
      refine h1.trans (le_of_eq ?_)
      rw [wt, eps, mul_right_comm, ← mul_pow]
      norm_num
    · rw [zee_succ, h2, h, beta, cl_add h3, add_add, mul_add, inv_mul_cancel_left₀ hw.ne']
      congr 1
      ring

/-- A box can be pushed into a hyperplane of the Hilbert cube. -/
theorem exists_push (M : ℕ → ℝ) : ∃ Θ : Cube ≃ₜ Seg × Cube, ∀ (x : Cube) (r : ℕ → ℝ),
    (∀ k, |r k| ≤ M k) → (∀ k, x k = add (r k) mid) →
      (Θ x).1 = mid ∧ ∀ k, Inner ((Θ x).2 k) := by
  refine ⟨push M, fun x r hr hx ↦ ⟨?_, fun k ↦ ?_⟩⟩
  · choose ζ hζ h using exists_zee hr hx
    have h1 (k : ℕ) : (push M x).1 = add (ζ k - tail M (shift M x) k) mid := by
      have h2 := add_tail_zee M x k
      rw [h] at h2
      rw [push_apply, sub_eq_neg_add, ← add_add, ← h2, add_add, neg_add_cancel, add_zero]
    have h3 : Tendsto (fun k ↦ ζ k - tail M (shift M x) k) atTop (𝓝 (0 - 0)) := by
      refine Tendsto.sub ?_ (tendsto_sum_nat_add fun k ↦ beta M k (shift M x k))
      have h4 : Tendsto (fun k : ℕ ↦ (1 / 2 : ℝ) ^ (k + 1)) atTop (𝓝 0) :=
        (tendsto_add_atTop_iff_nat 1).2
          (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
      exact (tendsto_add_atTop_iff_nat 1).1 (squeeze_zero_norm (fun k ↦ hζ (k + 1)) h4)
    have h4 : Continuous fun r : ℝ ↦ add r mid := continuous_add.comp (.prodMk_left mid)
    have h5 := (h4.tendsto (0 - 0)).comp h3
    refine (tendsto_nhds_unique (tendsto_const_nhds.congr h1) h5).trans ?_
    rw [sub_zero, add_zero]
  · change Inner (shift M x k)
    rw [shift, hx]
    exact inner_add (inner_add inner_mid)

end Push

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
