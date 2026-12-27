/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.TangentCircles
public import TopologyByExample.Theorems.PlaneTopology.PinchedCircle

/-!
# A strong deformation onto two tangent circles

Paste the two projections along the perpendicular bisector. Each projection
is constant there. During the straight homotopy a point stays on the side
of the nearer puncture and misses that puncture by the projection estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function Set
open scoped unitInterval

namespace TopologyByExample

namespace TwoPunctures

open Bouquet PinchedCircle

/-- Projection to either petal, away from its puncture. -/
def branch (i : Bool) : C(Space, FigureEight) where
  toFun z := petalCircle i (project (coord i z) (coord_ne_zero i z))
  continuous_toFun := (continuous_petalCircle i).comp
    (continuous_project ((continuous_coord i).comp continuous_subtypeVal) _)

/-- Beyond its tangent each branch is constant at the common point. -/
theorem branch_eq_center {z : Space} {i : Bool} (h : 1 ≤ (coord i z).re) :
    branch i z = Bouquet.center := by
  change petalCircle i (project (coord i z) (coord_ne_zero i z)) = _
  rw [project_eq_one _ h, petalCircle_one]

/-- Real coordinates on opposite sides of the tangent. -/
theorem coord_re_add (z : Space) : (coord true z).re + (coord false z).re = 2 := by
  have h : coord false z = 2 - coord true z := coord_flip true z
  rw [h, Complex.sub_re]
  norm_num

/-- The branches agree on the dividing line. -/
theorem branch_eq {z : Space} (h : (coord true z).re = 1) :
    branch true z = branch false z :=
  (branch_eq_center h.ge).trans (branch_eq_center (by linarith [coord_re_add z])).symm

/-- Collapse the two halves to their respective tangent circles. -/
def retract : C(Space, FigureEight) where
  toFun z := if (coord true z).re ≤ 1 then branch true z else branch false z
  continuous_toFun := (branch true).continuous.if_le (branch false).continuous
    (Complex.continuous_re.comp ((continuous_coord true).comp continuous_subtypeVal))
    continuous_const (fun _ h ↦ branch_eq h)

/-- A weak inequality suffices also for the second branch. -/
theorem retract_eq {z : Space} {i : Bool} (h : (coord i z).re ≤ 1) :
    retract z = branch i z := by
  change (if (coord true z).re ≤ 1 then branch true z else branch false z) = _
  cases i
  · split
    · exact branch_eq (by linarith [coord_re_add z])
    rfl
  exact ite_eq_left h

/-- Every point on a petal is recovered. -/
theorem leftInverse_retract : LeftInverse retract inclusion := by
  intro x
  obtain ⟨i, w, rfl⟩ := exists_petalCircle x
  have he : coord i (inclusion (petalCircle i w)) = w := coord_tangent i w
  rw [retract_eq (i := i) (by rw [he]; exact circle_re_le w)]
  apply congrArg (petalCircle i)
  apply Circle.ext
  change NormedSpace.normalize (clip _) = (w : ℂ)
  rw [he, clip_coe, NormedSpace.normalize_eq_self_of_norm_eq_one w.norm_coe]

/-- On the nearer side the new coordinate is exactly the projected phase. -/
theorem coord_retract {z : Space} {i : Bool} (h : (coord i z).re ≤ 1) :
    coord i (inclusion (retract z)) = project (coord i z) (coord_ne_zero i z) := by
  rw [retract_eq h]
  exact coord_tangent i _

/-- Straight interpolation stays in the region. -/
theorem segment_mem (z : Space) (t : I) :
    (1 - t.val) • z.val + t.val • (inclusion (retract z)).val ∈ region := by
  have hs : ∃ i, (coord i z).re ≤ 1 := by
    by_cases h : (coord true z).re ≤ 1
    · exact ⟨true, h⟩
    exact ⟨false, by linarith [coord_re_add z]⟩
  obtain ⟨i, hi⟩ := hs
  apply mem_of_coord (i := i)
  · rw [coord_segment, coord_retract hi]
    exact segment_ne_zero (coord_ne_zero i z) t
  rw [coord_segment, coord_retract hi, Complex.add_re, Complex.smul_re, Complex.smul_re,
    smul_eq_mul, smul_eq_mul]
  have h₁ := mul_le_mul_of_nonneg_left hi (sub_nonneg.mpr t.property.2)
  have h₂ := mul_le_mul_of_nonneg_left
    (circle_re_le (project (coord i z) (coord_ne_zero i z))) t.property.1
  linarith

/-- A strong deformation, fixed throughout on the image of the figure eight. -/
def deformation :
    (ContinuousMap.id Space).HomotopyRel (inclusion.comp retract) (range inclusion) where
  toFun p := ⟨_, segment_mem p.2 p.1⟩
  continuous_toFun := by apply Continuous.subtype_mk; fun_prop
  map_zero_left z := Subtype.ext (by simp)
  map_one_left z := Subtype.ext (by simp)
  prop' := by
    rintro t _ ⟨x, rfl⟩
    apply Subtype.ext
    change (1 - t.val) • (inclusion x).val +
      t.val • (inclusion (retract (inclusion x))).val = (inclusion x).val
    rw [leftInverse_retract x, ← add_smul, sub_add_cancel, one_smul]

/-- The twice-punctured plane has the homotopy type of the figure eight. -/
def homotopyEquiv : ContinuousMap.HomotopyEquiv Space FigureEight where
  toFun := retract
  invFun := inclusion
  left_inv := ⟨deformation.toHomotopy.symm⟩
  right_inv := by
    rw [show retract.comp inclusion = ContinuousMap.id _ from ContinuousMap.ext leftInverse_retract]

/-- The piecewise projection also provides paths to the connected graph. -/
theorem pathConnectedSpace : PathConnectedSpace Space := by
  refine ⟨⟨base⟩, fun x y ↦ ?_⟩
  have h : Joined (retract x) (retract y) := PathConnectedSpace.joined _ _
  exact (show Joined x (inclusion (retract x)) from
    ⟨deformation.toHomotopy.evalAt x⟩).trans ((h.map inclusion.continuous).trans
      (show Joined (inclusion (retract y)) y from ⟨(deformation.toHomotopy.evalAt y).symm⟩))

end TwoPunctures

end TopologyByExample
