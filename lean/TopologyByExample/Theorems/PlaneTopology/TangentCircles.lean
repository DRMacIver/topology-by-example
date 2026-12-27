/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.TwoPunctures
public import TopologyByExample.Spaces.BouquetCore

/-!
# Two tangent circles in the twice-punctured plane

Use a circle of radius one half about each puncture. The coordinates
`2 * (z + 1)` and `-2 * z` exchange the roles of the two punctures and both
send the common point to one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Function Set
open scoped unitInterval

namespace TopologyByExample

namespace Bouquet

/-- The base point of each copy of the circle maps to the centre. -/
theorem petalCircle_one {ι : Type*} (i : ι) : petalCircle i 1 = center := by
  have h : unitToCircle 0 = 1 := by simp [unitToCircle]
  rw [← h, petalCircle_unitToCircle, petal_zero]

/-- Each point of a nonempty bouquet lies on one of the parametrised circles. -/
theorem exists_petalCircle {ι : Type*} [Nonempty ι] (x : Bouquet ι) :
    ∃ i z, petalCircle i z = x := by
  cases x with
  | center =>
    obtain ⟨i⟩ := (inferInstance : Nonempty ι)
    exact ⟨i, 1, petalCircle_one i⟩
  | pt i r =>
    let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
    exact ⟨i, unitToCircle t, (petalCircle_unitToCircle i t).trans
      (petal_of_mem_Ioo i (t := t) r.property.1 r.property.2)⟩

end Bouquet

namespace TwoPunctures

open Bouquet

/-- Either puncture may be placed at zero, with the other at two. -/
def coord (i : Bool) (z : ℂ) : ℂ := if i then 2 * (z + 1) else -2 * z

/-- These affine coordinates are continuous. -/
theorem continuous_coord (i : Bool) : Continuous (coord i) := by
  cases i <;> unfold coord <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> fun_prop

/-- The coordinates are related by a half turn. -/
theorem coord_flip (i : Bool) (z : ℂ) : coord (!i) z = 2 - coord i z := by
  cases i <;> simp [coord] <;> ring

/-- Neither coordinate vanishes on the twice-punctured plane. -/
theorem coord_ne_zero (i : Bool) (z : Space) : coord i z ≠ 0 := by
  cases i
  · exact mul_ne_zero (neg_ne_zero.mpr two_ne_zero) z.property.1
  exact mul_ne_zero two_ne_zero (by
    rw [← sub_neg_eq_add z.val 1, sub_ne_zero]
    exact z.property.2)

/-- On the side of one puncture it suffices to check this puncture alone. -/
theorem mem_of_coord {i : Bool} {z : ℂ} (hn : coord i z ≠ 0) (hr : (coord i z).re ≤ 1) :
    z ∈ region := by
  have hn' : coord (!i) z ≠ 0 := by
    rw [coord_flip]
    intro h
    have := congrArg Complex.re (sub_eq_zero.mp h)
    norm_num at this
    linarith
  cases i <;> constructor <;> rintro rfl <;> simp [coord] at hn hn'

/-- Either coordinate commutes with linear interpolation. -/
theorem coord_segment (i : Bool) (z w : ℂ) (t : I) :
    coord i ((1 - t.val) • z + t.val • w) =
      (1 - t.val) • coord i z + t.val • coord i w := by
  cases i <;> simp [coord, Complex.real_smul] <;> ring

/-- The point of a circle is always on its own side of the tangent. -/
theorem circle_re_le (w : Circle) : (w : ℂ).re ≤ 1 := (Complex.re_le_norm w).trans_eq w.norm_coe

/-- The two tangent circles, in complex coordinates. -/
def tangent (x : FigureEight) : ℂ := ((retractCircle true x : ℂ) - retractCircle false x - 1) / 2

/-- On the appropriate petal, its own coordinate recovers the circle parameter. -/
theorem coord_tangent (i : Bool) (w : Circle) :
    coord i (tangent (petalCircle i w)) = w := by
  cases i <;> simp [tangent, coord, retractCircle_petalCircle_ne, retractCircle_petalCircle_self]
    <;> ring

/-- The two circles lie in the region. -/
theorem tangent_mem (x : FigureEight) : tangent x ∈ region := by
  obtain ⟨i, w, rfl⟩ := exists_petalCircle x
  apply mem_of_coord (i := i)
  · rw [coord_tangent]
    exact w.coe_ne_zero
  rw [coord_tangent]
  exact circle_re_le w

/-- The figure eight drawn by the two tangent circles. -/
def inclusion : C(FigureEight, Space) where
  toFun x := ⟨tangent x, tangent_mem x⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    unfold tangent
    have hl := continuous_retractCircle (ι := Bool) true
    have hr := continuous_retractCircle (ι := Bool) false
    fun_prop

end TwoPunctures

end TopologyByExample
