/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Cover.Basic
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Roots

/-!
# Lifted unipotent subgroups

We lift the two elementary one-parameter subgroups of the special linear group.
Uniqueness of lifts proves their additive laws and the Weyl relation on positive
parameters. The fourth power of the unit Weyl element shifts the angle by one
full turn, so its cyclic subgroup has noncompact closure.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Matrix Complex Set Topology
open scoped MatrixGroups UpperHalfPlane Real

namespace Cover

local notation "ι" => UpperHalfPlane.I

private theorem lift_unique {X : Type} [TopologicalSpace X] [PreconnectedSpace X]
    {f g : X → Cover} (hf : Continuous f) (hg : Continuous g) (hb : ∀ x, (f x).base = (g x).base)
    (x : X) (hx : f x = g x) (y : X) : f y = g y := by
  refine ext (hb y) (equal_lifts (continuous_angle.comp hf) (continuous_angle.comp hg)
    (fun z ↦ ?_) x (congrArg angle hx) y)
  simp only [Function.comp_apply, base_angle, hb]

/-- Upper triangular root matrix. -/
def upper (t : ℝ) : SL(2, ℝ) := ⟨!![1, t; 0, 1], by simp [det_fin_two]⟩
/-- Lower triangular root matrix. -/
def lower (t : ℝ) : SL(2, ℝ) := ⟨!![1, 0; t, 1], by simp [det_fin_two]⟩

private theorem upper_val (t : ℝ) : factor (upper t) ι = 1 := by
  change (0 : ℂ) * (ι : ℂ) + 1 = _
  simp
private theorem lower_val (t : ℝ) : factor (lower t) ι = (t : ℂ) * I + 1 := by
  change (t : ℂ) * (ι : ℂ) + ((1 : ℝ) : ℂ) = _
  simp

/-- The lift of the upper triangular root subgroup. -/
def x (t : ℝ) : Cover := ⟨(upper t, 0), by simp [upper_val]⟩
/-- The lift of the lower triangular root subgroup. -/
def y (t : ℝ) : Cover := ⟨(lower t, (factor (lower t) ι).arg), rfl⟩

@[simp] theorem x_base (t : ℝ) : (x t).base = upper t := rfl
@[simp] theorem y_base (t : ℝ) : (y t).base = lower t := rfl

theorem continuous_x : Continuous x := by
  apply continuous_pair
  · change Continuous upper
    refine continuous_induced_rng.mpr (continuous_matrix ?_)
    intro i j
    fin_cases i <;> fin_cases j <;> first | exact continuous_id | exact continuous_const
  · exact continuous_const

theorem continuous_y : Continuous y := by
  apply continuous_pair
  · change Continuous lower
    refine continuous_induced_rng.mpr (continuous_matrix ?_)
    intro i j
    fin_cases i <;> fin_cases j <;> first | exact continuous_id | exact continuous_const
  · change Continuous fun t ↦ (factor (lower t) ι).arg
    simp_rw [lower_val]
    apply continuousOn_arg.comp_continuous
    · fun_prop
    · intro t
      simp [mem_slitPlane_iff]

@[simp] theorem x_zero : x 0 = 1 := by
  refine ext ?_ rfl
  apply SpecialLinearGroup.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [upper]

@[simp] theorem y_zero : y 0 = 1 := by
  refine ext ?_ ?_
  · apply SpecialLinearGroup.ext
    intro i j
    fin_cases i <;> fin_cases j <;> simp [lower]
  · change (factor (lower 0) ι).arg = 0
    simp [lower_val]

theorem x_add (s t : ℝ) : x (s+t) = x s * x t := by
  refine lift_unique (f := fun r ↦ x (s+r)) (g := fun r ↦ x s * x r)
    (continuous_x.comp (continuous_const.add continuous_id))
    (continuous_const.mul continuous_x) (fun r ↦ ?_) 0 (by simp) t
  rw [base_mul, x_base, x_base, x_base]
  apply Subtype.ext
  change !![1, s+r; 0, 1] = !![1, s; 0, 1] * !![1, r; 0, 1]
  simp [add_comm]

theorem y_add (s t : ℝ) : y (s+t) = y s * y t := by
  refine lift_unique (f := fun r ↦ y (s+r)) (g := fun r ↦ y s * y r)
    (continuous_y.comp (continuous_const.add continuous_id))
    (continuous_const.mul continuous_y) (fun r ↦ ?_) 0 (by simp) t
  rw [base_mul, y_base, y_base, y_base]
  apply Subtype.ext
  change !![1, 0; s+r, 1] = !![1, 0; s, 1] * !![1, 0; r, 1]
  simp

private theorem weyl_base (t : ℝ) (ht : t ≠ 0) :
    ((weyl x y t).base : Matrix (Fin 2) (Fin 2) ℝ) = !![0, t; -t⁻¹, 0] := by
  simp only [weyl, base_mul, x_base, y_base]
  change !![(1 : ℝ), t; 0, 1] * !![1, 0; -t⁻¹, 1] * !![1, t; 0, 1] = _
  simp [ht]

/-- The Weyl relation holds on the positive ray by uniqueness of lifts. -/
theorem weyl_relation (t : ℝ) (ht : 0 < t) :
    weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2) := by
  let w (z : Ioi (0 : ℝ)) := weyl x y z.val
  have hw : Continuous w :=
    ((continuous_x.comp continuous_subtypeVal).mul
      (continuous_y.comp (continuous_subtypeVal.inv₀
        (fun a : Ioi (0 : ℝ) ↦ a.property.ne')).neg)).mul
      (continuous_x.comp continuous_subtypeVal)
  let t₂ (z : Ioi (0 : ℝ)) : Ioi (0 : ℝ) := ⟨z.val ^ 2, pow_pos z.property _⟩
  have ht₂ : Continuous t₂ := (continuous_subtypeVal.pow 2).subtype_mk _
  have : PreconnectedSpace (Ioi (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
  refine lift_unique (f := fun z ↦ w z * (weyl x y 1)⁻¹ * w z) (g := w ∘ t₂)
    ((hw.mul continuous_const).mul hw) (hw.comp ht₂) (fun z ↦ ?_) ⟨1, one_pos⟩ ?_ ⟨t, ht⟩
  · simp only [w, Function.comp_apply, t₂, base_mul, base_inv]
    apply Subtype.ext
    rw [SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_mul,
      SpecialLinearGroup.coe_inv, weyl_base _ one_ne_zero, weyl_base _ z.property.ne',
      weyl_base _ (pow_ne_zero _ z.property.ne'), adjugate_fin_two]
    simp [pow_two]
  · simp [w, t₂]

private theorem weyl_angle : (weyl x y 1).angle = -(π / 2) := by
  have h (z : ℍ) : (x 1).lift z = 0 := by
    have hk : factor (upper 1) z = 1 := by
      change (0 : ℂ) * z + 1 = 1
      simp
    simp only [lift, x_base, hk, upper_val, div_one, arg_one, add_zero]
    rfl
  have he : factor (lower (-1)) ((x 1).base • ι) = -I := by
    change ((-1 : ℝ) : ℂ) * (((x 1).base • ι : ℍ) : ℂ) + 1 = -I
    rw [UpperHalfPlane.coe_specialLinearGroup_apply, x_base]
    simp [upper]
  simp only [weyl, inv_one, angle_mul, lift_mul, h, zero_add]
  have hy : (y (-1)).angle = (factor (lower (-1)) ι).arg := rfl
  have hx : (x 1).angle = 0 := rfl
  rw [hx, add_zero]
  have ha (z : ℍ) : (y (-1)).lift z = (factor (lower (-1)) z).arg := by
    have hb (w : ℍ) : factor (lower (-1)) w ∈ slitPlane := by
      apply mem_slitPlane_iff.mpr
      right
      change (((-1 : ℝ) : ℂ) * (w : ℂ) + 1).im ≠ 0
      simpa using neg_ne_zero.mpr w.im_ne_zero
    refine equal_lifts (f := (y (-1)).lift) (g := fun w ↦ (factor (lower (-1)) w).arg)
      (continuous_lift continuous_const continuous_id)
      (continuousOn_arg.comp_continuous
        (continuous_factor.comp (continuous_const.prodMk continuous_id)) hb)
      (fun w ↦ lift_angle _ w) ι ((lift_I _).trans hy) z
  rw [ha, he, arg_neg_I]

private theorem weyl_fixed : (weyl x y 1).base • ι = ι := by
  apply UpperHalfPlane.ext
  rw [UpperHalfPlane.coe_specialLinearGroup_apply, weyl_base _ one_ne_zero]
  simp

private theorem weyl_angle_pow (n : ℕ) : (weyl x y 1 ^ n).angle = -(n * (π / 2)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, angle_mul, weyl_fixed, lift_I, ih, weyl_angle, Nat.cast_succ]
    ring

/-- The fourth power generates a group with noncompact closure. -/
theorem weyl_unbounded :
    ¬ IsCompact (closure (Subgroup.zpowers (weyl x y 1 ^ 4) : Set Cover)) := by
  intro hc
  obtain ⟨b, hb⟩ := hc.bddBelow_image continuous_angle.continuousOn
  obtain ⟨n, hn⟩ := exists_nat_gt (-b / (π / 2))
  rw [div_lt_iff₀ (by positivity)] at hn
  have hmem : (weyl x y 1 ^ 4) ^ n ∈ Subgroup.zpowers (weyl x y 1 ^ 4) :=
    Subgroup.pow_mem _ (Subgroup.mem_zpowers _) _
  have h := hb (mem_image_of_mem _ (subset_closure hmem))
  rw [← pow_mul, weyl_angle_pow, Nat.cast_mul, Nat.cast_ofNat] at h
  nlinarith [Real.pi_pos, Nat.cast_nonneg (α := ℝ) n]

end Cover

open Cover in
/-- Lifted real root subgroups with unbounded fourth power of the Weyl element. -/
def coverPair : RootPair Cover where
  x := x
  y := y
  continuous_x := continuous_x
  continuous_y := continuous_y
  x_add := x_add
  y_add := y_add
  weyl_mul := weyl_relation
  unbounded := weyl_unbounded

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
