/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Plane
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Piecewise affine bending of a chord

We give an explicit homeomorphism supported in a double triangle
that carries the base chord close to two sides of a corner.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Barycentric coordinates at a corner

The centre line runs from the midpoint of the base towards the apex.
In these coordinates its direction preserves the difference between
the two side coordinates.
-/

section

/-- A nondegenerate triangle with apex b. -/
structure Triangle where
  /-- Start of the base. -/
  a : Plane
  /-- Apex. -/
  b : Plane
  /-- End of the base. -/
  c : Plane
  /-- The three points are not collinear. -/
  ne : turn a b c ≠ 0

namespace Triangle

variable (T : Triangle)

/-- Barycentric weight of the first base point. -/
def left (x : Plane) : ℝ := turn T.b T.c x / turn T.a T.b T.c

/-- Barycentric weight of the apex. -/
def top (x : Plane) : ℝ := turn T.c T.a x / turn T.a T.b T.c

/-- Barycentric weight of the last base point. -/
def right (x : Plane) : ℝ := turn T.a T.b x / turn T.a T.b T.c

theorem total (x : Plane) : T.left x + T.top x + T.right x = 1 := by
  rw [left, top, right, ← add_div, ← add_div, add_comm, ← add_assoc, turn_add, div_self T.ne]

theorem left_cont : Continuous T.left := (turn_cont _ _).div_const _

theorem top_cont : Continuous T.top := (turn_cont _ _).div_const _

theorem right_cont : Continuous T.right := (turn_cont _ _).div_const _

/-- Twice the smaller base weight plus the apex weight. -/
def width (x : Plane) : ℝ := 2 * min (T.left x) (T.right x) + T.top x

theorem width_cont : Continuous T.width :=
  (continuous_const.mul (T.left_cont.min T.right_cont)).add T.top_cont

theorem width_le (x : Plane) : T.width x ≤ 1 := by
  unfold width
  linarith [T.total x, min_le_left (T.left x) (T.right x), min_le_right (T.left x) (T.right x)]

/-- Translation in the direction of the apex. -/
def shift (x : Plane) (r : ℝ) : Plane :=
  (x.1 + r * (T.b.1 - (T.a.1 + T.c.1) / 2), x.2 + r * (T.b.2 - (T.a.2 + T.c.2) / 2))

@[simp]
theorem shift_zero (x : Plane) : T.shift x 0 = x := by simp [shift]

theorem shift_shift (x : Plane) (r t : ℝ) :
    T.shift (T.shift x r) t = T.shift x (r + t) := by ext <;> simp only [shift] <;> ring

theorem left_shift (x : Plane) (r : ℝ) : T.left (T.shift x r) = T.left x - r / 2 := by
  have e := T.ne
  unfold left
  field_simp
  simp only [turn, shift]
  ring

theorem right_shift (x : Plane) (r : ℝ) : T.right (T.shift x r) = T.right x - r / 2 := by
  have e := T.ne
  unfold right
  field_simp
  simp only [turn, shift]
  ring

theorem top_shift (x : Plane) (r : ℝ) : T.top (T.shift x r) = T.top x + r := by
  have e := T.total (T.shift x r)
  rw [left_shift, right_shift] at e
  linarith [T.total x]

theorem width_shift (x : Plane) (r : ℝ) : T.width (T.shift x r) = T.width x := by
  rw [width, left_shift, right_shift, top_shift, min_sub_sub_right, width]
  ring

theorem shift_cont {Z : Type*} [TopologicalSpace Z] {x : Z → Plane} {r : Z → ℝ}
    (hx : Continuous x) (hr : Continuous r) : Continuous fun z ↦ T.shift (x z) (r z) := by
  unfold shift
  fun_prop

theorem fst (x : Plane) :
    T.left x * T.a.1 + T.top x * T.b.1 + T.right x * T.c.1 = x.1 := by
  have h := T.ne
  unfold left top right
  field_simp
  unfold turn
  ring

theorem snd (x : Plane) :
    T.left x * T.a.2 + T.top x * T.b.2 + T.right x * T.c.2 = x.2 := by
  have h := T.ne
  unfold left top right
  field_simp
  unfold turn
  ring

end Triangle

end

/-!
## Bending a chord towards a corner

A family of homeomorphisms supported in a double triangle. The lower
triangle can be arbitrarily flat, independently of how close the image
of the chord should come to the apex.
-/

section

theorem tent_cont {Z : Type*} [TopologicalSpace Z] {v t : Z → ℝ} (l r : ℝ)
    (hv : Continuous v) (ht : Continuous t) : Continuous fun z ↦ tent l r (v z) (t z) :=
  continuous_const.max ((hv.add (ht.div_const _)).min (hv.sub (ht.div_const _)))

namespace Triangle

variable (T : Triangle) {δ α : ℝ}

/-- Bend a chord by a fraction α of the height of the corner. -/
def bend (hδ : 0 < δ) (hα : α ∈ Ioo (0 : ℝ) 1) : Plane ≃ₜ Plane where
  toFun x := T.shift x (α * tent δ 1 (T.width x) (T.top x))
  invFun x := T.shift x (-(α * tent (δ + α) (1 - α) (T.width x) (T.top x - α * T.width x)))
  left_inv x := by
    dsimp only
    rw [shift_shift, width_shift, top_shift, tent_slide hδ zero_lt_one
      (add_pos hδ hα.1) (sub_pos.mpr hα.2), add_neg_cancel, shift_zero]
  right_inv x := by
    dsimp only
    rw [shift_shift, width_shift, top_shift, ← sub_eq_add_neg, tent_unSlide hδ zero_lt_one
      (add_pos hδ hα.1) (sub_pos.mpr hα.2), neg_add_cancel, shift_zero]
  continuous_toFun := T.shift_cont continuous_id
    (continuous_const.mul (tent_cont _ _ T.width_cont T.top_cont))
  continuous_invFun := T.shift_cont continuous_id
    (continuous_const.mul (tent_cont _ _ T.width_cont
      (T.top_cont.sub (continuous_const.mul T.width_cont)))).neg

theorem bend_apply (hδ : 0 < δ) (hα : α ∈ Ioo (0 : ℝ) 1) (x : Plane) :
    T.bend hδ hα x = T.shift x (α * tent δ 1 (T.width x) (T.top x)) := rfl

theorem base_width (s : ℝ) : T.width (mix T.a T.c s) = 2 * min (1 - s) s := by
  rw [width, left, right, top, turn_mix, turn_mix, turn_mix, turn_rot T.a, turn_snd,
    turn_fst, turn_snd, turn_fst]
  simp [mul_div_cancel_right₀ _ T.ne]

theorem bend_base (hδ : 0 < δ) (hα : α ∈ Ioo (0 : ℝ) 1) {s : ℝ} (hs : s ∈ Icc 0 1) :
    T.bend hδ hα (mix T.a T.c s) =
      T.shift (mix T.a T.c s) (α * T.width (mix T.a T.c s)) := by
  have hw : 0 ≤ T.width (mix T.a T.c s) := by
    rw [base_width]
    exact mul_nonneg zero_le_two (le_min (sub_nonneg.mpr hs.2) hs.1)
  simp [bend_apply, tent, top, turn_mix, max_eq_right hw]

theorem image_base {x : Plane} (hx : x ∈ stroke T.a T.c) :
    T.shift x (T.width x) ∈ stroke T.a T.b ∪ stroke T.b T.c := by
  obtain ⟨s, hs, rfl⟩ := hx
  rw [base_width]
  rcases le_total (1 - s) s with h | h
  · right
    rw [min_eq_left h]
    refine ⟨2 * s - 1, ⟨by linarith, by linarith [hs.2]⟩, ?_⟩
    ext <;> simp only [mix, shift] <;> ring
  left
  rw [min_eq_right h]
  refine ⟨2 * s, ⟨by linarith [hs.1], by linarith⟩, ?_⟩
  ext <;> simp only [mix, shift] <;> ring

end Triangle

end

/-!
## Support of a corner motion

Whenever both linear bounds of the tent are positive the point is
a convex combination of the base vertices and two interior points,
with strictly positive weights on both interior points.
-/

section

namespace Triangle

variable (T : Triangle) {s t d u δ α : ℝ}

/-- The vertex facing the apex across the base. -/
def opposite (δ : ℝ) : Plane := T.shift (mix T.a T.c (1 / 2)) (-δ)

private theorem positive {a b c l m r : ℝ} (hδ : 0 < δ)
    (ha : 0 ≤ a) (hb : 0 < b) (hc : 0 ≤ c)
    (hq : 0 < (a + c) / 2 - δ * (b - (a + c) / 2))
    (he : 0 < tent δ 1 (2 * min l r + m) m) : 0 < l * a + m * b + r * c := by
  obtain ⟨h, h'⟩ := tent_pos.mp he
  rw [div_one] at h'
  have hm : 0 < min l r := by linarith
  rw [add_comm, ← neg_lt_iff_pos_add, lt_div_iff₀ hδ] at h
  have hp : 0 < δ * (2 * min l r + m) + m := by linarith
  apply pos_of_mul_pos_right _ (show 0 ≤ δ + 1 by linarith)
  linarith only [mul_pos hp hb, mul_pos (mul_pos two_pos hm) hq,
    mul_nonneg (mul_nonneg (show 0 ≤ δ + 1 by linarith)
      (sub_nonneg.mpr (min_le_left l r))) ha,
    mul_nonneg (mul_nonneg (show 0 ≤ δ + 1 by linarith)
      (sub_nonneg.mpr (min_le_right l r))) hc]

private theorem between {a b c l m r : ℝ} (hδ : 0 < δ)
    (ha : a ∈ Icc s t) (hb : b ∈ Ioo s t) (hc : c ∈ Icc s t)
    (hq : (a + c) / 2 - δ * (b - (a + c) / 2) ∈ Ioo s t)
    (he : 0 < tent δ 1 (2 * min l r + m) m) (hs : l + m + r = 1) :
    l * a + m * b + r * c ∈ Ioo s t := by
  constructor
  · have p := positive hδ (sub_nonneg.mpr ha.1) (sub_pos.mpr hb.1)
      (sub_nonneg.mpr hc.1) (by linarith only [hq.1]) he
    linarith only [p, congrArg (· * s) hs]
  have p := positive hδ (sub_nonneg.mpr ha.2) (sub_pos.mpr hb.2)
    (sub_nonneg.mpr hc.2) (by linarith only [hq.2]) he
  linarith only [p, congrArg (· * t) hs]

theorem supported_bend (hδ : 0 < δ) (hα : α ∈ Ioo (0 : ℝ) 1)
    (ha : T.a ∈ slab s t d u) (hb : T.b ∈ box s t d u) (hc : T.c ∈ slab s t d u)
    (hq : T.opposite δ ∈ box s t d u) :
    Supported (T.bend hδ hα) (box s t d u) := by
  intro x hx
  rw [bend_apply]
  rcases (tent_nonneg δ 1 (T.width x) (T.top x)).eq_or_lt with h | h
  · rw [← h, mul_zero, shift_zero]
  exfalso
  apply hx
  constructor
  · rw [← T.fst x]
    apply between hδ ha.1 hb.1 hc.1 _ h (T.total x)
    convert hq.1 using 1
    simp only [opposite, shift, mix]
    ring
  rw [← T.snd x]
  apply between hδ (Ioo_subset_Icc_self ha.2) hb.2 (Ioo_subset_Icc_self hc.2) _ h (T.total x)
  convert hq.2 using 1
  simp only [opposite, shift, mix]
  ring

end Triangle

end

end
end TopologyByExample.SurfaceMinimal
