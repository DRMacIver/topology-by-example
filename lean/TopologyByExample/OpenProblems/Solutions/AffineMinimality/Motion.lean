/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
public import Mathlib.Analysis.Normed.Ring.Units
public import Mathlib.Topology.Algebra.Group.Units

/-!
# Norm topology on the real affine group

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality
variable (H : Type*) [NormedAddCommGroup H] [NormedSpace ℝ H]
/-- The affine group with coordinates its translation and its invertible linear part. -/
def Motion := H × (H →L[ℝ] H)ˣ
variable {H}
namespace Motion
/-- The translation part. -/
abbrev shift (x : Motion H) : H := x.1
/-- The invertible linear part. -/
abbrev operator (x : Motion H) : (H →L[ℝ] H)ˣ := x.2
/-- Apply just the linear part to a vector. -/
abbrev act (x : Motion H) (v : H) : H := (x.operator : H →L[ℝ] H) v
lemma motion_ext {x y : Motion H} (ha : x.shift = y.shift)
    (hb : x.operator = y.operator) : x = y :=
  Prod.ext ha hb
noncomputable instance : Group (Motion H) where
  one := (0,1)
  mul x y := (x.shift + x.act y.shift, x.operator * y.operator)
  inv x := (-(x.operator⁻¹.val : H →L[ℝ] H) x.shift, x.operator⁻¹)
  mul_assoc x y z := by
    apply motion_ext
    · change (x.shift + x.act y.shift) + x.act (y.act z.shift) =
          x.shift + x.act (y.shift + y.act z.shift)
      simp only [act, map_add, add_assoc]
    · exact mul_assoc ..
  one_mul x := motion_ext (zero_add _) (one_mul _)
  mul_one x := motion_ext (by change x.shift + x.operator.val 0 = x.shift; simp) (mul_one _)
  inv_mul_cancel x := motion_ext (neg_add_cancel _) (inv_mul_cancel _)
noncomputable instance : TopologicalSpace (Motion H) :=
  inferInstanceAs (TopologicalSpace (H × (H →L[ℝ] H)ˣ))
lemma continuous_shift : Continuous (shift : Motion H → H) := continuous_fst
lemma continuous_operator : Continuous (operator : Motion H → _) := continuous_snd
lemma continuous_linear : Continuous (fun x : Motion H => x.operator.val) :=
  Units.continuous_val.comp continuous_operator
noncomputable instance : IsTopologicalGroup (Motion H) where
  continuous_mul := by
    change Continuous (fun p : Motion H × Motion H =>
      (p.1.shift + p.1.act p.2.shift, p.1.operator * p.2.operator))
    refine Continuous.prodMk ?_ ((continuous_operator.comp continuous_fst).mul
      (continuous_operator.comp continuous_snd))
    exact (continuous_shift.comp continuous_fst).add
      ((continuous_linear.comp continuous_fst).clm_apply (continuous_shift.comp continuous_snd))
  continuous_inv := by
    change Continuous (fun x : Motion H =>
      (-((x.operator⁻¹.val : H →L[ℝ] H) x.shift), x.operator⁻¹))
    refine Continuous.prodMk ?_ continuous_operator.inv
    exact ((Units.continuous_val.comp continuous_operator.inv).clm_apply continuous_shift).neg
variable [CompleteSpace H]
/-- The affine coordinates, with the invertible maps given the operator-norm subspace topology. -/
noncomputable def coordinates : Motion H ≃ₜ H × {A : H →L[ℝ] H // Bijective A} :=
  (Homeomorph.refl H).prodCongr <|
    ((Units.isOpenEmbedding_val (R := H →L[ℝ] H)).toIsEmbedding.toHomeomorph).trans <|
    Homeomorph.setCongr (show Set.range (Units.val : (H →L[ℝ] H)ˣ → _) =
        {A : H →L[ℝ] H | Bijective A} by
      ext A
      exact ContinuousLinearMap.isUnit_iff_bijective (f := A))
@[simp] lemma coordinates_shift (x : Motion H) : (coordinates x).1 = x.shift := rfl
@[simp] lemma coordinates_operator (x : Motion H) : (coordinates x).2.val = x.operator.val := rfl
end Motion
end TopologyByExample.OpenProblems.Solutions.AffineMinimality
