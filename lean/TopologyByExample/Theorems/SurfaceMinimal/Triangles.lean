/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceMinimal.Plane
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Planar crossing and parity tests

Signed areas detect crossings and give a parity test for triangles.
These tests will be applied to a polygonal chain between two walls.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Intersection of two crossing segments

The two affine parameters come from the zeros of the signed distance
to the opposite line.
-/

section

variable {a b p q : Plane} {s t : ℝ}

private theorem crossing_param {x y : ℝ} (h : x * y < 0) :
    x / (x - y) ∈ Ioo (0 : ℝ) 1 := by
  rcases mul_neg_iff.mp h with ⟨hx, hy⟩ | ⟨hx, hy⟩
  · have hxy := sub_pos.mpr (hy.trans hx)
    exact ⟨div_pos hx hxy, (div_lt_iff₀ hxy).mpr (by linarith)⟩
  have hxy := sub_neg.mpr (hx.trans hy)
  exact ⟨div_pos_of_neg_of_neg hx hxy, (div_lt_iff_of_neg hxy).mpr (by linarith)⟩

theorem Cross.meet (h : Cross a b p q) :
    ∃ s ∈ Ioo (0 : ℝ) 1, ∃ t ∈ Ioo (0 : ℝ) 1, mix a b s = mix p q t := by
  refine ⟨_, crossing_param h.2, _, crossing_param h.1, ?_⟩
  have he : turn a b p - turn a b q = -(turn p q a - turn p q b) := by
    unfold turn
    ring
  have hn : turn p q a - turn p q b ≠ 0 := by
    intro e
    have hh := h.2
    unfold Split at hh
    rw [sub_eq_zero.mp e] at hh
    exact (mul_self_nonneg _).not_gt hh
  rw [he]
  ext <;> simp only [mix] <;> field_simp <;> unfold turn <;> ring

theorem split_of_meet (ha : turn p q a ≠ 0) (hs : s ∈ Ioo (0 : ℝ) 1)
    (h : turn p q (mix a b s) = 0) : Split p q a b := by
  rw [turn_mix] at h
  have h₁ : 0 < (1 - s) * (turn p q a * turn p q a) :=
    mul_pos (sub_pos.mpr hs.2) (mul_self_pos.mpr ha)
  have h₂ : turn p q a * turn p q b * s < 0 := by
    nlinarith only [h₁, congrArg (turn p q a * ·) h]
  exact neg_of_mul_neg_left h₂ hs.1.le

theorem cross_of_meet (ha : turn p q a ≠ 0) (hp : turn a b p ≠ 0)
    (hs : s ∈ Ioo (0 : ℝ) 1) (ht : t ∈ Ioo (0 : ℝ) 1)
    (he : mix a b s = mix p q t) : Cross a b p q :=
  ⟨split_of_meet hp ht (by rw [← he, turn_mix]; simp),
    split_of_meet ha hs (by rw [he, turn_mix]; simp)⟩

end

/-!
## A triangle cut by a line

If the line through two test points separates one vertex from the others,
membership at either point only needs the signs for the two incident
edges. If all three vertices lie strictly to one side, the test fails.
-/

section

variable {a b c p q : Plane}

private theorem third_sign {X Y Z A B C : ℝ} (h : X * C + Y * A + Z * B = 0)
    (hB : A * B < 0) (hC : A * C < 0) (hx : 0 < X * Z) : 0 < X * Y := by
  have e : X * Y * (A * A) = -(X * X * (A * C)) - X * Z * (A * B) := by
    linear_combination X * A * h
  have hs : 0 < X * Y * (A * A) := by
    rw [e]
    exact sub_pos.mpr ((mul_neg_of_pos_of_neg hx hB).trans_le
      (neg_nonneg.mpr (mul_nonpos_of_nonneg_of_nonpos (mul_self_nonneg _) hC.le)))
  exact pos_of_mul_pos_left hs (mul_self_nonneg _)

theorem inside_split_iff (hab : Split p q a b) (hac : Split p q a c) :
    Inside a b c p ↔ 0 < turn a b p * turn c a p := by
  refine ⟨fun h ↦ same_trans h.1 h.2, fun h ↦ ?_⟩
  have hs := third_sign (turn_identity a b c p q) hab hac h
  exact ⟨hs, same_trans (by rw [mul_comm]; exact hs) h⟩

theorem not_inside_same (hab : 0 < turn p q a * turn p q b)
    (hac : 0 < turn p q a * turn p q c) : ¬Inside a b c p := by
  intro h
  have hf := same_trans h.1 h.2
  have hu : 0 < turn a b p * turn a b p * (turn p q a * turn p q c) +
      turn a b p * turn b c p * (turn p q a * turn p q a) +
      turn a b p * turn c a p * (turn p q a * turn p q b) :=
    add_pos_of_nonneg_of_pos (add_nonneg
      (mul_nonneg (mul_self_nonneg _) hac.le) (mul_nonneg h.1.le (mul_self_nonneg _)))
      (mul_pos hf hab)
  apply hu.ne'
  linear_combination turn a b p * turn p q a * turn_identity a b c p q

end

/-!
## Parity of intersections with a triangle

A segment whose ends and line miss the relevant vertices and sides
has an odd number of crossings with the three sides exactly when
one endpoint is strictly inside.
-/

section

/-- Truth value used for intersection parity. -/
def bit (p : Prop) : Bool := by classical exact decide p

theorem bit_yes {p : Prop} (h : p) : bit p = true := by simp [bit, h]

theorem bit_no {p : Prop} (h : ¬p) : bit p = false := by simp [bit, h]

theorem bit_congr {p q : Prop} (h : p ↔ q) : bit p = bit q := congrArg bit (propext h)

variable {a b c p q : Plane}

private theorem bit_signs {x y z t : ℝ} (hx : x ≠ 0) (hy : y ≠ 0)
    (hz : z ≠ 0) (ht : t ≠ 0) :
    xor (bit (0 < x * y)) (bit (0 < z * t)) =
      xor (bit (x * z < 0)) (bit (y * t < 0)) := by
  rw [bit_congr (same_sign hx hy), bit_congr (same_sign hz ht), bit_congr (diff_sign hx hz),
    bit_congr (diff_sign hy ht)]
  by_cases u : 0 < x <;> by_cases v : 0 < y <;> by_cases w : 0 < z <;>
    by_cases r : 0 < t <;> simp [bit, u, v, w, r]

/-- Endpoints off the line of a side. -/
def Off (p q a b : Plane) : Prop := turn a b p ≠ 0 ∧ turn a b q ≠ 0

/-- The parity relation for three sides. -/
def Parity (a b c p q : Plane) : Prop :=
  xor (bit (Inside a b c p)) (bit (Inside a b c q)) =
    xor (bit (Cross a b p q)) (xor (bit (Cross b c p q)) (bit (Cross c a p q)))

theorem Parity.rot (h : Parity a b c p q) : Parity b c a p q := by
  have eq (w) : Inside b c a w ↔ Inside a b c w := ⟨fun h ↦ h.rot.rot, Inside.rot⟩
  rw [Parity, bit_congr (eq p), bit_congr (eq q), h, Bool.xor_comm, Bool.xor_assoc]

private theorem parity_single (hab : Split p q a b) (hac : Split p q a c)
    (h₁ : Off p q a b) (h₃ : Off p q c a) : Parity a b c p q := by
  have hbc : ¬Split p q b c := by
    exact (pos_of_mul_pos_right
      (show 0 < turn p q a * turn p q a * (turn p q b * turn p q c) from by
        rw [mul_mul_mul_comm]
        exact mul_pos_of_neg_of_neg hab hac)
      (mul_self_nonneg _)).not_gt
  have h' : ¬Cross b c p q := fun h ↦ hbc h.2
  rw [Parity, bit_no h', Bool.false_xor, bit_congr (inside_split_iff hab hac),
    bit_congr (inside_split_iff hab.swap hac.swap),
    bit_congr (show Cross a b p q ↔ Split a b p q from and_iff_left hab),
    bit_congr (show Cross c a p q ↔ Split c a p q from and_iff_left hac.flip)]
  exact bit_signs h₁.1 h₃.1 h₁.2 h₃.2

theorem parity (ha : turn p q a ≠ 0) (hb : turn p q b ≠ 0) (hc : turn p q c ≠ 0)
    (h₁ : Off p q a b) (h₂ : Off p q b c) (h₃ : Off p q c a) : Parity a b c p q := by
  rcases lt_or_gt_of_ne (mul_ne_zero ha hb) with hab | hab
  · rcases lt_or_gt_of_ne (mul_ne_zero ha hc) with hac | hac
    · exact parity_single hab hac h₁ h₃
    have hbc : Split p q b c := by
      rw [Split, diff_sign hb hc]
      intro he
      exact (diff_sign ha hb).mp hab (((same_sign ha hc).mp hac).trans he.symm)
    exact (parity_single hbc (Split.flip hab) h₂ h₁).rot.rot
  rcases lt_or_gt_of_ne (mul_ne_zero ha hc) with hac | hac
  · have hcb : Split p q c b := by
      rw [Split, diff_sign hc hb]
      intro he
      exact (diff_sign ha hc).mp hac (((same_sign ha hb).mp hab).trans he.symm)
    exact (parity_single (Split.flip hac) hcb h₃ h₂).rot
  have hab' : 0 < turn q p a * turn q p b := by
    rw [turn_swap p q a, turn_swap p q b, neg_mul_neg]
    exact hab
  have hac' : 0 < turn q p a * turn q p c := by
    rw [turn_swap p q a, turn_swap p q c, neg_mul_neg]
    exact hac
  have hbc := same_trans (by rw [mul_comm]; exact hab : 0 < turn p q b * turn p q a) hac
  have h₄ : ¬Cross a b p q := fun h ↦ hab.not_gt h.2
  have h₅ : ¬Cross b c p q := fun h ↦ hbc.not_gt h.2
  have h₆ : ¬Cross c a p q := fun h ↦ hac.not_gt h.2.flip
  rw [Parity, bit_no (not_inside_same hab hac), bit_no (not_inside_same hab' hac'),
    bit_no h₄, bit_no h₅, bit_no h₆]
  decide

end

/-!
## Segments through a triangle

If an edge meets a segment running from the apex into the triangle
without crossing either side incident with the apex, its part above
the base must lie inside. A balance of signed areas gives this even
when one endpoint of the edge is a base vertex.
-/

section

variable {a b c p q w : Plane}

theorem turn_balance (a b c z p q : Plane) :
    turn a b z * turn p q c + turn b c z * turn p q a + turn c a z * turn p q b =
      turn p q z * turn a b c := by
  unfold turn
  ring

private theorem side_sign (h : Cross p q b w)
    (hp : turn a b p ≠ 0) (hw : 0 < turn a b w * turn a b c)
    (he : ¬Cross a b p q) (hs : Split p q a b) :
    0 < turn a b p * turn a b c := by
  have hh : 0 ≤ turn a b p * turn a b q := le_of_not_gt fun k ↦ he ⟨k, hs⟩
  obtain ⟨s, hs', t, ht, e⟩ := h.meet
  have hu : 0 < turn a b p * turn a b (mix p q s) := by
    rw [turn_mix, mul_add, mul_left_comm _ _ (turn a b p), mul_left_comm _ _ (turn a b q)]
    exact add_pos_of_pos_of_nonneg (mul_pos (sub_pos.mpr hs'.2) (mul_self_pos.mpr hp))
      (mul_nonneg hs'.1.le hh)
  rw [e, turn_mix, turn_snd, mul_zero, zero_add, mul_left_comm] at hu
  exact same_trans (pos_of_mul_pos_right hu ht.1.le) hw

theorem signs_of_balance {A B C P Q R : ℝ}
    (h : P * C + Q * A + R * B = 0) (hb : 0 < B) (hr : 0 < R)
    (hc : A < 0 ∨ C < 0) (hp : A < 0 → 0 < P) (hq : C < 0 → 0 < Q) :
    0 < P ∧ 0 < Q := by
  have hn : P * C + Q * A < 0 := by linarith only [h, mul_pos hr hb]
  constructor
  · by_cases ha : A < 0
    · exact hp ha
    have he := hc.resolve_left ha
    have hl : P * C < 0 := by linarith only [hn, mul_nonneg (hq he).le (le_of_not_gt ha)]
    exact pos_of_mul_neg_left hl he.le
  by_cases he : C < 0
  · exact hq he
  have ha := hc.resolve_right he
  have hl : Q * A < 0 := by linarith only [hn, mul_nonneg (hp ha).le (le_of_not_gt he)]
  exact pos_of_mul_neg_left hl ha.le

theorem inside_of_cross (hw : Inside a b c w) (h : Cross p q b w)
    (ha : turn a b p ≠ 0) (hc : turn b c p ≠ 0)
    (he : ¬Cross a b p q) (hf : ¬Cross b c p q)
    (hp : 0 < turn c a p * turn a b c) : Inside a b c p := by
  have hh : Split p q a b ∨ Split p q c b := by
    by_contra! hm
    have ht := (mul_ne_zero_iff.mp hp.ne').2
    have hl := mul_neg_of_neg_of_pos h.1 (mul_self_pos.mpr ht)
    have hh' : 0 ≤ turn a b w * turn a b c * (turn p q c * turn p q b) +
        turn b c w * turn a b c * (turn p q a * turn p q b) +
        turn c a w * turn a b c * (turn p q b * turn p q b) :=
      add_nonneg (add_nonneg (mul_nonneg hw.start.le (le_of_not_gt hm.2))
        (mul_nonneg hw.mid.le (le_of_not_gt hm.1))) (mul_nonneg hw.finish.le (mul_self_nonneg _))
    have e := congrArg (fun x ↦ x * turn a b c * turn p q b) (turn_balance a b c w p q)
    nlinarith only [hl, hh', e]
  have hpos := mul_self_pos.mpr (mul_ne_zero_iff.mp (show
    turn p q b * turn p q w ≠ 0 from ne_of_lt h.1)).1
  have hq (hs : Split p q c b) : 0 < turn b c p * turn a b c := by
    have hh' := side_sign (a := c) (c := a) h
      (by rw [turn_swap b c p]; exact neg_ne_zero.mpr hc)
      (by rw [turn_swap b c w, turn_swap b c a, turn_rot a b c, neg_mul_neg]; exact hw.mid)
      (fun hh ↦ hf hh.swap) hs
    rwa [turn_swap b c p, turn_swap b c a, turn_rot a b c, neg_mul_neg] at hh'
  have hbalance : turn a b p * turn a b c * (turn p q c * turn p q b) +
      turn b c p * turn a b c * (turn p q a * turn p q b) +
      turn c a p * turn a b c * (turn p q b * turn p q b) = 0 := by
    have e := congrArg (fun x ↦ x * turn a b c * turn p q b) (turn_identity a b c p q)
    linear_combination e
  obtain ⟨h₁, h₂⟩ := signs_of_balance hbalance hpos hp hh (side_sign h ha hw.start he) hq
  exact inside_of_same h₁ h₂ hp

end

/-!
## Visibility from the middle vertex

Of the vertices inside the triangle formed by two consecutive edges,
a vertex of maximum height over their base is visible from the apex.
-/

section

/-- A positive multiple of the height above the line joining the first and last points. -/
def altitude (a b c x : Plane) : ℝ := turn c a x * turn a b c

variable {a b c p q w : Plane}

theorem Inside.below (h : Inside a b c w) : altitude a b c w < altitude a b c b := by
  have e := congrArg (· * turn a b c) (turn_add a b c w)
  unfold altitude
  rw [turn_rot b c a, turn_rot a b c]
  nlinarith only [h.start, h.mid, e]

private theorem high_end (hw : Inside a b c w) (h : Cross p q b w)
    (he : altitude a b c q ≤ altitude a b c p) :
    altitude a b c w < altitude a b c p := by
  obtain ⟨s, hs, t, ht, e⟩ := h.meet
  have hmix (a b c x y : Plane) (s : ℝ) :
      altitude a b c (mix x y s) = (1 - s) * altitude a b c x + s * altitude a b c y := by
    unfold altitude
    rw [turn_mix]
    ring
  calc
    _ < altitude a b c (mix b w t) := by
      rw [hmix]
      nlinarith only [mul_pos (sub_pos.mpr ht.2) (sub_pos.mpr hw.below)]
    _ ≤ _ := by
      rw [← e, hmix]
      nlinarith only [mul_nonneg hs.1.le (sub_nonneg.mpr he)]

theorem Inside.ne_vertices (h : Inside a b c w) : w ≠ a ∧ w ≠ b ∧ w ≠ c := by
  have hf := h.start
  have hg := h.mid
  exact ⟨by rintro rfl; simp at hf, by rintro rfl; simp at hf, by rintro rfl; simp at hg⟩

theorem visible (hw : Inside a b c w)
    (hp : 0 < altitude a b c p → turn p q b ≠ 0 → turn a b p ≠ 0 ∧ turn b c p ≠ 0)
    (hq : 0 < altitude a b c q → turn p q b ≠ 0 → turn a b q ≠ 0 ∧ turn b c q ≠ 0)
    (he : ¬Cross a b p q) (hf : ¬Cross b c p q)
    (hp' : Inside a b c p → altitude a b c p ≤ altitude a b c w)
    (hq' : Inside a b c q → altitude a b c q ≤ altitude a b c w) :
    ¬Cross b w p q := by
  intro h
  have hn : turn p q b ≠ 0 := (mul_ne_zero_iff.mp (ne_of_lt h.2)).1
  rcases le_total (altitude a b c q) (altitude a b c p) with hqle | hple
  · have hl := high_end hw h.symm hqle
    have hm : 0 < altitude a b c p := hw.finish.trans hl
    obtain ⟨h₁, h₂⟩ := hp hm hn
    exact hl.not_ge (hp' (inside_of_cross hw h.symm h₁ h₂ he hf hm))
  have hl := high_end hw h.flip.symm hple
  have hm : 0 < altitude a b c q := hw.finish.trans hl
  obtain ⟨h₁, h₂⟩ := hq hm hn
  exact hl.not_ge (hq' (inside_of_cross hw h.flip.symm h₁ h₂
    (fun k ↦ he k.flip) (fun k ↦ hf k.flip) hm))

end

/-!
## Excluding other edges from a corner

A segment through a corner, even one touching the open base from
below, must enter through an incident side or have an endpoint inside
the triangle. The exceptional line through both base vertices is ruled
out separately.
-/

section

variable {a b c p q : Plane} {s : ℝ}

/-- An interior point or a point in the relative interior of the base. -/
def Core (a b c w : Plane) : Prop :=
  0 < turn a b w * turn a b c ∧ 0 < turn b c w * turn a b c ∧ 0 ≤ turn c a w * turn a b c

private theorem side_of_core (hs : s ∈ Ioo (0 : ℝ) 1) (hp : turn a b p ≠ 0)
    (hw : 0 < turn a b (mix p q s) * turn a b c) (he : ¬Cross a b p q) (hs' : Split p q a b) :
    0 < turn a b p * turn a b c := by
  have hh : 0 ≤ turn a b p * turn a b q := le_of_not_gt fun k ↦ he ⟨k, hs'⟩
  have hu : 0 < turn a b p * turn a b (mix p q s) := by
    rw [turn_mix, mul_add, mul_left_comm _ _ (turn a b p), mul_left_comm _ _ (turn a b q)]
    exact add_pos_of_pos_of_nonneg (mul_pos (sub_pos.mpr hs.2) (mul_self_pos.mpr hp))
      (mul_nonneg hs.1.le hh)
  exact same_trans hu hw

theorem inside_of_core (hs : s ∈ Ioo (0 : ℝ) 1) (hw : Core a b c (mix p q s))
    (hb : turn p q b ≠ 0) (hn : turn p q a ≠ 0 ∨ turn p q c ≠ 0)
    (ha : turn a b p ≠ 0) (hc : turn b c p ≠ 0)
    (he : ¬Cross a b p q) (hf : ¬Cross b c p q)
    (hp : 0 < turn c a p * turn a b c) : Inside a b c p := by
  have e : turn a b (mix p q s) * turn a b c * (turn p q c * turn p q b) +
      turn b c (mix p q s) * turn a b c * (turn p q a * turn p q b) +
      turn c a (mix p q s) * turn a b c * (turn p q b * turn p q b) = 0 := by
    have h := turn_balance a b c (mix p q s) p q
    rw [turn_mix p q, turn_fst, turn_snd, mul_zero, mul_zero, add_zero, zero_mul] at h
    linear_combination turn a b c * turn p q b * h
  have hh : Split p q a b ∨ Split p q c b := by
    by_contra! hm
    have h' : 0 < turn a b (mix p q s) * turn a b c * (turn p q c * turn p q b) +
        turn b c (mix p q s) * turn a b c * (turn p q a * turn p q b) := by
      rcases hn with hn | hn
      · exact add_pos_of_nonneg_of_pos (mul_nonneg hw.1.le (le_of_not_gt hm.2))
          (mul_pos hw.2.1 (lt_of_le_of_ne (le_of_not_gt hm.1) (mul_ne_zero hn hb).symm))
      exact add_pos_of_pos_of_nonneg
        (mul_pos hw.1 (lt_of_le_of_ne (le_of_not_gt hm.2) (mul_ne_zero hn hb).symm))
        (mul_nonneg hw.2.1.le (le_of_not_gt hm.1))
    exact (add_pos_of_pos_of_nonneg h' (mul_nonneg hw.2.2 (mul_self_nonneg _))).ne' e
  have hq (hs' : Split p q c b) : 0 < turn b c p * turn a b c := by
    have hh' := side_of_core (a := c) (c := a) hs
      (by rw [turn_swap b c p]; exact neg_ne_zero.mpr hc)
      (by rw [turn_swap b c (mix p q s), turn_swap b c a, turn_rot a b c, neg_mul_neg]
          exact hw.2.1) (fun hh ↦ hf hh.swap) hs'
    rwa [turn_swap b c p, turn_swap b c a, turn_rot a b c, neg_mul_neg] at hh'
  have hbalance : turn a b p * turn a b c * (turn p q c * turn p q b) +
      turn b c p * turn a b c * (turn p q a * turn p q b) +
      turn c a p * turn a b c * (turn p q b * turn p q b) = 0 := by
    linear_combination turn a b c * turn p q b * turn_identity a b c p q
  obtain ⟨h₁, h₂⟩ := signs_of_balance hbalance (mul_self_pos.mpr hb) hp hh
    (side_of_core hs ha hw.1 he) hq
  exact inside_of_same h₁ h₂ hp

end

/-!
## Parity in a fan of triangles

From a highest vertex, a visible point lies in a fan triangle
exactly when the two rays to the other vertices straddle the ray to
that point. Only these parity tests are needed, without a separation
theorem for arbitrary plane curves.
-/

section

variable {a b c p q w : Plane}

theorem Inside.split (h : Inside a b c w) : Split a w b c := by
  rw [Split, turn_rev a b w, turn_rot c a w, neg_mul]
  exact neg_neg_of_pos (same_trans h.1 h.2)

theorem Inside.lower (h : Inside a b c w) (ha : 0 < turn p q a)
    (hb : turn p q b ≤ turn p q a) (hc : turn p q c ≤ turn p q a) :
    turn p q w < turn p q a := by
  have hl : turn p q b < turn p q a ∨ turn p q c < turn p q a := by
    by_contra! hn
    have e := turn_balance a b c p p q
    rw [hb.antisymm hn.1, hc.antisymm hn.2, turn_fst, zero_mul,
      ← add_mul, ← add_mul, turn_add] at e
    exact mul_ne_zero (mul_ne_zero_iff.mp h.start.ne').2 ha.ne' e
  have hd : 0 < turn a b w * turn a b c * (turn p q a - turn p q c) +
      turn c a w * turn a b c * (turn p q a - turn p q b) := by
    rcases hl with hl | hl
    · exact add_pos_of_nonneg_of_pos (mul_nonneg h.start.le (sub_nonneg.mpr hc))
        (mul_pos h.finish (sub_pos.mpr hl))
    exact add_pos_of_pos_of_nonneg (mul_pos h.start (sub_pos.mpr hl))
      (mul_nonneg h.finish.le (sub_nonneg.mpr hb))
  have he := congrArg (· * turn a b c) (turn_height a b c w p q)
  rw [turn_rot c a w] at he
  have he' : 0 < turn a b c * turn a b c * (turn p q a - turn p q w) := by
    nlinarith only [hd, he]
  exact sub_pos.mp (pos_of_mul_pos_right he' (mul_self_nonneg _))

theorem inside_visible_iff (ha : turn p q w < turn p q a)
    (hb : turn p q b ≤ turn p q a) (hc : turn p q c ≤ turn p q a)
    (hne : turn a b c ≠ 0) (he : turn b c w ≠ 0)
    (h : ¬Cross a w b c) : Inside a b c w ↔ Split a w b c := by
  refine ⟨Inside.split, fun hs ↦ ?_⟩
  have hh : 0 < turn a b w * turn c a w := by
    rw [Split, turn_rev a b w, turn_rot c a w, neg_mul, neg_lt_zero] at hs
    exact hs
  have hn : 0 < turn b c w * turn a b c := by
    refine (mul_ne_zero he hne).lt_or_gt.resolve_left fun ht ↦ h ⟨hs, ?_⟩
    rwa [Split, turn_rot a b c, mul_comm]
  have hp : 0 < turn a b w * turn a b c := by
    have e := congrArg (turn a b w * ·) (turn_height a b c w p q)
    rw [turn_rot c a w] at e
    have hh' : 0 ≤ turn a b w * turn a b c * (turn p q a - turn p q w) := by
      nlinarith only [e, mul_nonneg (mul_self_nonneg (turn a b w)) (sub_nonneg.mpr hc),
        mul_nonneg hh.le (sub_nonneg.mpr hb)]
    exact lt_of_le_of_ne (nonneg_of_mul_nonneg_left hh' (sub_pos.mpr ha))
      (Ne.symm (mul_ne_zero (mul_ne_zero_iff.mp hh.ne').1 hne))
  exact inside_of_same hp hn (same_trans (by rw [mul_comm]; exact hh) hp)

/-- The side of the oriented line through two points, represented by a bit. -/
def side (a w b : Plane) : Bool := bit (0 < turn a w b)

theorem split_bit (hb : turn a w b ≠ 0) (hc : turn a w c ≠ 0) :
    bit (Split a w b c) = xor (side a w b) (side a w c) := by
  rw [Split, bit_congr (diff_sign hb hc)]
  by_cases h : 0 < turn a w b <;> by_cases k : 0 < turn a w c <;> simp [side, bit, h, k]

end

/-!
## Polygonal chains and clear diagonals

A chain stays strictly between the vertical lines of its endpoints.
A clear diagonal has no strict crossing with any edge of the chain.
-/

section

/-- No three of the finitely many vertices are collinear. -/
def General (P : ℕ → Plane) (N : ℕ) : Prop :=
  ∀ i ≤ N, ∀ j ≤ N, ∀ k ≤ N, i ≠ j → j ≠ k → i ≠ k → turn (P i) (P j) (P k) ≠ 0

/-- A segment without proper crossings by the chain. -/
def Clear (P : ℕ → Plane) (N i j : ℕ) : Prop :=
  ∀ k < N, ¬Cross (P i) (P j) (P k) (P (k + 1))

/-- The hypotheses for removing a corner from a polygonal crossing. -/
structure Chain (P : ℕ → Plane) (N : ℕ) : Prop where
  /-- Vertices are in general position. -/
  general : General P N
  /-- No edges cross. -/
  simple : ∀ k < N, Clear P N k (k + 1)
  /-- The first point is strictly leftmost. -/
  left : ∀ k ≤ N, 0 < k → (P 0).1 < (P k).1
  /-- The last point is strictly rightmost. -/
  right : ∀ k < N, (P k).1 < (P N).1

/-- A subchain with no proper clear diagonal. Its own closing line is
clear unless the subchain already runs between the two extreme vertices. -/
structure Window (P : ℕ → Plane) (N m n : ℕ) : Prop where
  /-- At least two edges. -/
  span : m + 1 < n
  /-- Ends within the chain. -/
  bound : n ≤ N
  /-- Its closing line is clear when needed. -/
  closed : m = 0 ∧ n = N ∨ Clear P N m n
  /-- Every strict subinterval with two or more edges has a crossing. -/
  minimal : ∀ i j, m ≤ i → i + 1 < j → j ≤ n → (m < i ∨ j < n) → ¬Clear P N i j

variable {P : ℕ → Plane} {N i j m n : ℕ}

theorem Clear.symm (h : Clear P N i j) : Clear P N j i :=
  fun k hk hc ↦ h k hk hc.swap

theorem exists_window (P : ℕ → Plane) (hN : 2 ≤ N) : ∃ m n, Window P N m n := by
  let s (d : ℕ) := ∃ m n, m + 1 < n ∧ n ≤ N ∧ n - m = d ∧
    (m = 0 ∧ n = N ∨ Clear P N m n)
  have hs : ∃ d, s d := ⟨N, 0, N, hN, le_rfl, Nat.sub_zero N, Or.inl ⟨rfl, rfl⟩⟩
  classical
  obtain ⟨m, n, hs₁, hs₂, hd, hc⟩ := Nat.find_spec hs
  refine ⟨m, n, hs₁, hs₂, hc, fun i j hi hj hjn hij he ↦ ?_⟩
  have h := Nat.find_min' hs (show s (j - i) from ⟨i, j, hj, hjn.trans hs₂, rfl, Or.inr he⟩)
  omega

/-- The apex is an extreme internal vertex for a height function. -/
structure Apex (P : ℕ → Plane) (m n v : ℕ) (p q : Plane) : Prop where
  /-- Strictly after the start. -/
  start : m < v
  /-- Strictly before the end. -/
  finish : v < n
  /-- Positive height. -/
  pos : 0 < turn p q (P v)
  /-- Maximal height in the subchain. -/
  high : ∀ i, m ≤ i → i ≤ n → turn p q (P i) ≤ turn p q (P v)

theorem Window.apex (h : Window P N m n) (hg : General P N) :
    ∃ v p q, Apex P m n v p q := by
  have h₁ := h.span
  have h₂ := h.bound
  have hpair : ∃ p q : Plane, turn p q (P m) = 0 ∧ turn p q (P n) = 0 ∧
      0 < turn p q (P (m + 1)) := by
    rcases lt_or_gt_of_ne (hg m (by omega) n h₂ (m+1) (by omega)
      (by omega) (by omega) (by omega)) with h | h
    · exact ⟨P n, P m, turn_snd _ _, turn_fst _ _, by rw [turn_swap]; exact neg_pos.mpr h⟩
    exact ⟨P m, P n, turn_fst _ _, turn_snd _ _, h⟩
  obtain ⟨p, q, hm, hn, hp⟩ := hpair
  have hh : m + 1 ∈ Icc m n := ⟨by omega, h₁.le⟩
  obtain ⟨v, hv, ht⟩ := Set.exists_max_image _ (fun i ↦ turn p q (P i))
    (finite_Icc m n) ⟨_, hh⟩
  have hk := hp.trans_le (ht _ hh)
  refine ⟨v, p, q, ?_, ?_, hk, fun i hi hj ↦ ht _ ⟨hi, hj⟩⟩
  · exact lt_of_le_of_ne hv.1 (by rintro rfl; exact hk.ne' hm)
  exact lt_of_le_of_ne hv.2 (by rintro rfl; exact hk.ne' hn)

end

end
end TopologyByExample.SurfaceMinimal
