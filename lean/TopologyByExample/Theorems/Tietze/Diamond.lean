/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationMoves.Words
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Cone coordinates and vertical contraction of the diamond

The closed unit disk in the sum norm is a quotient of the cylinder
over a circle. It retracts onto its lower boundary arc by a deformation
fixing that arc pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationMoves

/-! ## The closed diamond and its vertical contraction

The upper and lower arcs join the same two points. Sliding each
vertical segment to its lower endpoint gives a strong deformation
retraction onto the lower arc.
-/

section

open Function

open scoped unitInterval

/-- A closed disk in the plane with the sum norm. -/
abbrev Diamond := {z : ℝ × ℝ // |z.1| + |z.2| ≤ 1}

namespace Diamond

/-- Left endpoint of the horizontal diagonal. -/
def left : Diamond := ⟨(-1, 0), by simp⟩

/-- Right endpoint of the horizontal diagonal. -/
def right : Diamond := ⟨(1, 0), by simp⟩

/-- Horizontal coordinate, taking values between zero and one. -/
def slot : C(Diamond, I) where
  toFun z := ⟨(z.val.1 + 1) / 2, by
    have h := abs_le.mp (show |z.val.1| ≤ 1 by linarith [z.property, abs_nonneg z.val.2])
    constructor <;> linarith [h.1, h.2]⟩
  continuous_toFun := by fun_prop

theorem bound (t : I) : |2 * t.val - 1| ≤ 1 :=
  abs_le.mpr (by constructor <;> linarith [t.property.1, t.property.2])

/-- Traverse the upper arc from left to right. -/
def upper : Path left right where
  toFun t := ⟨(2 * t.val - 1, 1 - |2 * t.val - 1|), by
    change |2 * t.val - 1| + |(1 - |2 * t.val - 1|)| ≤ 1
    rw [abs_of_nonneg (sub_nonneg.mpr (bound t))]
    linarith⟩
  continuous_toFun := by fun_prop
  source' := Subtype.ext (by norm_num [left])
  target' := Subtype.ext (by norm_num [right])

/-- Traverse the lower arc from left to right. -/
def lower : Path left right where
  toFun t := ⟨(2 * t.val - 1, |2 * t.val - 1| - 1), by
    change |2 * t.val - 1| + |(|2 * t.val - 1| - 1)| ≤ 1
    rw [abs_sub_comm |2 * t.val - 1| 1, abs_of_nonneg (sub_nonneg.mpr (bound t))]
    linarith⟩
  continuous_toFun := by fun_prop
  source' := Subtype.ext (by norm_num [left])
  target' := Subtype.ext (by norm_num [right])

@[simp] theorem slot_upper (t : I) : slot (upper t) = t :=
  Subtype.ext (by change (2 * t.val - 1 + 1) / 2 = _; ring)

@[simp] theorem slot_lower (t : I) : slot (lower t) = t :=
  Subtype.ext (by change (2 * t.val - 1 + 1) / 2 = _; ring)

theorem upper_eq_lower {t u : I} (h : upper t = lower u) : t = u ∧ (t = 0 ∨ t = 1) := by
  have he := congrArg slot h
  rw [slot_upper, slot_lower] at he
  subst u
  have hy := congrArg (fun z : Diamond ↦ z.val.2) h
  change 1 - |2 * t.val - 1| = |2 * t.val - 1| - 1 at hy
  refine ⟨rfl, ?_⟩
  rcases le_total (2 * t.val - 1) 0 with h | h
  · rw [abs_of_nonpos h] at hy
    exact .inl (Subtype.ext (show t.val = 0 by linarith))
  rw [abs_of_nonneg h] at hy
  exact .inr (Subtype.ext (show t.val = 1 by linarith))

theorem lower_slot (z : Diamond) :
    (lower (slot z)).val = (z.val.1, |z.val.1| - 1) := by
  change (2 * ((z.val.1 + 1) / 2) - 1, |2 * ((z.val.1 + 1) / 2) - 1| - 1) = _
  rw [show 2 * ((z.val.1 + 1) / 2) - 1 = z.val.1 by ring]

/-- Slide each vertical segment to the lower boundary. -/
def slide (u : I) (z : Diamond) : Diamond :=
  ⟨(z.val.1, (1 - u.val) * z.val.2 + u.val * (|z.val.1| - 1)), by
    change |z.val.1| + |(1 - u.val) * z.val.2 + u.val * (|z.val.1| - 1)| ≤ 1
    rw [← le_sub_iff_add_le', abs_le]
    have h : |z.val.2| ≤ 1 - |z.val.1| := by linarith [z.property]
    have hh := abs_le.mp h
    have hu := sub_nonneg.mpr u.property.2
    constructor <;> nlinarith [mul_le_mul_of_nonneg_left hh.1 hu,
      mul_le_mul_of_nonneg_left hh.2 hu, mul_nonneg u.property.1
        (le_trans (abs_nonneg _) h)]⟩

@[fun_prop] theorem continuous_slide : Continuous (uncurry slide) := by
  unfold uncurry slide
  fun_prop

@[simp] theorem slide_zero (z : Diamond) : slide 0 z = z := by
  apply Subtype.ext
  simp [slide]

@[simp] theorem slide_one (z : Diamond) : slide 1 z = lower (slot z) := by
  apply Subtype.ext
  simp [lower_slot, slide]

@[simp] theorem slide_lower (u t : I) : slide u (lower t) = lower t := by
  apply Subtype.ext
  refine Prod.ext rfl ?_
  change (1 - u.val) * (|2 * t.val - 1| - 1) + u.val * (|2 * t.val - 1| - 1) = _
  rw [← add_mul, sub_add_cancel, one_mul]
  rfl

end Diamond

end

/-! ## The diamond as a cone on a circle

Following the upper arc forward and the lower arc backward gives
a parametrization of the rim. The norm recovers the cone parameter
and the rim is injectively parametrized away from identifications
of the endpoints of the unit interval.
-/

section

open Function Topology

open scoped unitInterval

namespace Diamond

/-- Traverse the boundary once. -/
def rim := loop (upper.trans lower.symm)

@[simp] theorem rim_upper (t : I) : rim (turn (early t)) = upper t := by
  rw [rim, loop_apply, trans_early]

@[simp] theorem rim_lower (t : I) : rim (turn (late (σ t))) = lower t := by
  rw [rim, loop_apply, trans_late, Path.symm_apply, comp_apply, unitInterval.symm_symm]

theorem arcs (s : UnitAddCircle) :
    ∃ t, s = turn (early t) ∨ s = turn (late (σ t)) := by
  obtain ⟨t, h | h⟩ := halves s
  · exact ⟨t, .inl h⟩
  exact ⟨σ t, .inr (by rw [unitInterval.symm_symm, h])⟩

private theorem coincide {t u : I} (h : upper t = lower u) :
    turn (early t) = turn (late (σ u)) := by
  obtain ⟨rfl, rfl | rfl⟩ := upper_eq_lower h
  · rw [unitInterval.symm_zero, show late 1 = 1 by ext; norm_num [late],
      show early 0 = 0 by ext; simp [early], turn.source, turn.target]
  rw [unitInterval.symm_one, show late 0 = early 1 by ext; simp [late, early]]

theorem rim_injective : Injective rim := by
  intro s s' h
  have ha := congrArg slot h
  obtain ⟨t, rfl | rfl⟩ := arcs s <;> obtain ⟨u, rfl | rfl⟩ := arcs s'
  · simp only [rim_upper, slot_upper] at ha
    rw [ha]
  · exact coincide (by simpa only [rim_upper, rim_lower] using h)
  · exact (coincide (by simpa only [rim_upper, rim_lower] using h.symm)).symm
  simp only [rim_lower, slot_lower] at ha
  rw [ha]

theorem norm_rim (s : UnitAddCircle) :
    |(rim s).val.1| + |(rim s).val.2| = 1 := by
  obtain ⟨t, rfl | rfl⟩ := arcs s
  · rw [rim_upper]
    change |2 * t.val - 1| + |(1 - |2 * t.val - 1|)| = 1
    rw [abs_of_nonneg (sub_nonneg.mpr (bound t))]
    linarith
  rw [rim_lower]
  change |2 * t.val - 1| + |(|2 * t.val - 1| - 1)| = 1
  rw [abs_sub_comm |2 * t.val - 1| 1, abs_of_nonneg (sub_nonneg.mpr (bound t))]
  linarith

theorem rim_onto {x y : ℝ} (h : |x| + |y| = 1) :
    ∃ s, (rim s).val = (x, y) := by
  let z : Diamond := ⟨(x, y), h.le⟩
  rcases le_total y 0 with hy | hy
  · refine ⟨turn (late (σ (slot z))), ?_⟩
    rw [rim_lower, lower_slot]
    rw [abs_of_nonpos hy] at h
    exact Prod.ext rfl (show |x| - 1 = y by linarith)
  refine ⟨turn (early (slot z)), ?_⟩
  rw [rim_upper]
  have hx : 2 * (slot z).val - 1 = x := by change 2 * ((x + 1) / 2) - 1 = x; ring
  change (2 * (slot z).val - 1, 1 - |2 * (slot z).val - 1|) = _
  rw [hx]
  rw [abs_of_nonneg hy] at h
  exact Prod.ext rfl (by dsimp; linarith)

/-- The cone on the rim. -/
def cone : C(I × UnitAddCircle, Diamond) where
  toFun z := ⟨((1 - z.1.val) * (rim z.2).val.1, (1 - z.1.val) * (rim z.2).val.2), by
    dsimp only
    rw [abs_mul, abs_mul, ← mul_add, norm_rim, mul_one,
      abs_of_nonneg (sub_nonneg.mpr z.1.property.2)]
    linarith [z.1.property.1]⟩
  continuous_toFun := by fun_prop

@[simp] theorem cone_zero (s : UnitAddCircle) : cone (0, s) = rim s := by
  apply Subtype.ext
  simp [cone]

theorem cone_one (s s' : UnitAddCircle) : cone (1, s) = cone (1, s') := by
  apply Subtype.ext
  simp [cone]

theorem cone_norm (t : I) (s : UnitAddCircle) :
    |(cone (t, s)).val.1| + |(cone (t, s)).val.2| = 1 - t.val := by
  change |(1 - t.val) * (rim s).val.1| + |(1 - t.val) * (rim s).val.2| = _
  rw [abs_mul, abs_mul, ← mul_add, norm_rim, mul_one, abs_of_nonneg (sub_nonneg.mpr t.property.2)]

theorem cone_eq {t u : I} {s s' : UnitAddCircle} (h : cone (t, s) = cone (u, s')) :
    t = u ∧ (t = 1 ∨ s = s') := by
  have ht : 1 - t.val = 1 - u.val := by rw [← cone_norm t s, h, cone_norm]
  have : t = u := Subtype.ext (by linarith)
  subst u
  refine ⟨rfl, or_iff_not_imp_left.mpr fun h₁ ↦ ?_⟩
  have hn : 1 - t.val ≠ 0 := sub_ne_zero.mpr fun e ↦ h₁ (Subtype.ext e.symm)
  apply rim_injective
  exact Subtype.ext (Prod.ext
    (mul_left_cancel₀ hn (congrArg (fun z : Diamond ↦ z.val.1) h))
    (mul_left_cancel₀ hn (congrArg (fun z : Diamond ↦ z.val.2) h)))

theorem cone_onto : Surjective cone := by
  intro z
  let r := |z.val.1| + |z.val.2|
  have hr : 0 ≤ r := add_nonneg (abs_nonneg _) (abs_nonneg _)
  let t : I := ⟨1 - r, sub_nonneg.mpr z.property, sub_le_self 1 hr⟩
  have ht : 1 - t.val = r := sub_sub_cancel _ _
  rcases hr.eq_or_lt with he | he
  · have hx : z.val.1 = 0 := abs_eq_zero.mp (by
      dsimp [r] at he
      linarith [abs_nonneg z.val.1, abs_nonneg z.val.2])
    have hy : z.val.2 = 0 := abs_eq_zero.mp (by
      dsimp [r] at he
      linarith [abs_nonneg z.val.1, abs_nonneg z.val.2])
    refine ⟨(1, 0), Subtype.ext ?_⟩
    exact Prod.ext (by simp [cone, hx]) (by simp [cone, hy])
  have hs : |z.val.1 / r| + |z.val.2 / r| = 1 := by
    rw [abs_div, abs_div, ← add_div, abs_of_pos he]
    exact div_self he.ne'
  obtain ⟨s, h⟩ := rim_onto hs
  refine ⟨(t, s), Subtype.ext ?_⟩
  change ((1 - t.val) * (rim s).val.1, (1 - t.val) * (rim s).val.2) = _
  rw [h, ht]
  exact Prod.ext (mul_div_cancel₀ _ he.ne') (mul_div_cancel₀ _ he.ne')

theorem cone_quotient : IsQuotientMap cone :=
  IsQuotientMap.of_surjective_continuous cone_onto cone.continuous

open ConeFamily

variable {X : Type*} [TopologicalSpace X] (f : C(UnitAddCircle, X))

/-- The single-cell characteristic map from the diamond. -/
def chart : C(Diamond, Single f) :=
  cone_quotient.lift (cell (fun _ : Unit ↦ f) ()) (by
    rintro ⟨t, s⟩ ⟨u, s'⟩ h
    obtain ⟨rfl, rfl | rfl⟩ := cone_eq h
    · exact vertex_eq _ _ _ _
    rfl)

@[simp] theorem chart_cone (z : I × UnitAddCircle) :
    chart f (cone z) = cell (fun _ : Unit ↦ f) () z := by
  change ((chart f).comp cone) z = _
  rw [chart, cone_quotient.lift_comp]

@[simp] theorem chart_rim (s : UnitAddCircle) :
    chart f (rim s) = incl (fun _ : Unit ↦ f) (f s) := by
  rw [← cone_zero, chart_cone, cell_zero]

end Diamond

end

end TopologyByExample.PresentationMoves
