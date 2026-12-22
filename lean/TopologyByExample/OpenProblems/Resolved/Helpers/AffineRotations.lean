/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007
public import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Analysis.Normed.Operator.NormedSpace
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.AffineRotations`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AffineRotations/Conjugates.lean
section _Consolidated_001

/-!
# From almost commuting isometries to affine nonminimality

The norm of each of finitely many conjugate linear parts stays close to one, and the
translation part vanishes when the isometry fixes the original translation vector.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H] [Nontrivial H]

omit [Nontrivial H] in
private lemma conjugation_bound (A U : (H →L[ℝ] H)ˣ) (hn : ‖U.val‖ ≤ 1) :
    ‖A.inv * U.val * A.val‖ ≤ 1 + ‖A.inv‖ * ‖A.val * U.val - U.val * A.val‖ := by
  have e : A.inv * U.val * A.val = U.val + A.inv * (U.val * A.val - A.val * U.val) := by
    rw [mul_sub,← mul_assoc A.inv A.val,A.inv_val,one_mul]; noncomm_ring
  rw [e,norm_sub_rev (A.val * U.val)]
  exact (norm_add_le ..).trans (add_le_add hn (norm_mul_le ..))

omit [Nontrivial H] in
private lemma inv_commutator_bound (A : H →L[ℝ] H) (U : (H →L[ℝ] H)ˣ) (hn : ‖U.inv‖ ≤ 1) :
    ‖A * U.inv - U.inv * A‖ ≤ ‖A * U.val - U.val * A‖ := by
  have e : A * U.inv - U.inv * A = U.inv * (U.val * A - A * U.val) * U.inv := by
    rw [mul_sub,sub_mul,← mul_assoc U.inv U.val,U.inv_val,one_mul,
      mul_assoc U.inv (A * U.val),mul_assoc A U.val,U.val_inv,mul_one]
  rw [e,norm_sub_rev (A * U.val)]
  calc
    _ ≤ ‖U.inv‖ * ‖U.val * A - A * U.val‖ * ‖U.inv‖ :=
      (norm_mul_le ..).trans (mul_le_mul_of_nonneg_right (norm_mul_le ..) (norm_nonneg _))
    _ ≤ 1 * ‖U.val * A - A * U.val‖ * 1 := by gcongr
    _ = _ := by ring

private def linearMotion (U : (H →L[ℝ] H)ˣ) : Motion H := (0,U)

omit [Nontrivial H] in
private lemma conjugation_len (x : Motion H) (U : (H →L[ℝ] H)ˣ) (hn : ‖U.val‖ ≤ 1)
    (hi : ‖U.inv‖ ≤ 1) (hfix : U.val x.shift = x.shift) (r : ℝ)
    (hb : 1 + ‖x.operator.inv‖ * ‖x.operator.val * U.val - U.val * x.operator.val‖ < Real.exp r) :
    Motion.len (x⁻¹ * (linearMotion U) * x) < r := by
  let y : Motion H := x⁻¹ * (linearMotion U) * x
  let a := x.operator
  let M := 1 + ‖a.inv‖ * ‖a.val * U.val - U.val * a.val‖
  have hm : 1 ≤ M := le_add_of_nonneg_right (mul_nonneg (norm_nonneg _) (norm_nonneg _))
  have hv : y.shift = 0 := by
    change -a.inv x.shift + a.inv 0 + a.inv (U.val x.shift) = 0
    simp [hfix]
  have hv' : y⁻¹.shift = 0 := by change -(y.operator.inv y.shift) = 0; rw [hv,map_zero,neg_zero]
  have h1 : ‖y.operator.val‖ ≤ M := conjugation_bound a U hn
  have h2 : ‖y⁻¹.operator.val‖ ≤ M := by
    change ‖(a⁻¹ * U * a)⁻¹.val‖ ≤ _
    simp only [mul_inv_rev, inv_inv,Units.val_mul]
    exact (conjugation_bound a U⁻¹ hi).trans (add_le_add_right
      (mul_le_mul_of_nonneg_left (inv_commutator_bound a.val U hi) (norm_nonneg a.inv)) 1)
  have b : Motion.symSize y ≤ M := by
    refine max_le ?_ ?_
    · simpa [Motion.size,Motion.bound,hv] using max_le hm h1
    · simpa [Motion.size,Motion.bound,hv'] using max_le hm h2
  exact (Real.log_lt_iff_lt_exp (zero_lt_one.trans_le (Motion.one_le_symSize y))).mpr
    (b.trans_lt hb)

theorem not_minimal_of_rotations
    (hrot : ∀ (F : Finset (H →L[ℝ] H)) (V : Finset H) (ε : ℝ), 0 < ε →
      ∃ U : (H →L[ℝ] H)ˣ, ‖U.val‖ ≤ 1 ∧ ‖U.inv‖ ≤ 1 ∧ 1 / 8 ≤ ‖U.val - 1‖ ∧
      (∀ x ∈ V, U.val x = x) ∧ ∀ A ∈ F, ‖A * U.val - U.val * A‖ < ε) :
    ¬ IsMinimalGroup (Motion H) := by
  classical
  let N : Set (Motion H) := {g | ‖g.operator.val - 1‖ < 1/8}
  apply not_minimal_of_length Motion.len Motion.len_one Motion.len_mul Motion.len_inv
    Motion.continuous_len Motion.separated N
  · apply (isOpen_lt ((Motion.continuous_linear.sub continuous_const).norm)
      continuous_const).mem_nhds
    change ‖(1 : H →L[ℝ] H) - 1‖ < 1 / 8
    norm_num
  · intro F r hr
    let C := 1 + ∑ g ∈ F, ‖g.operator.inv‖
    have hC : 0 < C := add_pos_of_pos_of_nonneg zero_lt_one
      (Finset.sum_nonneg fun _ _ => norm_nonneg _)
    have hr' : 1 < Real.exp r := Real.one_lt_exp_iff.mpr hr
    let ε := (Real.exp r - 1)/C
    have hε : 0 < ε := div_pos (by linarith) hC
    obtain ⟨U,hn,hi,hfar,hfix,hA⟩ := hrot
      (F.image (fun g => g.operator.val)) (F.image Motion.shift) ε hε
    refine ⟨linearMotion U, not_lt_of_ge hfar,fun x hx => conjugation_len x U hn hi
      (hfix _ (Finset.mem_image_of_mem _ hx)) r ?_⟩
    have hs := Finset.single_le_sum (f := fun g : Motion H => ‖g.operator.inv‖)
      (fun _ _ => norm_nonneg _) hx
    have hbound : ‖x.operator.inv‖ ≤ C := by exact hs.trans (le_add_of_nonneg_left zero_le_one)
    have hc := hA _ (Finset.mem_image_of_mem _ hx)
    have h1 := mul_lt_mul_of_pos_left hc hC
    have h2 := mul_le_mul_of_nonneg_right hbound
      (norm_nonneg (x.operator.val * U.val - U.val * x.operator.val))
    have e : C * ε = Real.exp r - 1 := by dsimp [ε]; field_simp
    linarith
end TopologyByExample.OpenProblems.Solutions.AffineMinimality

end
end _Consolidated_001
