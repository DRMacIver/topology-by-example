/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.AffineMinimality.Motion
public import TopologyByExample.OpenProblems.Solutions.AffineMinimality.Length
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# A continuous length on a real affine group

The length controls both the translation and the operator norm of an affine transformation
and its inverse. Its conjugates separate points.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality
namespace Motion
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
/-- The operator norm of the linear part, with a lower bound of one. -/
noncomputable def bound (g : Motion H) : ℝ := max 1 ‖g.operator.val‖
/-- The sum of the norm bound for the linear part and the translation norm. -/
noncomputable def size (g : Motion H) : ℝ := bound g + ‖g.shift‖
/-- The larger size of an affine transformation and its inverse. -/
noncomputable def symSize (g : Motion H) : ℝ := max (size g) (size g⁻¹)
/-- The logarithm of the symmetric size. -/
noncomputable def len (g : Motion H) : ℝ := Real.log (symSize g)
lemma one_le_bound (g : Motion H) : 1 ≤ bound g := le_max_left ..
lemma norm_le_bound (g : Motion H) : ‖g.operator.val‖ ≤ bound g := le_max_right ..
lemma one_le_size (g : Motion H) : 1 ≤ size g :=
  (one_le_bound g).trans (le_add_of_nonneg_right (norm_nonneg _))
lemma one_le_symSize (g : Motion H) : 1 ≤ symSize g :=
  (one_le_size g).trans (le_max_left ..)
lemma size_mul (g h : Motion H) : size (g*h) ≤ size g * size h := by
  have hb : bound (g*h) ≤ bound g * bound h := by
    apply max_le
    · simpa using mul_le_mul (one_le_bound g) (one_le_bound h) zero_le_one
        (by linarith [one_le_bound g])
    · exact (norm_mul_le g.operator.val h.operator.val).trans
        (mul_le_mul (norm_le_bound g) (norm_le_bound h) (norm_nonneg _)
          (by linarith [one_le_bound g]))
  have ha := (g.operator.val.le_opNorm h.shift).trans
    (mul_le_mul_of_nonneg_right (norm_le_bound g) (norm_nonneg _))
  have hv := norm_add_le g.shift (g.act h.shift)
  change bound (g*h) + ‖g.shift + g.act h.shift‖ ≤ (bound g + ‖g.shift‖) * (bound h + ‖h.shift‖)
  change ‖g.act h.shift‖ ≤ _ at ha
  nlinarith [mul_le_mul_of_nonneg_left (one_le_bound h) (norm_nonneg g.shift),
    mul_nonneg (norm_nonneg g.shift) (norm_nonneg h.shift)]
lemma len_mul (g h : Motion H) : len (g*h) ≤ len g + len h := by
  have hp (x : Motion H) : 0 < symSize x := zero_lt_one.trans_le (one_le_symSize x)
  rw [len,len,len,← Real.log_mul (hp g).ne' (hp h).ne']
  apply Real.log_le_log (hp _)
  apply max_le
  · exact (size_mul g h).trans (mul_le_mul (le_max_left ..) (le_max_left ..)
      (zero_le_one.trans (one_le_size h)) (hp g).le)
  · rw [mul_inv_rev]
    refine (size_mul h⁻¹ g⁻¹).trans ?_
    rw [mul_comm]
    exact mul_le_mul (le_max_right ..) (le_max_right ..)
      (zero_le_one.trans (one_le_size _)) (hp g).le
lemma len_inv (g : Motion H) : len g⁻¹ = len g := by
  simp [len,symSize,max_comm]
lemma continuous_len : Continuous (len (H := H)) := by
  have h : Continuous (size (H := H)) :=
    (continuous_const.max continuous_linear.norm).add continuous_shift.norm
  exact (h.max (h.comp continuous_inv)).log fun g => (zero_lt_one.trans_le (one_le_symSize g)).ne'
lemma len_one [Nontrivial H] : len (1 : Motion H) = 0 := by
  simp [len,symSize,size,bound,show (1 : Motion H).shift = 0 from rfl,
    show (1 : Motion H).operator = 1 from rfl]
lemma pos_len (g : Motion H) (hg : g.shift ≠ 0) : 0 < len g := by
  apply Real.log_pos
  exact ((one_le_bound g).trans_lt (lt_add_of_pos_right _
    (norm_pos_iff.mpr hg))).trans_le (le_max_left ..)
lemma separated (g : Motion H) (hg : g ≠ 1) : ∃ x, 0 < len (x⁻¹*g*x) := by
  by_contra! hn
  have hv (v : H) : -v + g.shift + g.act v = 0 := by
    let x : Motion H := (v,1)
    by_contra h
    exact (hn x).not_gt (pos_len _ (by exact h))
  have hz : g.shift = 0 := by simpa [act] using hv 0
  apply hg
  apply motion_ext hz
  apply Units.ext
  ext v
  have := hv v
  change g.act v = v
  rw [hz, add_zero] at this
  simpa [← add_assoc] using congrArg (v + ·) this
end Motion
end TopologyByExample.OpenProblems.Solutions.AffineMinimality
